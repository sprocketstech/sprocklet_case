# sprocklet_case

A parametric case for a chain of [Sprocklets](https://sprocklets.sprockets.tech), in OpenSCAD. List your boards in the
order they plug together, and you get a base and a snap-on lid with mounts and openings in the right places.

![A chain of seven boards in its case](docs/preview.png)

## Make a case

You need [OpenSCAD](https://openscad.org) 2021.01 or later, and nothing else.

1. Open `sprocklet_case.scad` and pick the boards from the lists in the Customizer (*Window → Customizer*), in plug order, up
   to 20. Leave the other slots at `none`.
2. Press F5. The boards appear inside the see-through case. *Lift lid* opens it.
3. Set *part* to `base`, press F6, and export the STL. Do the same for `lid`, and for
   `light_pipe` if the chain has a `P-USB-CP`.

Or do it all from a terminal:

```bash
./build-case P-USB-CP C-ESP-12P G-LED-5V S-TRM-01     # → out/P-USB-CP_C-ESP-12P_.../{base.stl,lid.stl,light_pipe.stl,preview.png}
./build-case -D 'mount="screw"' C-ESP-H2 G-LED-WS     # -D sets any parameter
```

### With a Raspberry Pi

`raspberry_pi_case.scad` makes one case for a Raspberry Pi and its chain. Choose *pi model*, then pick the boards from the
lists. The first board is always the `C-RPI-01` adapter, so the list starts with the board after it.

![A Raspberry Pi 5 and its chain in one case](docs/preview-pi.png)

```bash
./build-case --pi 5 G-LED-5V G-GPIO-01 S-TRM-01       # or 4B, 3B (also B+), 3A+, Zero (also W and 2 W)
./build-case --pi 5 --square-off G-LED-5V S-TRM-01    # a plain rectangle
./build-case --pi 5 --perpendicular G-LED-5V          # the chain runs away from the Pi
```

- The adapter lies beside pin 1 of the Pi's GPIO header, so the ribbon cable stays inside. Power, video, USB, Ethernet and
  the SD card are on outside walls.
- *Chain direction*: `parallel` runs the chain along the GPIO header, `perpendicular` runs it straight away from the Pi.
- **Rows:** a parallel chain has to turn left first (`S-LCN-*`), away from the Pi. The terminal blocks of its first two rows
  then face each other. A perpendicular chain can turn right first (`S-RCN-*`), which leaves them on the outside, but no row
  can go back past the adapter.
- *Square off* makes the case a plain rectangle. If the chain reaches more than 5 mm further than the Pi, the USB ports
  stay in the outside wall and the SD card (and the power button of a Pi 5) ends up inside: you have to take the Pi out to
  reach it. The Zero has no ports at that end, so its SD card stays reachable.
- Put the striped wire of the cable on Pi pin 1, the header pin nearest the SD card and the middle of the board. Connect it
  and check it before you close the lid.
- **The room for the cable is an estimate.** Measure how high its plug and the bend stand above the Pi, and set
  *cable height*. The standard 254 mm cable has to be folded up: use a shorter one if you can.
- The Pi is held by pegs (or M2.5 screws or inserts) and by tubes in the lid. Slots in the lid cool it. There is no opening
  for HATs or for camera and display cables.
- The whole chain gets at most 1 A from the Pi.

A chain that can't be plugged together is refused, with the reason. Notes about openings appear in the OpenSCAD console.

## What you get

| | |
|---|---|
| **Mounting holes** | Press-fit pegs with crush ribs. Or set *mount* to `screw` (M3 into plastic) or `insert` (4 mm hole for M3 heat-set inserts) |
| **Boards without holes** | Most cogs have none. Ledges in the base and ribs in the lid grip their long edges, only where the edge is free of parts and solder |
| **Side openings** | USB, terminal block wires and Qwiic. The low ones are open at the seam, so wires can stay connected when the lid comes off |
| **Terminal blocks** | Holes in the side for the wires and in the lid for a screwdriver. *Terminal openings* leaves out either |
| **Lid openings** | Pin headers and the DHT22, which sticks out, away from the warm boards |
| **Cooling** | Slots in both long sides, along every board |
| **Light pipe** | Brings the light of the power LED to the top of the lid, in a sleeve that keeps it out of the case |
| **Corners** | `S-RCN-*` turns the chain right and `S-LCN-*` turns it left. Use them in turn for as many rows as you like, and the case follows |
| **Continuing the chain** | *Open end* leaves the last Out socket reachable |

## Print and fit

- Print base and lid as exported: the lid comes out upside down. No support needed.
- Print the light pipe in clear filament, solid, or cut 5 mm acrylic rod to the length shown in the console. Push it in
  from above.
- **Print a small one first**, for example `./build-case S-TRM-01`, to check the fit on your printer. Pegs too loose or too
  tight: change *peg interference*. Lid too tight: raise *lid fit*. Lid doesn't click: raise *snap*.
- Trim soldered leads to 4 mm or less. The regulator on `P-USB-CP` has long ones.
- To open the case, twist a flat screwdriver in the slots near the ends.
- `P-USB-CP` gets warm at high load. Keep the slots beside it clear, and consider PETG instead of PLA.

## Limits

- The USB port of the D1 mini on a `C-ESP-12P` faces the power board. Take the lid off to use it.
- Corners must alternate: two that turn the same way lead the chain back into itself.
- With three rows or more, the inner rows have no side wall, so no cooling slots. Terminal blocks that face another
  row get their opening in the lid.

## When a board changes

The Raspberry Pi models are in `lib/pi.scad`, with sizes from Raspberry Pi's mechanical drawings.

`lib/boards.scad` and `models/` are generated from the KiCad PCBs. With KiCad 10 and the `sprocklets` repo beside this one:

```bash
python3 tools/generate_boards.py     # or --sprocklets PATH
tests/run                            # renders and checks many chains, in about a minute on a fast computer
```

The generator also writes the board lists in `sprocklet_case.scad` and `raspberry_pi_case.scad`. Their friendly names are the
titles of the board pages in the `sprocklets_website` repo, which has to be beside this one too. A surface-mount layout,
`<BOARD>/smt_0805/<BOARD>-smt_0805.kicad_pcb`, becomes an entry of its own, and the lists then say THT or SMD. On the
command line it is called `<BOARD>-smt_0805`. A part with a
new kind of opening needs a line in `read_board()` in the generator. A part without a 3D model needs its size in `NO_MODEL`.

## Licence

[CC BY-SA 4.0](LICENSE). The files in `models/` contain 3D models from the
[KiCad library](https://www.kicad.org/libraries/license/) (CC BY-SA 4.0 with an exception) and from the `sprocklets` repo.
The Samtec connectors are simple stand-ins, because the licence of Samtec's models doesn't allow changed copies.
