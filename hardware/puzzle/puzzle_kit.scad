// Lay out all puzzle pieces for inspection / print plate (educational kit).
// Open in OpenSCAD → F6 → Export STL of the kit tray.

include <connectors.scad>
use <parts/puzzle_parts.scad>

module labeled(name, x, y) {
    translate([x, y, 0]) {
        children();
        translate([0, -18, 0])
            linear_extrude(0.6)
                text(name, size = 6, halign = "center", font = "Consolas:style=Bold");
    }
}

// Override PART-less: call modules directly
module kit_tray() {
    // tray base
    color([0.85, 0.82, 0.75])
        translate([-40, -40, -3]) cube([520, 380, 3]);

    labeled("1 BOARD", 0, 0) scale(0.15) part_board();
    labeled("2 SIM S1", 120, 0) scale(0.35) part_simulator();
    labeled("3 ND S2", 200, 0) scale(0.4) part_shutter_nd();
    labeled("4 FRES S3", 280, 0) scale(0.45) part_fresnel();
    labeled("5 OBJ S4", 360, 0) scale(0.5) part_objective();
    labeled("6 STAGE S5", 440, 0) scale(0.45) part_stage();

    labeled("7 DISH", 40, 120) scale(0.8) part_dish();
    labeled("8 HEAT S5a", 120, 120) scale(0.35) part_heat_panel();
    labeled("9 PLATE L", 220, 120) scale(0.4) part_plate_L();
    labeled("9 PLATE R", 320, 120) scale(0.4) part_plate_R();
    labeled("10 FAN S5c", 400, 120) scale(0.7) part_fan();
    labeled("11 DUMP S6", 40, 240) scale(0.4) part_dump();
    labeled("12 METER M1", 140, 240) scale(0.45) part_meter();
    labeled("13 RAIL", 260, 240) scale(0.35) part_rail_set();
}

kit_tray();
