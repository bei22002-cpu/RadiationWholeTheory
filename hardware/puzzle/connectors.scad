// Radiation Whole Theory — Puzzle connector kit
// Units: mm. Each station has a UNIQUE key so parts only seat at their blueprint location.
// Socket = female on breadboard / receiving part. Peg = male on the mating piece.
//
// Key rule: station index N → N radial notches on a 16 mm register + unique flat.

$fn = 48;

KEY_D = 16;          // register diameter
KEY_H = 8;           // engagement height
KEY_CLEAR = 0.25;    // assembly clearance (each side)
NOTCH_W = 2.2;
NOTCH_D = 2.8;

// Blueprint station → notch count (unique fit)
function station_notches(id) =
    id == "S1" ? 1 :
    id == "S2" ? 2 :
    id == "S3" ? 3 :
    id == "S4" ? 4 :
    id == "S5" ? 5 :
    id == "S5a" ? 6 :
    id == "S6" ? 7 :
    id == "M1" ? 8 :
    id == "S5bL" ? 2 :   // light plate −Y uses flat-A
    id == "S5bR" ? 2 :   // light plate +Y uses flat-B (rotated)
    id == "S5c" ? 3 :    // fan opening key
    0;

function station_flat_angle(id) =
    id == "S5bL" ? 0 :
    id == "S5bR" ? 180 :
    id == "S5c" ? 90 :
    id == "S5a" ? 45 :
    0;

module key_peg(station_id, h = KEY_H) {
    n = station_notches(station_id);
    flat = station_flat_angle(station_id);
    difference() {
        union() {
            cylinder(h = h, d = KEY_D - 2 * KEY_CLEAR);
            // anti-rotate flat
            rotate([0, 0, flat])
                translate([(KEY_D - 2 * KEY_CLEAR) / 2 - 0.8, -4, 0])
                    cube([2.5, 8, h]);
        }
        for (i = [0 : max(0, n - 1)]) {
            a = i * (360 / max(n, 1));
            rotate([0, 0, a + 15])
                translate([KEY_D / 2 - NOTCH_D, -NOTCH_W / 2, -0.1])
                    cube([NOTCH_D + 2, NOTCH_W, h + 0.2]);
        }
        // engraving well for station label (visual)
        translate([0, 0, h - 0.6])
            cylinder(h = 1, d = 8);
    }
}

module key_socket(station_id, h = KEY_H + 1) {
    n = station_notches(station_id);
    flat = station_flat_angle(station_id);
    difference() {
        cylinder(h = h, d = KEY_D + 6);
        translate([0, 0, -0.1])
            cylinder(h = h + 0.2, d = KEY_D);
        // notch pockets (receive peg ribs as voids — inverse of peg notches:
        // actually peg has notches removed; socket needs matching ribs inside)
    }
    // Better puzzle: socket has internal ribs that fill peg notches
    difference() {
        cylinder(h = h, d = KEY_D + 6);
        translate([0, 0, 1])
        difference() {
            cylinder(h = h, d = KEY_D + KEY_CLEAR);
            for (i = [0 : max(0, n - 1)]) {
                a = i * (360 / max(n, 1));
                rotate([0, 0, a + 15])
                    translate([KEY_D / 2 - NOTCH_D - 0.2, -NOTCH_W / 2 - 0.15, 0])
                        cube([NOTCH_D + 2, NOTCH_W + 0.3, h]);
            }
            rotate([0, 0, flat])
                translate([(KEY_D) / 2 - 1.2, -4.2, 0])
                    cube([3, 8.4, h]);
        }
        // lead-in chamfer
        translate([0, 0, h - 1.2])
            cylinder(h = 1.5, d1 = KEY_D + KEY_CLEAR, d2 = KEY_D + 3);
    }
}

// Edge dovetail for light plates ↔ stage frame
module dovetail_male(len = 20, w = 8, h = 4) {
    hull() {
        translate([-w / 2, 0, 0]) cube([w, 0.1, h]);
        translate([-w / 2 - 1.5, len, 0]) cube([w + 3, 0.1, h]);
    }
}

module dovetail_female(len = 20, w = 8, h = 4, clearance = 0.3) {
    translate([0, 0, -0.1])
    hull() {
        translate([-(w + clearance) / 2, -0.1, 0]) cube([w + clearance, 0.1, h + 0.2]);
        translate([-(w + clearance) / 2 - 1.5, len, 0]) cube([w + clearance + 3, 0.1, h + 0.2]);
    }
}

// Snap flange for fan ↔ plate opening (keyed clocking)
module fan_flange_male() {
    difference() {
        union() {
            cylinder(h = 3, d = 42);
            key_peg("S5c", h = 5);
        }
        translate([0, 0, -0.1]) cylinder(h = 10, d = 30);
    }
}

module fan_flange_female() {
    difference() {
        cylinder(h = 4, d = 48);
        translate([0, 0, -0.1]) cylinder(h = 5, d = 36);
        translate([0, 0, 0.5]) key_socket("S5c", h = 5);
    }
}

// Dish bayonet ring (3 lugs) → stage
module dish_bayonet_male() {
    cylinder(h = 2, d = 28);
    for (a = [0, 120, 240])
        rotate([0, 0, a])
            translate([12, -2, 0]) cube([4, 4, 2.5]);
}

module dish_bayonet_female() {
    difference() {
        cylinder(h = 3, d = 34);
        translate([0, 0, -0.1]) cylinder(h = 4, d = 28.4);
        for (a = [0, 120, 240])
            rotate([0, 0, a])
                translate([11.5, -2.3, 0.8]) cube([5, 4.6, 3]);
    }
}
