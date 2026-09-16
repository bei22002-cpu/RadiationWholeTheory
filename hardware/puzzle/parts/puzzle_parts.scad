// Individual puzzle parts — each mates only at its blueprint station via keyed connectors.
// Open with OpenSCAD. Set PART to export one piece, or use puzzle_kit.scad for the full set.
//
//   PART = "board" | "sim" | "shutter" | "fresnel" | "objective" | "stage" | "dish"
//        | "heat_panel" | "plate_L" | "plate_R" | "fan" | "dump" | "meter" | "rail"

include <../connectors.scad>

// Set PART and open this file alone to export one STL; or use puzzle_kit.scad for the tray.
PART = "fresnel";

module part_board() {
    // Balloon 1 — sockets at each station (puzzle base)
    difference() {
        cube([600, 300, 20]);
        // decorative M6 wells
        for (x = [25 : 25 : 575])
            for (y = [25 : 25 : 275])
                translate([x, y, 14]) cylinder(h = 8, d = 6);
    }
    // station sockets (Y = 150 centerline)
    stations = [
        ["S1", 60], ["S2", 130], ["S3", 220], ["S4", 340],
        ["S5", 410], ["S6", 500], ["M1", 410]
    ];
    for (s = stations) {
        id = s[0];
        x = s[1];
        y = id == "M1" ? 40 : 150;
        translate([x, y, 20])
            key_socket(id);
    }
    // heat-panel post socket off CL
    translate([410, 205, 20]) key_socket("S5a");
    // plate foot sockets
    translate([370, 150 - 46, 20]) key_socket("S5bL");
    translate([450, 150 - 46, 20]) key_socket("S5bL");
    translate([370, 150 + 46, 20]) key_socket("S5bR");
    translate([450, 150 + 46, 20]) key_socket("S5bR");
}

module part_rail_set() {
    // Balloon 13 — corner posts + rails with board clips (KEY-RAIL)
    for (i = [0:3]) {
        translate([i * 40, 0, 0]) {
            cube([12, 12, 160]);
            translate([2, 2, -6]) cube([8, 8, 6]); // clip into board corner wells
        }
    }
    translate([0, 30, 0]) cube([560, 6, 6]);
    translate([0, 45, 0]) cube([560, 6, 6]);
}

module part_simulator() {
    // Balloon 2 — peg S1
    translate([-40, -60, 0]) cube([80, 120, 100]);
    translate([40, 0, 50]) rotate([0, 90, 0]) cylinder(h = 15, d = 40);
    translate([0, 0, -KEY_H]) key_peg("S1");
}

module part_shutter_nd() {
    // Balloon 3 — peg S2
    translate([-8, -40, 0]) cube([16, 80, 80]);
    translate([0, 0, 40]) rotate([0, 90, 0]) cylinder(h = 6, d = 70, center = true);
    translate([0, 0, -KEY_H]) key_peg("S2");
}

module part_fresnel() {
    // Balloon 4 — peg S3 + lens ring
    difference() {
        cylinder(h = 12, d = 90);
        translate([0, 0, -0.1]) cylinder(h = 13, d = 70);
    }
    translate([0, 0, 4]) cylinder(h = 3, d = 68);
    cylinder(h = 80, d = 12); // post
    translate([0, 0, -KEY_H]) key_peg("S3");
}

module part_objective() {
    // Balloon 5 — peg S4
    rotate([0, 90, 0]) cylinder(h = 45, d = 28, center = true);
    translate([22, 0, 0]) rotate([0, 90, 0]) cylinder(h = 8, d = 16);
    translate([28, 0, 0]) rotate([0, 90, 0]) cylinder(h = 6, d = 20);
    translate([0, 0, -40]) cylinder(h = 40, d = 12);
    translate([0, 0, -40 - KEY_H]) key_peg("S4");
}

module part_stage() {
    // Balloon 6 — peg S5 + dish bayonet female + plate dovetail females
    translate([-35, -35, 0]) cube([70, 70, 12]);
    translate([0, 0, -60]) cylinder(h = 60, d = 16);
    translate([0, 0, -60 - KEY_H]) key_peg("S5");
    translate([0, 0, 12]) dish_bayonet_female();
    // dovetails for light plates (front/back edges)
    translate([-30, -35, 4]) rotate([90, 0, 0]) dovetail_female(18);
    translate([-30, 35, 4]) rotate([-90, 0, 0]) dovetail_female(18);
}

module part_dish() {
    // Balloon 7 — bayonet male only fits stage
    difference() {
        cylinder(h = 8, d = 35);
        translate([0, 0, 1]) cylinder(h = 8, d = 31);
    }
    translate([0, 0, -2]) dish_bayonet_male();
}

module part_heat_panel() {
    // Balloon 8 — peg S5a on support post + boom
    translate([-40, -40, 0]) cube([80, 80, 10]);
    // emitter cell grooves (puzzle visual / equal grid)
    for (ix = [0:3])
        for (iy = [0:3])
            translate([-36 + ix * 18, -36 + iy * 18, -1.5])
                cube([16, 16, 2]);
    translate([0, 55, -8]) cube([12, 8, 8]); // boom stub
    translate([0, 55, -70]) cylinder(h = 70, d = 14);
    translate([0, 55, -70 - KEY_H]) key_peg("S5a");
}

module part_plate_L() {
    // Balloon 9 −Y — pegs S5bL + dovetail male + fan female opening
    cube([88, 4, 94]);
    translate([10, 2, -KEY_H]) key_peg("S5bL");
    translate([70, 2, -KEY_H]) key_peg("S5bL");
    translate([34, 4, 40]) rotate([-90, 0, 0]) dovetail_male(18);
    // fan opening
    translate([44, -0.1, 47])
        rotate([90, 0, 0])
            fan_flange_female();
}

module part_plate_R() {
    // Balloon 9 +Y — pegs S5bR + dovetail (mirrored key)
    cube([88, 4, 94]);
    translate([10, 2, -KEY_H]) key_peg("S5bR");
    translate([70, 2, -KEY_H]) key_peg("S5bR");
    translate([34, 0, 40]) rotate([90, 0, 0]) dovetail_male(18);
}

module part_fan() {
    // Balloon 10 — flange male KEY S5c only fits plate_L opening
    fan_flange_male();
    translate([0, 0, 3]) {
        cylinder(h = 6, d = 8);
        for (a = [0:60:300])
            rotate([0, 0, a])
                translate([5, -1, 2]) cube([12, 2, 1.5]);
    }
}

module part_dump() {
    // Balloon 11 — peg S6
    hull() {
        translate([-5, -25, -25]) cube([5, 50, 50]);
        translate([20, -10, -10]) cube([5, 20, 20]);
    }
    translate([0, 0, -50]) cylinder(h = 50, d = 12);
    translate([0, 0, -50 - KEY_H]) key_peg("S6");
}

module part_meter() {
    // Balloon 12 — peg M1
    cube([50, 70, 25]);
    translate([25, 35, -KEY_H]) key_peg("M1");
}

module export_part() {
    if (PART == "board") part_board();
    else if (PART == "rail") part_rail_set();
    else if (PART == "sim") part_simulator();
    else if (PART == "shutter") part_shutter_nd();
    else if (PART == "fresnel") part_fresnel();
    else if (PART == "objective") part_objective();
    else if (PART == "stage") part_stage();
    else if (PART == "dish") part_dish();
    else if (PART == "heat_panel") part_heat_panel();
    else if (PART == "plate_L") part_plate_L();
    else if (PART == "plate_R") part_plate_R();
    else if (PART == "fan") part_fan();
    else if (PART == "dump") part_dump();
    else if (PART == "meter") part_meter();
}

export_part();
