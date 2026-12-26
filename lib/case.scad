// The case. Included by ../sprocklet_case.scad and ../raspberry_pi_case.scad, which hold the parameters.
// import() paths are relative to those files.
//
// z = 0 is the bottom of the PCBs. Base and lid part at the top of the PCBs, so every side opening
// is open towards the seam: connectors drop in from above, and wires can stay connected.

$fn = 32;
e = 0.01;

pcb = 1.6;                    // spec mechanical.md#pcb-requirements
hole = 3.2;                   // spec mechanical.md#mounting-holes
post = 6.4;                   // stays inside the 3.45 mm radius that mechanical.md keeps free of tracks
pitch = 2.54;
lip = 4;                      // overlap of base and lid
hold_gap = 0.1;               // between the lid ribs and the boards
rib = 4;                      // length of a lid rib on a wall, short to leave room for cooling slots
rib_free = 8;                 // the same between two rows, where it stands free
part_gap = 0.3;               // between a lid rib and a part of the next row
vent = 2;                     // width of a cooling slot
su = 12.7;                    // spec mechanical.md#sprocklet-unit
pipe = 5;                     // light pipe: shaft, with a head that rests in the lid
pipe_head = [7, 0.8];         // diameter, height
pipe_gap = 0.5;               // between the LED and the pipe

seam = pcb;
floor_top = -standoff;
bottom = floor_top - floor_thickness;

// ---------------------------------------------------------------- board records (see boards.scad)

function find(name) = let (i = [for (i = [0:len(BOARDS) - 1]) if (BOARDS[i][0] == name) i])
    assert(len(i) == 1, str("Unknown board \"", name, "\". Known boards: ", [for (b = BOARDS) b[0]]))
    BOARDS[i[0]];
function b_name(b) = b[0];
function b_size(b) = b[1];
function b_in(b) = b[2];
function b_out(b) = b[3];
function b_holes(b) = b[4];
function b_parts(b) = b[5];
function b_openings(b) = b[6];
function b_supports(b) = b[7];
function b_holds(b) = b[8];
function b_modelled(b) = b[9];
function b_pads(b) = b[10];

// The Raspberry Pi, if there is one, is a record at the end of the list, after the chain (see pi.scad)
has_pi = pi_model != "none";
function is_pi(b) = has_pi && b_name(b) == str("PI-", pi_model);
function chain_length(bs) = len(bs) - (has_pi ? 1 : 0);
function hole_of(b) = is_pi(b) ? pi_hole : hole;
function post_of(b) = is_pi(b) ? pi_post : post;
function mount_of(b) = is_pi(b) && mount == "none" ? "peg" : mount;       // the Pi has no edges to hold it by
function cable_inside(b) = has_pi && b_name(b) == "C-RPI-01";            // its header isn't reached through the lid

// ---------------------------------------------------------------- placing the chain
// A pose is [x, y, s]: where the middle of the In edge is, and s = 1 (chain runs to +x) or -1 (to -x).

function in_point(b) = is_undef(b_in(b)) ? [0, b_size(b)[1] / 2] : [b_in(b)[2], b_in(b)[3]];
function to_world(b, p, q) = [p[0], p[1]] + p[2] * (q - in_point(b));
function next_pose(b, p) = let (o = b_out(b), q = to_world(b, p, [o[2], o[3]]))
    [q[0], q[1], p[2] * (o[4] == 0 ? 1 : -1)];
function place(bs, i = 0, p = [0, 0, 1]) = i == len(bs) ? [] :
    concat([p], i == len(bs) - 1 ? [] : place(bs, i + 1, next_pose(bs[i], p)));

function rect(b, p) = let (u = to_world(b, p, [0, 0]), v = to_world(b, p, b_size(b)))
    [min(u[0], v[0]), min(u[1], v[1]), max(u[0], v[0]), max(u[1], v[1])];
function inside(q, r) = q[0] > r[0] + e && q[0] < r[2] - e && q[1] > r[1] + e && q[1] < r[3] - e;
function overlap(r, t) = min(r[2], t[2]) - max(r[0], t[0]) > 0.1 && min(r[3], t[3]) - max(r[1], t[1]) > 0.1;

// The smallest rectangle around all of them
function bounds(rs) = [min([for (r = rs) r[0]]), min([for (r = rs) r[1]]), max([for (r = rs) r[2]]), max([for (r = rs) r[3]])];

// The Pi lies beside the first board, along the first row or (turned) across its end. Squared off, one end of the Pi is
// in line with the outside of the chain. That is the end with the USB ports if the rows reach further than the Pi,
// because the USB ports must stay in an outside wall
function pi_pose(b, rs) = let (c = bounds(rs), size = b_size(b), usb = has_usb_edge(pi_model))
    turned ? [rs[0][0] - pi_gap - size[0],
              (!square_off ? rs[0][3] : usb && c[3] - c[1] > size[1] ? c[1] + size[1] : c[3]) - size[1] / 2, 1] :
    [!square_off ? rs[0][0] : usb && c[2] - c[0] > size[0] ? c[2] - size[0] : c[0], rs[0][1] - pi_gap - size[1] / 2, 1];
// Closes the gap between the Pi and the boards beside it
function gap_fill(pi, rs) = [for (r = rs) let (x0 = max(r[0], pi[0]), x1 = min(r[2], pi[2]), y0 = max(r[1], pi[1]), y1 = min(r[3], pi[3]))
    if (turned && r[0] < pi[2] + pi_gap + 0.1 && y1 - y0 > 0.1) [pi[2] - e, y0, r[0] + e, y1]
    else if (!turned && r[1] < pi[3] + pi_gap + 0.1 && x1 - x0 > 0.1) [x0, pi[3] - e, x1, r[1] + e]];
// How far the outside of a squared-off case is from this edge of the Pi. Openings reach through up to 5 mm
function setback(b, p, rs, side) = !square_off || !is_pi(b) ? 0 : let (r = rect(b, p), c = bounds(rs),
        d = side == "-x" ? r[0] - c[0] : side == "+x" ? c[2] - r[2] : side == "-y" ? r[1] - c[1] : c[3] - r[3]) d < 5 ? d : 0;
// Snap ridges in the end walls of a squared-off case, where no board is behind the wall: [x, y] on the wall, side
function fill_snaps(bs, rs) = !square_off || !has_pi ? [] : let (n = len(bs), c = bounds(rs), pi = rs[n - 1])
    [for (s = [-1, 1]) for (y = [(pi[1] + pi[3]) / 2, (rs[0][1] + rs[0][3]) / 2])
        let (x = s < 0 ? c[0] : c[2])
        if (len([for (i = [0:n - 1]) if (inside([x - 6 * s, y], rs[i])) i]) == 0) [x, y, s]];

module at_board(b, p) {
    translate([p[0], p[1], 0]) rotate(p[2] > 0 ? 0 : 180) translate([-in_point(b)[0], -in_point(b)[1], 0]) children();
}

module box(a, b) { translate(a) cube([for (i = [0:2]) max(b[i] - a[i], 0)]); }

function side_dir(s) = s == "-x" ? [-1, 0] : s == "+x" ? [1, 0] : s == "-y" ? [0, -1] : [0, 1];

// ---------------------------------------------------------------- checks

module check_chain(names, bs, ps, rs) {
    n = len(bs);
    for (i = [0:1:n - 2]) {
        o = b_out(bs[i]);
        t = b_in(bs[i + 1]);
        assert(!is_undef(o), str(names[i], " has no Out connector, so ", names[i + 1], " can't follow it"));
        assert(!is_undef(t), str(names[i + 1], " has no In connector: it can only be the first board"));
        assert(o[0] == t[0], str(names[i], " (", o[0], "-pin Out) doesn't fit ", names[i + 1], " (", t[0], "-pin In)"));
    }
    for (i = [0:1:n - 1]) for (j = [i + 1:1:n - 1])
        assert(!overlap(rs[i], rs[j]), str(names[i], " (board ", i + 1, ") and ", names[j], " (board ", j + 1,
            ") would be in the same place. A chain that turns the same way twice runs back into itself: use S-RCN-* (right) and S-LCN-* (left) in turn"));
    if (len([for (b = names) if (b[0] == "C") b]) != 1)
        echo(str("NOTE: a working chain has exactly one controller (C-*), this one has ", len([for (b = names) if (b[0] == "C") b])));
    cogs = len([for (b = names) if (b[0] == "G") b]);
    if (has_pi && cogs > 5)
        echo(str("NOTE: ", cogs, " cogs need about ", 10 * cogs, " mA at 3.3 V. The usual figure for what a Raspberry Pi can supply there is 50 mA"));
    if (!is_undef(b_in(bs[0])))
        echo(str("NOTE: the chain starts with the In connector of ", names[0], ", so the end wall is open there"));
}

// ---------------------------------------------------------------- the case

module sprocklet_case(names) {
    assert(len(names) > 0, "Choose at least one board");
    assert(wall >= 2.4, "wall must be at least 2.4 mm: base and lid each take half of it at the seam");
    assert(clearance >= 0.4, "clearance must be at least 0.4 mm: the D1 mini reaches 0.3 mm over the board edge");
    chain = [for (n = names) find(n)];
    pi = has_pi ? [pi_record(pi_model)] : [];
    // Checked before placing: a board without Out can't have a next one
    for (i = [0:1:len(chain) - 2])
        assert(!is_undef(b_out(chain[i])), str(names[i], " has no Out connector, so ", names[i + 1], " can't follow it"));
    chain_ps = place(chain);
    chain_rs = [for (i = [0:len(chain) - 1]) rect(chain[i], chain_ps[i])];
    check_chain(names, chain, chain_ps, chain_rs);
    pi_ps = [for (b = pi) pi_pose(b, chain_rs)];
    pi_rs = [for (i = [0:1:len(pi) - 1]) rect(pi[i], pi_ps[i])];
    for (r = pi_rs) for (i = [0:len(chain) - 1])
        assert(turned ? chain_rs[i][0] > r[2] : chain_rs[i][1] > r[3], str(names[i], " (board ", i + 1,
            ") would be on the side of the Raspberry Pi. ", turned ? "No row can go back past C-RPI-01: move a corner" :
            "Turn left first: use S-LCN-* before S-RCN-*"));
    bs = concat(chain, pi);
    ps = concat(chain_ps, pi_ps);
    rs = concat(chain_rs, pi_rs, [for (r = pi_rs) each gap_fill(r, chain_rs)],
        square_off && has_pi ? [bounds(concat(chain_rs, pi_rs))] : []);
    last = len(chain) - 1;
    if (square_off && has_pi && open_end && !is_undef(b_out(chain[last])))
        assert(!is_taken(last, bs, ps, rs, [b_size(chain[last])[0] + 4, b_out(chain[last])[3]]),
            "open_end needs the last board at an outside wall. Turn off square_off, or change the length of the chain");

    top = max([for (b = bs) for (q = b_parts(b)) if (!q[2]) q[3][5]]) + headroom;
    lo = [min([for (r = rs) r[0]]), min([for (r = rs) r[1]])] - (clearance + wall) * [1, 1];
    hi = [max([for (r = rs) r[2]]), max([for (r = rs) r[3]])] + (clearance + wall) * [1, 1];
    echo(str("Case for ", names, ": ", hi[0] - lo[0], " x ", hi[1] - lo[1], " x ", top + roof_thickness - bottom, " mm outside"));

    // For tests/run: the wall between neighbouring ports, for every Pi
    if (part == "port-gaps") for (m = PIS) for (a = m[3]) {
        next = [for (b = m[3]) if (b[1] == a[1] && b[2] > a[2]) (b[2] - b[8]) - (a[2] + a[8])];
        if (len(next) > 0) echo(str("port gap ", min(next)));
    }
    else if (part == "base") base(bs, ps, rs);
    else if (part == "lid") lid_printable(top) lid(bs, ps, rs, top);
    else if (part == "light_pipe") {
        leds = [for (b = bs) for (o = b_openings(b)) if (o[0] == "led") o[3][5]];
        assert(led == "pipe" && len(leds) > 0, "No light pipe: this chain has no LED, or led is not \"pipe\"");
        for (k = [0:1:len(leds) - 1]) translate([k * 12, 0, 0]) light_pipe(pipe_length(leds[k], top));
        echo(str("Light pipe: ", pipe_length(leds[0], top), " mm long, shaft ", pipe, " mm. Print it in clear filament, or cut acrylic rod to length"));
    }
    else if (part == "print") {
        base(bs, ps, rs);
        translate([0, lo[1] - hi[1] - 8, bottom]) translate([0, lo[1] + hi[1], 0])
            lid_printable(top) lid(bs, ps, rs, top);
    }
    else if (part == "collision-base" || part == "collision-lid") {
        // For tests/run: what the case has in common with the parts of the boards and with everything
        // that has to pass through its openings. Must be empty.
        intersection() {
            if (part == "collision-base") base(bs, ps, rs, pegs = false); else lid(bs, ps, rs, top);
            union() for (i = [0:len(bs) - 1]) at_board(bs[i], ps[i]) {
                board_boxes(bs[i]);
                plugs(i, bs, ps, rs, top);
            }
        }
    }
    else if (part == "collision-seam") {
        // For tests/run: base and closed lid, lifted a hair because they rest on each other. Must be empty.
        intersection() {
            base(bs, ps, rs);
            translate([0, 0, 0.02]) lid(bs, ps, rs, top);
        }
    }
    else {
        // Boards first: OpenSCAD only shows through a transparent object what was drawn before it
        if ($preview && show_boards)
            for (i = [0:len(bs) - 1]) at_board(bs[i], ps[i]) board_model(bs[i]);
        if (!$preview) echo("NOTE: this is the assembly view. Set part to \"base\" or \"lid\" to export an STL for printing");
        color([0.25, 0.45, 0.75], case_opacity) base(bs, ps, rs);
        if (led == "pipe") color([1, 1, 0.85], 0.8) for (i = [0:len(bs) - 1]) at_board(bs[i], ps[i])
            for (o = b_openings(bs[i])) if (o[0] == "led")
                translate([led_at(o)[0], led_at(o)[1], top + roof_thickness + lift_lid - 0.1]) mirror([0, 0, 1]) light_pipe(pipe_length(o[3][5], top));
        color([0.55, 0.7, 0.9], case_opacity) translate([0, 0, lift_lid]) lid(bs, ps, rs, top);
    }
}

module lid_printable(top) {
    translate([0, 0, top + roof_thickness]) rotate([180, 0, 0]) children();
}

// ---------------------------------------------------------------- light pipe

function led_at(o) = [(o[3][0] + o[3][3]) / 2, (o[3][1] + o[3][4]) / 2];
function pipe_length(led_top, top) = top + roof_thickness - led_top - pipe_gap;

// Head down, as it is printed
module light_pipe(length) {
    cylinder(d = pipe_head[0] - 0.2, h = pipe_head[1]);
    cylinder(d = pipe, h = length - 0.6);
    translate([0, 0, length - 0.6 - e]) cylinder(d1 = pipe, d2 = pipe - 1, h = 0.6);
}

// Around the LED and the pipe, so the light doesn't spill into the case. Hangs from the lid
module led_sleeve(o, top) {
    // 2 mm over the LED, but clear of the board and the small parts beside a flat SMD one
    z = max(o[3][5] - 2, pcb + 1);
    translate([led_at(o)[0], led_at(o)[1], z]) cylinder(d = 8.4, h = top - z + e);
}

module led_bore(o, top) {
    translate([led_at(o)[0], led_at(o)[1], 0]) {
        translate([0, 0, o[3][5] - 3]) cylinder(d = 6.4, h = 3 + pipe_gap);
        cylinder(d = pipe + 0.2, h = top + roof_thickness + 1);
        translate([0, 0, top + roof_thickness - pipe_head[1]]) cylinder(d = pipe_head[0], h = 2);
    }
}

// The outline of all boards together, grown by d, with round corners if r is true
module outline(rs, d, r = false) {
    module all() for (t = rs) translate([t[0] - e, t[1] - e]) square([t[2] - t[0] + 2 * e, t[3] - t[1] + 2 * e]);
    if (r) offset(r = d) all(); else offset(delta = d) all();
}

module wall_between(rs, d0, d1, z0, z1, round0 = false) {
    translate([0, 0, z0]) linear_extrude(z1 - z0, convexity = 10) difference() {
        outline(rs, d1, true);
        outline(rs, d0, round0);
    }
}

outer = clearance + wall;
middle = clearance + wall / 2;

module base(bs, ps, rs, pegs = true) {
    peg_boards = [for (i = [0:len(bs) - 1]) if (mount_of(bs[i]) == "peg") i];
    n = len(bs);
    difference() {
        union() {
            translate([0, 0, bottom]) linear_extrude(floor_thickness, convexity = 10) outline(rs, outer, true);
            wall_between(rs, clearance, outer, floor_top - e, seam);
            wall_between(rs, middle + lid_fit / 2, outer, seam - e, seam + lip - 0.15, true);
            translate([0, 0, floor_top - e]) linear_extrude(standoff + e, convexity = 10)
                for (i = [0:n - 1]) at_board(bs[i], ps[i]) {
                    for (s = b_supports(bs[i])) edge_area(i, bs, ps, rs, s, support_depth);
                    if (mount_of(bs[i]) != "none") for (h = b_holes(bs[i])) translate(h) circle(d = post_of(bs[i]));
                }
        }
        if (snap > 0) snap_ring(bs, ps, rs, middle - lid_fit / 2 + 1.25 * snap + 0.05, 0.5);
        for (i = [0:n - 1]) at_board(bs[i], ps[i]) {
            side_openings(i, bs, ps, rs);
            if (mount == "screw" || mount == "insert") for (h = b_holes(bs[i]))
                translate([h[0], h[1], bottom + 0.8]) cylinder(d = hole_of(bs[i]) - (mount == "insert" ? -0.8 : 0.6), h = 50);
        }
    }
    if (pegs) {
        translate([0, 0, -2 * e]) linear_extrude(pcb + 0.4 + 2 * e, convexity = 10)
            for (i = peg_boards) at_board(bs[i], ps[i]) for (h = b_holes(bs[i])) translate(h) peg_profile(hole_of(bs[i]));
        for (i = peg_boards) at_board(bs[i], ps[i]) for (h = b_holes(bs[i]))
            translate([h[0], h[1], pcb + 0.4 - e]) linear_extrude(1.2, scale = 0.6) peg_profile(hole_of(bs[i]));
    }
}

// Three crush ribs make the press fit and give way in a tight hole
module peg_profile(hole) {
    circle(d = hole - 0.2);
    for (a = [0:120:240]) rotate(a) translate([(hole + peg_interference) / 2 - 0.4, 0]) circle(r = 0.4, $fn = 12);
}

module lid(bs, ps, rs, top) {
    n = len(bs);
    difference() {
        union() {
            translate([0, 0, top]) linear_extrude(roof_thickness, convexity = 10) outline(rs, outer, true);
            wall_between(rs, clearance, outer, seam + lip, top + e);
            wall_between(rs, clearance, middle - lid_fit / 2, seam, seam + lip + e);
            if (snap > 0) snap_ring(bs, ps, rs, middle - lid_fit / 2 + snap, 0);
            translate([0, 0, seam + hold_gap]) linear_extrude(top + e - seam - hold_gap, convexity = 10)
                for (i = [0:n - 1]) at_board(bs[i], ps[i]) for (s = b_holds(bs[i]))
                    if (!(cable_inside(bs[i]) && s[0] < 0 && !turned))        // the ribbon cable crosses this edge
                    for (r = ribs(s, is_taken(i, bs, ps, rs, [(s[1] + s[2]) / 2, s[0] > 0 ? b_size(bs[i])[1] + 1 : -1]) ? rib_free : rib))
                    if (!rib_blocked(i, bs, ps, r)) edge_area(i, bs, ps, rs, r, hold_depth, above = true);
            if (led == "pipe") for (i = [0:n - 1]) at_board(bs[i], ps[i])
                for (o = b_openings(bs[i])) if (o[0] == "led") led_sleeve(o, top);
            for (i = [0:n - 1]) if (is_pi(bs[i]) && mount_of(bs[i]) == "peg") at_board(bs[i], ps[i]) pi_holders(bs[i], top);
        }
        for (i = [0:n - 1]) at_board(bs[i], ps[i]) {
            side_openings(i, bs, ps, rs);
            roof_openings(i, bs, ps, rs, top);
            if (side_vents) { if (is_pi(bs[i])) pi_vents(bs[i], top); else vents(i, bs, ps, rs, top); }
        }
        // Slots to pry the lid off with a screwdriver, beside the snap ridges at both ends
        for (i = [0:n - 1]) if (is_pi(bs[i])) at_board(bs[i], ps[i]) for (s = pi_snaps(pi_model))
            wall_opening(b_size(bs[i]), s[0], s[1] - 4, s[1] + 4, seam + lip - e, seam + lip + 1.4, outer - 1.2 + setback(bs[i], ps[i], rs, s[0]));
        for (s = fill_snaps(bs, rs)) translate([s[0] + s[2] * (outer - 0.1), s[1], seam + lip + 0.7]) cube([2.2, 8, 1.4 + 2 * e], center = true);
        for (i = [0, chain_length(bs) - 1]) at_board(bs[i], ps[i]) {
            size = b_size(bs[i]);
            x = i == 0 ? min(7, size[0] / 2) : max(size[0] - 7, size[0] / 2);
            for (y = [-outer - 1, size[1] + outer - 1.2]) box([x - 4, y, seam + lip - e], [x + 4, y + 2.2, seam + lip + 1.4]);
        }
    }
}

// Tubes that hold the Pi down around its pegs, but not beside pin 1 of the header, where the plug of the cable is
module pi_holders(b, top) {
    size = b_size(b);
    for (h = b_holes(b)) if (!at_pin_1(size, h)) translate([h[0], h[1], seam + hold_gap]) difference() {
        cylinder(d = 5.6, h = top + e - seam - hold_gap);
        translate([0, 0, -1]) cylinder(d = 3.6, h = 5);
    }
}

// Slots in the roof above the Pi, whose sides are full of ports
module pi_vents(b, top) {
    size = b_size(b);
    if (turned) for (y = [12 : 5 : size[1] - 12]) box([8, y - vent / 2, top - e], [size[0] - 8, y + vent / 2, top + roof_thickness + 1]);
    else for (x = [12 : 5 : size[0] - 12]) box([x - vent / 2, 8, top - e], [x + vent / 2, size[1] - 8, top + roof_thickness + 1]);
}

// Short ribs at both ends of a long free edge, one in the middle of a short one
function ribs(s, len) = let (l = s[2] - s[1]) l <= len ? [s] :
    l < 20 ? [[s[0], (s[1] + s[2] - len) / 2, (s[1] + s[2] + len) / 2]] :
    [[s[0], s[1], s[1] + len], [s[0], s[2] - len, s[2]]];

// A strip (2D) along a board edge, joined to the wall unless another board is there. s = [side, from x, to x]
module edge_area(i, bs, ps, rs, s, depth, above = false) {
    w = b_size(bs[i])[1];
    y = s[0] > 0 ? w + 1 : -1;
    taken = len([for (x = [s[1] + 0.1, (s[1] + s[2]) / 2, s[2] - 0.1]) if (is_taken(i, bs, ps, rs, [x, y])) x]) > 0;
    // 0.05: strips of two rows must overlap, not meet in a point. But above the boards,
    // stay clear of a part at the very edge of the other row, such as a terminal block
    out = !taken ? clearance + 0.2 : above && part_near(i, bs, ps, s, 0, part_gap) ? -part_gap : 0.05;
    translate([s[1], s[0] > 0 ? w - depth : -out]) square([s[2] - s[1], depth + out]);
}

// Does a part of another board reach over the edge into this rib? (The D1 mini is wider than its board)
function rib_blocked(i, bs, ps, r) = part_near(i, bs, ps, r, hold_depth, 0);

// Is a part of another board within a strip along an edge, from `depth` inside the board to `out` outside it?
function part_near(i, bs, ps, r, depth, out) = let (
        w = b_size(bs[i])[1],
        u = to_world(bs[i], ps[i], [r[1], r[0] > 0 ? w - depth : -out]),
        v = to_world(bs[i], ps[i], [r[2], r[0] > 0 ? w + out : depth]),
        t = [min(u[0], v[0]), min(u[1], v[1]), max(u[0], v[0]), max(u[1], v[1])])
    len([for (j = [0:len(bs) - 1]) if (j != i) for (q = b_parts(bs[j]))
        let (a = to_world(bs[j], ps[j], [q[3][0], q[3][1]]), c = to_world(bs[j], ps[j], [q[3][3], q[3][4]]))
        if (min(t[2], max(a[0], c[0])) - max(t[0], min(a[0], c[0])) > 0.05 &&
            min(t[3], max(a[1], c[1])) - max(t[1], min(a[1], c[1])) > 0.05) j]) > 0;

function is_taken(i, bs, ps, rs, q) =
    len([for (j = [0:len(rs) - 1]) if (j != i && inside(to_world(bs[i], ps[i], q), rs[j])) j]) > 0;

// Ridges beside each joint and near both ends of the chain, where no side opening can be.
// Triangular, so they print without support and slide over each other. d is how far the tip is out.
// The groove is one step of the triangle deeper than the ridge, so the steps never catch.
module snap_ring(bs, ps, rs, d, longer) {
    n = len(bs);
    steps = 8;
    h = 2 * snap + 0.6;
    for (k = [0:steps - 1]) {
        t = abs((k + 0.5) / steps * 2 - 1);               // 1 at the edges, 0 at the tip
        translate([0, 0, seam + lip / 2 + (k / steps - 0.5) * h]) linear_extrude(h / steps + e, convexity = 10)
            intersection() {
                difference() { outline(rs, d - t * snap, true); outline(rs, clearance); }
                union() {
                for (s = fill_snaps(bs, rs)) translate([s[0], s[1]]) square([20, 8 + 2 * longer], center = true);
                for (i = [0:n - 1]) at_board(bs[i], ps[i]) if (is_pi(bs[i])) for (s = pi_snaps(pi_model)) {
                    size = b_size(bs[i]);
                    a = s[1] - 4 - longer;
                    if (s[0] == "-x") translate([-10, a]) square([12, 8 + 2 * longer]);
                    else if (s[0] == "+x") translate([size[0] - 2, a]) square([12, 8 + 2 * longer]);
                    else translate([a, s[0] == "-y" ? -10 : size[1] - 2]) square([8 + 2 * longer, 12]);
                } else {
                    size = b_size(bs[i]);
                    snap_zone(size, i == 0 ? min(7, size[0] / 2) : 0, longer);
                    if (i == chain_length(bs) - 1) snap_zone(size, max(size[0] - 7, size[0] / 2), longer);
                }
                }
            }
    }
}

module snap_zone(size, x, longer) {
    translate([x - 4 - longer, -10]) square([8 + 2 * longer, size[1] + 20]);
}

// ---------------------------------------------------------------- openings, in the board's frame

// A hole through the wall on one side: a..b along the wall, z0..z1, starting `from` the board edge outwards
// `more` is how much further out the wall is than usual
module wall_opening(size, side, a, b, z0, z1, from = 0, more = 0) {
    // No thin bridge above the seam: an opening that nearly reaches it goes all the way
    z = z0 > seam && z0 < seam + lip + 1 ? seam - e : z0;
    far = outer + 3 + more;
    if (side == "-x") box([-far, a, z], [-from, b, z1]);
    if (side == "+x") box([size[0] + from, a, z], [size[0] + far, b, z1]);
    if (side == "-y") box([a, -far, z], [b, -from, z1]);
    if (side == "+y") box([a, size[1] + from, z], [b, size[1] + far, z1]);
}

// Is there another board, or its end wall, where the plug or the wires of this opening have to go?
// The other row may end halfway along the opening. No board is shorter than the distance between these points
function opening_points(i, bs, ps, rs, o, more) = let (
        size = b_size(bs[i]), d = side_dir(o[2]), a = span(o)[0] - more, c = span(o)[1] + more)
    [for (k = [0:4]) let (t = a + (c - a) * k / 4)
        is_taken(i, bs, ps, rs, d[0] != 0 ? [d[0] < 0 ? -4 : size[0] + 4, t] : [t, d[1] < 0 ? -4 : size[1] + 4])];
function opening_taken(i, bs, ps, rs, o) = len([for (t = opening_points(i, bs, ps, rs, o, outer)) if (t) t]) > 0;
function opening_enclosed(i, bs, ps, rs, o) = len([for (t = opening_points(i, bs, ps, rs, o, 0)) if (!t) t]) == 0;

// From where to where a side opening goes along its edge
function span(o) = let (q = o[3], x = o[2] == "-x" || o[2] == "+x", lo = x ? q[1] : q[0], hi = x ? q[4] : q[3], c = (lo + hi) / 2)
    o[0] == "port" ? [o[4][0], o[4][1]] :
    o[0] == "usb" ? [c - usb_plug_width / 2, c + usb_plug_width / 2] :
    o[0] == "wires" ? [lo + 0.5, hi - 0.5] : [lo - 0.75, hi + 0.75];

// The upper end of a side opening
function usb_centre(o) = ((o[1] == "J2" ? 1.89 : o[3][2]) + o[3][5]) / 2;     // J2: without its solder tails
function opening_top(o) = o[0] == "port" ? o[4][3] : o[0] == "usb" ? usb_centre(o) + usb_plug_height / 2 :
    o[0] == "wires" ? (terminal_openings == "none" ? 0 : seam + 6.5) : o[3][5] + 1;

// Three slots per su in both long sides of every board, but not beside another row, behind a rib that
// holds the board. Above another opening they are shorter
module vents(i, bs, ps, rs, top) {
    b = bs[i];
    size = b_size(b);
    z1 = top - 1.2;
    for (s = [1, -1]) for (x = [su / 6 : su / 3 : size[0]]) {
        a = x - vent / 2;
        c = x + vent / 2;
        y = s > 0 ? size[1] : 0;
        beside = len([for (q = [a, c]) if (is_taken(i, bs, ps, rs, [q, y + s])) q]) > 0;
        on_rib = len([for (h = b_holds(b)) if (h[0] == s) for (r = ribs(h, rib)) if (r[1] < c && r[2] > a) r]) > 0;
        z0 = max(concat([seam + lip + 2.2], [for (o = b_openings(b))
            if (o[2] == (s > 0 ? "+y" : "-y") && span(o)[0] - 1 < c && span(o)[1] + 1 > a) opening_top(o) + 1.5]));
        if (!beside && !on_rib && z1 - z0 >= 2.5)
            translate([a, s > 0 ? y + 0.1 : -outer - 1, z0]) cube([vent, outer + 0.9, z1 - z0]);
    }
}

module side_openings(i, bs, ps, rs) {
    b = bs[i];
    size = b_size(b);
    for (o = b_openings(b)) if (o[2] != "+z" && !opening_enclosed(i, bs, ps, rs, o)) {
        q = o[3];
        lo = span(o)[0];
        hi = span(o)[1];
        if (o[0] == "usb") {
            wall_opening(size, o[2], lo, hi, opening_top(o) - usb_plug_height, opening_top(o), 0.1);
        }
        if (o[0] == "wires" && terminal_openings != "none") wall_opening(size, o[2], lo, hi, seam - e, opening_top(o));
        if (o[0] == "qwiic") wall_opening(size, o[2], lo, hi, seam - e, opening_top(o));
        if (o[0] == "port") wall_opening(size, o[2], lo, hi, o[4][2], opening_top(o), o[4][2] < bottom ? -1 : 0, setback(b, ps[i], rs, o[2]));
    }
    // The chain's own connectors, at its two ends
    if (i == 0 && !is_undef(b_in(b))) port_opening(size, b_in(b));
    if (i == chain_length(bs) - 1 && open_end && !is_undef(b_out(b))) port_opening(size, b_out(b));
}

module port_opening(size, p) {
    half = p[0] * pitch / 2 + 1;
    wall_opening(size, p[4] == 0 ? "+x" : "-x", p[3] - half, p[3] + half, seam - e, 5.7);
}

module roof_openings(i, bs, ps, rs, top) {
    b = bs[i];
    size = b_size(b);
    z0 = top - e;
    z1 = top + roof_thickness + 1;
    for (o = b_openings(b)) {
        q = o[3];
        if (o[0] == "header" && header_openings && !cable_inside(b)) box([q[0] - 1.2, q[1] - 1.2, z0], [q[3] + 1.2, q[4] + 1.2, z1]);
        if (o[0] == "sensor") box([q[0] - 0.6, q[1] - 0.6, z0], [q[3] + 0.6, q[4] + 0.6, z1]);
        if (o[0] == "led" && led == "hole") translate([led_at(o)[0], led_at(o)[1], z0]) cylinder(d = 5.6, h = z1 - z0);
        if (o[0] == "led" && led == "pipe") led_bore(o, top);
        // The screws are 3.6 mm from the edge that the wires enter
        if (o[0] == "wires" && terminal_openings == "both") {
            y = o[2] == "+y" ? size[1] - 5.6 : 1.6;
            box([q[0] + 0.3, y, z0], [q[3] - 0.3, y + 4, z1]);
        }
        if (o[2] != "+z" && opening_taken(i, bs, ps, rs, o) && !(o[0] == "wires" && terminal_openings == "none")) {
            if (o[0] == "port") {
                if (part != "collision-lid") echo(str("NOTE: the ", o[1], " of the Raspberry Pi is inside the squared-off case, because the chain reaches further than the Pi. Take the Pi out to reach it"));
            } else if (o[0] == "usb") {
                if (part != "collision-lid") echo(str("NOTE: the USB port of ", b_name(b), " faces another board. Take the lid off to use it"));
            } else {
                // The wires can't leave sideways, so they go up through the lid, over the next row's edge
                echo(str("NOTE: ", o[1], " of ", b_name(b), " (board ", i + 1, ") faces the other row of the chain. Its opening is in the lid; connecting it there is awkward"));
                if (o[2] == "-y") box([q[0], -5, seam - e], [q[3], 0, z1]);
                else box([q[0], size[1], seam - e], [q[3], size[1] + 5, z1]);
            }
        }
    }
}

// ---------------------------------------------------------------- the boards, for the preview and the collision test

module board_model(b) {
    if (is_pi(b)) color([0.1, 0.4, 0.2], board_opacity) linear_extrude(pcb) difference() {
        square(b_size(b));
        for (h = b_holes(b)) translate(h) circle(d = pi_hole);
    }
    else
    color([0.1, 0.45, 0.2], board_opacity) import(str("models/", b_name(b), "-pcb.stl"), convexity = 10);
    if (b_modelled(b)) color([0.25, 0.25, 0.28], board_opacity) import(str("models/", b_name(b), "-parts.stl"), convexity = 10);
    color([0.9, 0.9, 0.9], board_opacity) for (q = b_parts(b)) if (q[1] == "box") box([for (k = [0:2]) q[3][k]], [for (k = [3:5]) q[3][k]]);
    for (p = [b_in(b), b_out(b)]) if (!is_undef(p)) connector(p);
}

// Stand-ins for the Samtec connectors, whose models can't be shared. Sizes from their KiCad export
module connector(p) {
    translate([p[2], p[3], 0]) rotate(p[4] == 0 ? 180 : 0) {
        w = p[0] * pitch;
        color([0.08, 0.08, 0.08], board_opacity)
            if (p[1] == "male") translate([0, -w / 2, 1.64]) cube([2.54, w, 3.03]);
            else translate([0.12, -w / 2, 1.79]) cube([8.51, w, 2.41]);
        color([0.85, 0.7, 0.3], board_opacity) for (k = [0:p[0] - 1]) translate([0, (k - (p[0] - 1) / 2) * pitch - 0.32, 0])
            if (p[1] == "male") { translate([-8.13, 0, 2.8]) cube([12.5, 0.64, 0.64]); translate([3.72, 0, -3.44]) cube([0.64, 0.64, 6.2]); }
            else translate([8.63, 0, -0.74]) cube([1.6, 0.64, 3.5]);
    }
}

// Every part as a box, and under the board every solder pad with its lead, trimmed to 1 mm above the floor.
// In pins are left out: they are in the next board, or in the opening for them.
module board_boxes(b) {
    size = b_size(b);
    box([0, 0, 0.02], [size[0], size[1], pcb]);
    for (q = b_parts(b)) {
        sam = q[1] == "samtec";
        if (len([for (o = b_openings(b)) if (o[0] == "led" && o[1] == q[0]) o]) > 0)      // round
            translate([(q[3][0] + q[3][3]) / 2, (q[3][1] + q[3][4]) / 2, pcb]) cylinder(d = q[3][4] - q[3][1], h = q[3][5] - pcb);
        else box([sam ? max(q[3][0], 0) : q[3][0], q[3][1], pcb],
            [sam ? min(q[3][3], size[0]) : q[3][3], q[3][4], q[3][5]]);
    }
    translate([0, 0, floor_top + 1]) linear_extrude(standoff - 0.9, convexity = 10)
        for (q = b_pads(b)) translate([q[0], q[1]]) square([q[2] - q[0], q[3] - q[1]]);
}

// What has to pass through the openings: USB plug, wires, header sockets, neighbouring boards' pins
module plugs(i, bs, ps, rs, top) {
    b = bs[i];
    size = b_size(b);
    for (o = b_openings(b)) {
        q = o[3];
        if (o[0] == "wires" && terminal_openings == "both") {        // a screwdriver on every screw
            y = o[2] == "+y" ? size[1] - 4.9 : 2.3;
            box([q[0] + 0.8, y, q[5]], [q[3] - 0.8, y + 2.6, top + 10]);
        }
        if (o[0] == "led" && led == "pipe") translate([led_at(o)[0], led_at(o)[1], top + roof_thickness]) mirror([0, 0, 1]) light_pipe(pipe_length(q[5], top));
        if (o[2] == "+z") {
            if (o[0] == "sensor" || (o[0] == "header" && header_openings && !cable_inside(b)))
                box([q[0] - 0.4, q[1] - 0.4, pcb + 3], [q[3] + 0.4, q[4] + 0.4, top + 10]);
        } else if (o[0] == "port") {                                 // the whole opening, less some air
            if (!opening_taken(i, bs, ps, rs, o))
                wall_opening(size, o[2], o[4][0] + 0.2, o[4][1] - 0.2, max(o[4][2], floor_top) + 0.2, o[4][3] - 0.2, 0.1, setback(b, ps[i], rs, o[2]));
        } else if (!opening_taken(i, bs, ps, rs, o) && !(o[0] == "wires" && terminal_openings == "none")) {
            x_side = o[2] == "-x" || o[2] == "+x";
            c = x_side ? (q[1] + q[4]) / 2 : (q[0] + q[3]) / 2;
            w = o[0] == "usb" ? 12 : (x_side ? q[4] - q[1] : q[3] - q[0]) - (o[0] == "wires" ? 2 : 0);
            // The plug body starts at the face of the port, 0.2 mm out for a USB plug
            face = o[2] == "-x" ? -q[0] : o[2] == "+x" ? q[3] - size[0] : o[2] == "-y" ? -q[1] : q[4] - size[1];
            z = o[0] == "usb" ? [q[5] - 1.5 - 3.75, q[5] - 1.5 + 3.75] : o[0] == "wires" ? [pcb + 0.1, pcb + 6] : [pcb + 0.1, q[5] + 0.5];
            a = face + 0.2;
            f = face + 25;
            if (o[2] == "-x") box([-f, c - w / 2, z[0]], [-a, c + w / 2, z[1]]);
            if (o[2] == "+x") box([size[0] + a, c - w / 2, z[0]], [size[0] + f, c + w / 2, z[1]]);
            if (o[2] == "-y") box([c - w / 2, -f, z[0]], [c + w / 2, -a, z[1]]);
            if (o[2] == "+y") box([c - w / 2, size[1] + a, z[0]], [c + w / 2, size[1] + f, z[1]]);
        } else if (o[0] == "qwiic" || (o[0] == "wires" && terminal_openings != "none")) {      // up through the lid
            y = o[2] == "+y" ? size[1] : -4.5;
            box([q[0] + 1, y + 0.1, pcb + 0.1], [q[3] - 1, y + 4.4, top + 10]);
        }
    }
    // The ribbon cable, from its plug over the gap to the adapter
    if (is_pi(b) && turned && ps[i][1] + size[1] / 2 == rs[0][3])
        box([size[0] - 0.3, size[1] - 20.7, 12], [size[0] + pi_gap + 8, size[1] - 3.7, 1.6 + cable_height]);
    if (is_pi(b) && !turned && ps[i][0] == ps[0][0]) box([3.7, size[1] - 0.3, 12], [23.5, size[1] + pi_gap + 8, 1.6 + cable_height]);
    for (p = concat(i == 0 ? [b_in(b)] : [], i == chain_length(bs) - 1 && open_end ? [b_out(b)] : [])) if (!is_undef(p)) {
        half = p[0] * pitch / 2;
        if (p[4] == 0) box([p[2], p[3] - half, 1.7], [p[2] + 20, p[3] + half, 4.6]);
        else box([-20, p[3] - half, 1.7], [0, p[3] + half, 4.6]);
    }
}
