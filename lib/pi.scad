// Raspberry Pi models for ../raspberry_pi_case.scad.
//
// Sizes come from Raspberry Pi's mechanical drawings (datasheets.raspberrypi.com, rpi5, rpi4, rpi3, rpizero, rpizero2).
// Edges of parts without a dimension are measured in those drawings. INFERRED, because the drawings don't show it:
// the 1.6 mm board, the height of micro USB, mini HDMI and the SD card, where the SD slot of the Pi 3 and 4 is
// (as on the Pi 5), and the sizes of plugs.
//
// Pi frame, as in the drawings: x along the GPIO header from the SD card end, y from the power and HDMI edge
// towards the GPIO header, z = 0 at the bottom of the board.
//
// [model, name, [length, width], ports, snap ridges]
//   ports: [name, edge, middle along the edge, half width of the part, how far it is on the board, how far it sticks
//           out, its bottom, its top, half width of the opening, bottom and top of the opening]
//   edge: "power" (y = 0), "usb" (x = length), "sd" (x = 0)
//   snap ridges: [edge, middle], where no opening is

function usb_a(at, name) = [name, "usb", at, 6.6, 15.5, 3, 1.6, 17.6, 7.8, 1.4, 18.6];
function lan(at) = ["Ethernet", "usb", at, 7.8, 19, 3, 1.6, 15.1, 8.5, 1.4, 16.1];
function usb_c(at) = ["USB-C power", "power", at, 4.5, 6, 1.3, 1.6, 4.8, 6.25, -0.6, 7];
// Openings of the two micro ports beside each other run into one: a bar between them would be too thin to print
function micro_usb(at, name) = [name, "power", at, 4, 5, 1.2, 1.6, 4.6, 6.5, -1.1, 7.3];
function micro_hdmi(at) = ["micro HDMI", "power", at, 3.6, 6.5, 1.5, 1.6, 4.6, 6.8, -1.1, 7.3];
function hdmi(at) = ["HDMI", "power", at, 7.3, 10.5, 1.7, 1.6, 8.1, 11, -1.2, 10.9];
function audio(at) = ["audio", "power", at, 3.5, 12.5, 2.5, 1.6, 7.6, 5.5, -0.9, 10.1];
sd_below = ["SD card", "sd", 28.2, 5.6, 14, 1.9, -1.6, -0.1, 8, -100, 5.45];     // goes on through the edge of the floor
sd_zero = ["SD card", "sd", 16.9, 5.6, 13, 2.5, 1.6, 3.2, 8, 0.1, 8];

PIS = [
    ["5", "Raspberry Pi 5", [85, 56],
        [usb_c(11.2), micro_hdmi(25.8), micro_hdmi(39.2), usb_a(47, "USB"), usb_a(29.1, "USB"), lan(10.2), sd_below,
         ["power button", "sd", 18.4, 2.2, 2.5, 0.45, 1.6, 4.1, 4, 1.4, 5.6]],
        [["sd", 8], ["sd", 48], ["power", 72]]],
    ["4B", "Raspberry Pi 4 B", [85, 56],
        [usb_c(11.2), micro_hdmi(26), micro_hdmi(39.5), audio(54), usb_a(27, "USB"), usb_a(9, "USB"), lan(45.75), sd_below],
        [["sd", 8], ["sd", 48], ["power", 72]]],
    ["3B", "Raspberry Pi 3 B or B+", [85, 56],
        [micro_usb(10.6, "micro USB power"), hdmi(32), audio(53.5), usb_a(47, "USB"), usb_a(29, "USB"), lan(10.25), sd_below],
        [["sd", 8], ["sd", 48], ["power", 72]]],
    ["3A+", "Raspberry Pi 3 A+", [65, 56],
        [micro_usb(10.6, "micro USB power"), hdmi(32), audio(53.5),
         ["USB", "usb", 31.5, 6.6, 11.7, 2.6, 1.6, 8.6, 7.8, 1.4, 9.6], sd_below],
        [["sd", 8], ["sd", 48], ["usb", 10], ["usb", 48]]],
    ["Zero", "Raspberry Pi Zero, Zero W or Zero 2 W", [65, 30],
        [["mini HDMI", "power", 12.4, 5.6, 7, 0.6, 1.6, 5, 7.5, -1.7, 8.3],
         micro_usb(41.4, "micro USB data"), micro_usb(54, "micro USB power"), sd_zero],
        [["usb", 15], ["power", 28]]],
];

pi_hole = 2.7;
pi_post = 6;                  // the drawings keep this circle around each hole free
pi_gap = 3;                   // between the Pi and the chain: keeps the wall of a longer chain clear of plugs in the USB edge

function find_pi(model) = let (i = [for (i = [0:len(PIS) - 1]) if (PIS[i][0] == model) i])
    assert(len(i) == 1, str("Unknown Pi \"", model, "\". Known models: ", [for (p = PIS) p[0]]))
    PIS[i[0]];

// ---------------------------------------------------------------- as a board record (see boards.scad)
// The chain starts beside pin 1 and runs along the GPIO header, or straight away from it. For the second the Pi is
// turned by -90 degrees: x of the record is y of the Pi, y of the record is length - x of the Pi.
// Either way the header faces the first board, and every other edge is an outside wall.
// Openings have a fifth field: [from, to] along the edge, bottom, top.

turned = chain_direction == "perpendicular";
assert(turned || chain_direction == "parallel", "chain_direction must be \"parallel\" or \"perpendicular\"");

function pi_side(edge) = edge == "power" ? (turned ? "-x" : "-y") : edge == "usb" ? (turned ? "-y" : "+x") : turned ? "+y" : "-x";
function pi_along(l, edge, at) = turned && edge == "power" ? l - at : at;
function pi_box(l, q) = turned ? [q[1], l - q[3], q[2], q[4], l - q[0], q[5]] : q;
function has_usb_edge(model) = len([for (q = find_pi(model)[3]) if (q[1] == "usb") q]) > 0;
function port_box(l, q) = let (a = q[2] - q[3], b = q[2] + q[3]) pi_box(l,
    q[1] == "power" ? [a, -q[5], q[6], b, q[4], q[7]] :
    q[1] == "usb" ? [l - q[4], a, q[6], l + q[5], b, q[7]] : [-q[5], a, q[6], q[4], b, q[7]]);
function port_opening_of(l, q) = let (c = pi_along(l, q[1], q[2])) [c - q[8], c + q[8], q[9], q[10]];

function pi_record(model) = let (p = find_pi(model), l = p[2][0], w = p[2][1])
    [str("PI-", model), turned ? [w, l] : [l, w], undef, undef,
     [for (x = [3.5, 61.5]) for (y = [3.5, w - 3.5]) turned ? [y, l - x] : [x, y]],
     concat([for (q = p[3]) [q[0], "box", false, port_box(l, q)]],
        [["GPIO", "box", false, pi_box(l, [7.1, w - 6.1, 1.6, 57.9, w - 0.9, 10.1])],
         // The plug of the ribbon cable on pins 1 to 8, with the cable bent over it
         ["cable", "box", false, pi_box(l, [3.7, w - 6.7, 4.1, 20.7, w - 0.3, 1.6 + cable_height])]]),
     [for (q = p[3]) ["port", q[0], pi_side(q[1]), port_box(l, q), port_opening_of(l, q)]],
     [], [], false, []];
function pi_snaps(model) = let (p = find_pi(model)) [for (s = p[4]) [pi_side(s[0]), pi_along(p[2][0], s[0], s[1])]];
// Is this the mounting hole beside pin 1?
function at_pin_1(size, h) = h[1] > size[1] / 2 && (turned ? h[0] > size[0] / 2 : h[0] < size[0] / 2);
