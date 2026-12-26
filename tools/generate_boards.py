#!/usr/bin/env python3
"""Generate lib/boards.scad, models/*.stl and the board lists of the Customizer from the KiCad PCBs in the sprocklets repo.

    python3 tools/generate_boards.py [--sprocklets ../sprocklets] [--website ../sprocklets_website] [BOARD ...]

Run it after a PCB changes or a board is added. With board names, only those boards get new STLs;
lib/boards.scad always covers every board. The friendly names are the titles of the website's board pages.

The through-hole layout of a board is <BOARD>/<BOARD>.kicad_pcb and is called <BOARD> here. A surface-mount layout is
<BOARD>/smt_0402/<BOARD>-smt_0402.kicad_pcb and is called <BOARD>-smt_0402: a separate entry with its own size and
openings. The lists say THT or SMD when a board has both. Needs KiCad 10 (kicad-cli and its Python module pcbnew).

Everything is in the board's own frame, in mm: x along the chain from the In edge, y across it
(KiCad's y, flipped), z = 0 at the bottom of the PCB.
"""
import argparse
import json
import os
import re
import struct
import subprocess
import sys
import tempfile
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import pcbnew

ROOT = Path(__file__).resolve().parent.parent

SUPPORT_DEPTH = 1.5   # how far the base ledges reach under a board edge
HOLD_DEPTH = 1.2      # how far the lid ribs reach over a board edge
PAD_MARGIN = 0.4      # solder fillet around a pad
PART_MARGIN = 0.4     # air around a component
MIN_RUN = 3.0         # shortest piece of free edge worth using

# Parts whose footprint has no 3D model: footprint prefix -> (size x, size y, top above PCB bottom).
# None: take the size from the courtyard.
NO_MODEL = {
    # 12.0 x 3.0 x 18.3 mm: description of Fuse_Bourns_MF-R250.kicad_mod in the sprocklets repo
    "Fuse_Bourns_MF-R250": (12.0, 3.0, 1.6 + 18.3),
    # 4.83 x 3.41 x 1.60 mm at most: Bourns MF-MSMF data sheet, MF-MSMF250/16X (P-USB-CP, smt_0402)
    "Fuse_1812_4532Metric": (4.83, 3.41, 1.6 + 1.6),
    # 1.5 x 1.5 mm; the height is INFERRED and doesn't matter to the case (G-SHT-01)
    "Sensirion_DFN-4": (1.5, 1.5, 1.6 + 0.6),
    # INFERRED: AM2302 body about 25 mm tall, not measured. It passes through the lid, so the case
    # doesn't depend on it.
    "ASAIR_AM2302": (None, None, 1.6 + 25.1),
}

# USB plug openings of host modules, as offsets from the module's bounding box in its 3D model:
# (side, x0, x1, y0, y1 from the box minimum, z0, z1 from the PCB bottom)
MODULE_USB = {
    "WEMOS_D1_mini_2su": ("-x", 0.84, 6.5, 9.72, 17.56, 9.74, 12.60),
    "Waveshare_ESP32-H2-Zero": ("+y", 4.53, 13.47, 17.2, 24.49, 5.74, 8.94),
}


def find_pcbs(sprocklets):
    """Every layout of every board, except boards/dev: the programmer adapters there are never part of a chain."""
    pcbs = [p for p in sprocklets.glob("boards/*/*/*.kicad_pcb") if p.stem == p.parent.name]
    pcbs += [p for p in sprocklets.glob("boards/*/*/smt_*/*.kicad_pcb") if p.stem == f"{p.parent.parent.name}-{p.parent.name}"]
    return sorted((p for p in pcbs if p.relative_to(sprocklets).parts[1] != "dev"), key=lambda p: ("PCGS".index(p.stem[0]), p.stem))


def friendly_names(stems, website):
    """{"G-LED-5V": "G-LED-5V - Single LED cog", ...}. The Customizer uses , : [ ] itself and leaves out ( )."""
    names = {}
    for stem in stems:
        board, smd, _ = stem.partition("-smt_")
        page = website / "src/content/boards" / f"{board}.md"
        title = re.search(r"^title: *(.+?) *$", page.read_text(), re.M) if page.exists() else None
        if not title:
            sys.exit(f"{board}: no title in {page}, which the board list needs")
        title = title[1].strip("\"'")
        both = board in stems and any(s.startswith(board + "-smt_") for s in stems)
        layout = (" SMD" if smd else " THT") if both else ""
        names[stem] = f"{board}{layout} - {' '.join(re.sub(r'[,:()]', ' ', title).split())}"
        if re.search(r"[\[\]]", names[stem]):
            sys.exit(f"{page}: the Customizer can't show [ or ] in a name")
    return names


def update_lists(names):
    """Write the dropdown of every board slot. After C-RPI-01 only boards with an In plug can follow."""
    for file, kinds in (("sprocklet_case.scad", "PCGS"), ("raspberry_pi_case.scad", "GS")):
        path = ROOT / file
        options = ", ".join(["none:empty"] + [f"{k}:{v}" for k, v in names.items() if k[0] in kinds])
        path.write_text(re.sub(r'^(board_\d+ = "[^"]*";).*$', lambda m: f"{m[1]} // [{options}]", path.read_text(), flags=re.M))


def mm(v):
    return round(pcbnew.ToMM(v), 3)


# ---------------------------------------------------------------- component boxes, from a GLB export

def matrix(node):
    if "matrix" in node:
        m = node["matrix"]
        return [[m[c * 4 + r] for c in range(4)] for r in range(4)]
    x, y, z, w = node.get("rotation", [0, 0, 0, 1])
    s, t = node.get("scale", [1, 1, 1]), node.get("translation", [0, 0, 0])
    rot = [[1 - 2 * (y * y + z * z), 2 * (x * y - z * w), 2 * (x * z + y * w)],
           [2 * (x * y + z * w), 1 - 2 * (x * x + z * z), 2 * (y * z - x * w)],
           [2 * (x * z - y * w), 2 * (y * z + x * w), 1 - 2 * (x * x + y * y)]]
    return [[rot[r][c] * s[c] for c in range(3)] + [t[r]] for r in range(3)] + [[0, 0, 0, 1]]


def multiply(a, b):
    return [[sum(a[r][k] * b[k][c] for k in range(4)) for c in range(4)] for r in range(4)]


def points(gltf, index, parent):
    node = gltf["nodes"][index]
    m = multiply(parent, matrix(node))
    out = []
    if "mesh" in node:
        for prim in gltf["meshes"][node["mesh"]]["primitives"]:
            a = gltf["accessors"][prim["attributes"]["POSITION"]]
            for x in (a["min"][0], a["max"][0]):
                for y in (a["min"][1], a["max"][1]):
                    for z in (a["min"][2], a["max"][2]):
                        out.append([1000 * sum(m[r][k] * v for k, v in enumerate((x, y, z, 1))) for r in range(3)])
    for child in node.get("children", []):
        out += points(gltf, child, m)
    return out


def component_boxes(pcb, tmp, x0, y1):
    glb = tmp / "board.glb"
    kicad("glb", pcb, glb)
    data = glb.read_bytes()
    gltf = json.loads(data[20:20 + struct.unpack("<I", data[12:16])[0]])
    identity = [[float(r == c) for c in range(4)] for r in range(4)]
    boxes = {}
    for root in gltf["scenes"][gltf.get("scene", 0)]["nodes"]:
        m = multiply(identity, matrix(gltf["nodes"][root]))
        for child in gltf["nodes"][root].get("children", []):
            name = gltf["nodes"][child].get("name", "")
            p = points(gltf, child, m)
            if not p or name.startswith("=>"):   # "=>" is the board body
                continue
            # glTF is y-up: (x, z, KiCad y)
            boxes[name] = [min(q[0] for q in p) - x0, y1 - max(q[2] for q in p), min(q[1] for q in p),
                           max(q[0] for q in p) - x0, y1 - min(q[2] for q in p), max(q[1] for q in p)]
    return boxes


# ---------------------------------------------------------------- KiCad exports

def kicad(kind, pcb, out, *extra):
    r = subprocess.run(["kicad-cli", "pcb", "export", kind, "--subst-models", "--no-dnp", "-f",
                        "-o", str(out), *extra, str(pcb)], capture_output=True, text=True)
    if r.returncode or not out.exists():
        sys.exit(f"kicad-cli failed on {pcb}:\n{r.stdout}{r.stderr}")


def ascii_to_binary_stl(src, dst):
    v = [tuple(map(float, line.split()[1:4])) for line in src.open() if line.lstrip().startswith("vertex")]
    out = bytearray()
    n = 0
    for i in range(0, len(v), 3):
        a, b, c = (tuple(round(k, 3) + 0.0 for k in p) for p in v[i:i + 3])
        if a == b or b == c or a == c:
            continue
        out += struct.pack("<12fH", 0, 0, 0, *a, *b, *c, 0)
        n += 1
    dst.write_bytes(b"sprocklet_case, generated from KiCad".ljust(80, b" ") + struct.pack("<I", n) + out)


# ---------------------------------------------------------------- one board

def free_runs(length, blocked):
    """The parts of 0..length that no (a, b) in blocked covers."""
    runs, at = [], 0.0
    for a, b in sorted(blocked) + [(length, length)]:
        if a - at >= MIN_RUN:
            runs.append((round(at, 2), round(min(a, length), 2)))
        at = max(at, b)
    return runs


def read_board(pcb, tmp):
    board = pcbnew.LoadBoard(str(pcb))
    name = pcb.stem
    edges = [d for d in board.GetDrawings() if d.GetLayer() == pcbnew.Edge_Cuts]
    if len(edges) != 1 or edges[0].GetShapeStr() != "Rect":
        sys.exit(f"{name}: only a single rectangle is supported as board outline")
    a, b = edges[0].GetStart(), edges[0].GetEnd()
    x0, x1 = sorted((mm(a.x), mm(b.x)))
    y0, y1 = sorted((mm(a.y), mm(b.y)))
    length, width = round(x1 - x0, 2), round(y1 - y0, 2)

    boxes = component_boxes(pcb, tmp, x0, y1)
    ports, holes, features, parts, modelled = {}, [], [], [], []
    pads = []
    for fp in sorted(board.GetFootprints(), key=lambda f: f.GetReference()):
        ref, lib = fp.GetReference(), str(fp.GetFPID().GetLibItemName())
        if lib.startswith("MountingHole"):
            p = fp.GetPosition()
            holes.append((round(mm(p.x) - x0, 2), round(y1 - mm(p.y), 2)))
            continue
        for pad in fp.Pads():
            if pad.IsOnLayer(pcbnew.B_Cu):
                r = pad.GetBoundingBox()
                pads.append((mm(r.GetLeft()) - x0, y1 - mm(r.GetBottom()), mm(r.GetRight()) - x0, y1 - mm(r.GetTop())))
        if ref not in boxes:
            size = next((v for k, v in NO_MODEL.items() if lib.startswith(k)), None)
            if size is None:
                if fp.Pads():
                    sys.exit(f"{name} {ref}: {lib} has no 3D model; add its size to NO_MODEL")
                continue                                       # logo
            c = fp.GetCourtyard(pcbnew.F_CrtYd).BBox()
            cx, cy = mm(c.GetCenter().x) - x0, y1 - mm(c.GetCenter().y)
            sx, sy = size[0] or mm(c.GetWidth()) - 0.5, size[1] or mm(c.GetHeight()) - 0.5
            if size[0] and fp.GetOrientationDegrees() % 180:
                sx, sy = sy, sx
            boxes[ref] = [cx - sx / 2, cy - sy / 2, 1.6, cx + sx / 2, cy + sy / 2, size[2]]
            shown_as_box = True
        else:
            shown_as_box = False
        box = [round(v, 2) + 0.0 for v in boxes[ref]]
        samtec = lib.startswith("SAMTEC_")
        if samtec:
            # In plugs are TSW (male), Out sockets SSW, except between power board and controller
            # (power Out is male, PWR In is female): connector-and-bus.md
            male, pins = "TSW" in lib, int(lib.split("-")[1]) % 100
            row = [mm(p.GetPosition().x) - x0 for p in fp.Pads()]
            ys = [y1 - mm(p.GetPosition().y) for p in fp.Pads()]
            centre, right = round((min(ys) + max(ys)) / 2, 2), row[0] > length / 2
            if name.startswith(("S-RCN", "S-LCN")):
                right = False                                  # both connectors on the In edge
            role = "in" if (male and pins == 6) or (not male and pins == 8) else "out"
            ports[role] = (pins, "male" if male else "female", length if right else 0.0, centre, 0 if right else 180)
        elif not shown_as_box:
            modelled.append(ref)
        kind = "samtec" if samtec else "box" if shown_as_box else "model"

        through = False
        near = "-y" if box[1] < width - box[4] else "+y"
        if lib.startswith("1776275"):
            features.append(("wires", ref, near, box))
        elif lib.startswith("USB_C_Receptacle"):
            features.append(("usb", ref, "-x", box))
        elif lib.startswith("JST_SH"):
            features.append(("qwiic", ref, near, box))
        elif lib.startswith(("PinHeader", "IDC-Header")):
            features.append(("header", ref, "+z", box))
        elif lib.startswith(("LED_D", "LED_0")):
            features.append(("led", ref, "+z", box))
        elif lib.startswith("ASAIR_AM2302"):
            features.append(("sensor", ref, "+z", box))
            through = True
        elif lib in MODULE_USB:
            if fp.GetOrientationDegrees() != {"-x": -90, "+y": 0}[MODULE_USB[lib][0]]:
                sys.exit(f"{name} {ref}: {lib} is turned; update MODULE_USB")
            side, ax, bx, ay, by, az, bz = MODULE_USB[lib]
            features.append(("usb", ref, side, [round(v, 2) for v in
                             (box[0] + ax, box[1] + ay, az, box[0] + bx, box[1] + by, bz)]))
        parts.append((ref, kind, through, box))

    supports, holds = [], []
    for side in (1, -1):
        def near_edge(lo, hi, depth):
            return hi > width - depth if side > 0 else lo < depth
        m = PAD_MARGIN
        for run in free_runs(length, [(p[0] - m, p[2] + m) for p in pads if near_edge(p[1] - m, p[3] + m, SUPPORT_DEPTH)]):
            supports.append((side, *run))
        m = PART_MARGIN
        for run in free_runs(length, [(p[3][0] - m, p[3][3] + m) for p in parts
                                      if near_edge(p[3][1] - m, p[3][4] + m, HOLD_DEPTH)]):
            holds.append((side, *run))
    return dict(name=name, size=(length, width), ports=ports, holes=sorted(holes), parts=parts,
                features=features, supports=supports, holds=holds, pads=pads, modelled=modelled, origin=(x0, y1))


def scad(v):
    if isinstance(v, bool):
        return "true" if v else "false"
    if v is None:
        return "undef"
    if isinstance(v, str):
        return json.dumps(v)
    if isinstance(v, (list, tuple)):
        return "[" + ", ".join(scad(x) for x in v) + "]"
    return f"{v + 0.0:g}"


def generate(job):
    """Read one board and export its models. Returns its line in the log and its entry in boards.scad."""
    pcb, export = job
    with tempfile.TemporaryDirectory() as t:
        tmp = Path(t)
        b = read_board(pcb, tmp)
        if export:
            origin = f"--user-origin={b['origin'][0]:g}x{b['origin'][1]:g}mm"
            kicad("stl", pcb, tmp / "pcb.stl", "--board-only", origin)
            ascii_to_binary_stl(tmp / "pcb.stl", ROOT / "models" / f"{b['name']}-pcb.stl")
            if b["modelled"]:
                # Without the Samtec models: they are CC BY-ND (sprocklets LICENSE.md). OpenSCAD draws stand-ins.
                kicad("stl", pcb, tmp / "parts.stl", "--no-board-body", "--component-filter",
                      ",".join(b["modelled"]), origin)
                ascii_to_binary_stl(tmp / "parts.stl", ROOT / "models" / f"{b['name']}-parts.stl")
    log = (f"{b['name']}: {b['size'][0]:g} x {b['size'][1]:g}, {len(b['holes'])} holes, "
           f"openings {[f[0] + ' ' + f[1] for f in b['features']]}")
    return log, [f"  [{scad(b['name'])}, {scad(b['size'])},",
                 f"   {scad(b['ports'].get('in'))}, {scad(b['ports'].get('out'))},",
                 f"   {scad(b['holes'])},",
                 "   [" + ",\n    ".join(scad(p) for p in b["parts"]) + "],",
                 "   [" + ",\n    ".join(scad(f) for f in b["features"]) + "],",
                 f"   {scad(b['supports'])},", f"   {scad(b['holds'])},", f"   {scad(bool(b['modelled']))},",
                 "   " + scad([[round(v, 2) + 0.0 for v in p] for p in b["pads"]]) + "],"]


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--sprocklets", type=Path, default=ROOT.parent / "sprocklets")
    ap.add_argument("--website", type=Path, default=ROOT.parent / "sprocklets_website")
    ap.add_argument("boards", nargs="*", help="only export STLs for these boards")
    args = ap.parse_args()
    pcbs = find_pcbs(args.sprocklets)
    if not pcbs:
        sys.exit(f"no boards in {args.sprocklets}")
    unknown = set(args.boards) - {p.stem for p in pcbs}
    if unknown:
        sys.exit(f"unknown board: {', '.join(sorted(unknown))}")

    names = friendly_names([p.stem for p in pcbs], args.website)

    out = ["// GENERATED by tools/generate_boards.py from the KiCad PCBs. Do not edit.",
           "// Board frame, mm: x along the chain from the In edge, y across it, z = 0 at the bottom of the PCB.",
           "//",
           "// [name, [length, width],",
           "//  in port, out port:  [pins, gender, x, y, direction the edge faces]  (undef: none)",
           "//  mounting holes:     [x, y]",
           "//  parts:              [ref, drawn as, goes through the lid, [x0, y0, z0, x1, y1, z1]]",
           "//  openings:           [type, ref, side, [x0, y0, z0, x1, y1, z1]]",
           "//  free edge, bottom:  [side, from x, to x]   side 1 is y = width, -1 is y = 0",
           "//  free edge, top:     [side, from x, to x]",
           "//  has a parts model,",
           "//  pads on the bottom: [x0, y0, x1, y1]]",
           f"support_depth = {SUPPORT_DEPTH};", f"hold_depth = {HOLD_DEPTH};", "BOARDS = ["]
    (ROOT / "models").mkdir(exist_ok=True)
    jobs = [(p, not args.boards or p.stem in args.boards) for p in pcbs]
    with ProcessPoolExecutor(max(1, min(6, (os.cpu_count() or 2) // 2))) as pool:
        for log, entry in pool.map(generate, jobs):
            print(log, flush=True)
            out += entry
    out += ["];", "// [name, friendly name in the lists of the Customizer]", "NAMES = ["]
    out += [f"  {scad(item)}," for item in names.items()] + ["];", ""]
    (ROOT / "lib").mkdir(exist_ok=True)
    (ROOT / "lib" / "boards.scad").write_text("\n".join(out))
    update_lists(names)


if __name__ == "__main__":
    main()
