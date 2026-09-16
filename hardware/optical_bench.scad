// Radiation Whole Theory — Stage 2 optical bench (parametric)
// Units: millimeters
// Open in OpenSCAD (https://openscad.org) → Render (F6) → Export STL/OBJ
//
// Optical path ( +X ): simulator → shutter/ND → primary Fresnel → secondary objective → sample stage → beam dump

$fn = 48;

bench_len = 600;
bench_w = 300;
bench_t = 20;
beam_h = 100; // beam height above breadboard

module breadboard() {
    color([0.15, 0.15, 0.18])
    difference() {
        cube([bench_len, bench_w, bench_t], center = false);
        // M6 hole grid (simplified visual)
        for (x = [25 : 25 : bench_len - 25])
            for (y = [25 : 25 : bench_w - 25])
                translate([x, y, bench_t - 8])
                    cylinder(h = 10, d = 6);
    }
}

module solar_simulator() {
    translate([20, bench_w/2, beam_h]) {
        // lamp housing
        color([0.75, 0.72, 0.68])
        translate([0, -60, -50]) cube([80, 120, 100]);
        // output port
        color([1.0, 0.85, 0.35, 0.85])
        rotate([0, 90, 0])
            translate([0, 0, 80])
                cylinder(h = 15, d = 40);
        // cooling fins hint
        color([0.45, 0.45, 0.48])
        for (i = [0 : 4])
            translate([-8, -50 + i * 22, -40])
                cube([8, 4, 80]);
    }
}

module shutter_nd() {
    translate([130, bench_w/2, beam_h]) {
        color([0.25, 0.25, 0.28])
        translate([-8, -40, -40]) cube([16, 80, 80]);
        // ND wheel
        color([0.1, 0.1, 0.12])
        rotate([0, 90, 0])
            cylinder(h = 6, d = 70, center = true);
        color([0.35, 0.35, 0.4])
        for (a = [0 : 60 : 300])
            rotate([a, 0, 0])
                translate([0, 22, 0])
                    rotate([0, 90, 0])
                        cylinder(h = 4, d = 12, center = true);
    }
}

module primary_fresnel() {
    translate([220, bench_w/2, beam_h]) {
        // mount ring
        color([0.55, 0.55, 0.58])
        difference() {
            cylinder(h = 12, d = 90, center = true);
            cylinder(h = 14, d = 70, center = true);
        }
        // Fresnel disk (amber tint)
        color([0.95, 0.78, 0.35, 0.45])
        cylinder(h = 3, d = 68, center = true);
        // post
        color([0.4, 0.4, 0.42])
        translate([0, 0, -beam_h + bench_t])
            cylinder(h = beam_h - 6, d = 12);
        color([0.3, 0.3, 0.32])
        translate([0, 0, -beam_h + bench_t])
            cylinder(h = 8, d = 40);
    }
}

module secondary_objective() {
    translate([340, bench_w/2, beam_h]) {
        color([0.2, 0.22, 0.25])
        rotate([0, 90, 0])
            cylinder(h = 45, d = 28, center = true);
        color([0.15, 0.55, 0.75, 0.5])
        rotate([0, 90, 0])
            translate([0, 0, 18])
                cylinder(h = 8, d = 16, center = true);
        // RMS thread nose toward sample
        color([0.85, 0.75, 0.2])
        rotate([0, 90, 0])
            translate([0, 0, 26])
                cylinder(h = 6, d = 20, center = true);
        // post
        color([0.4, 0.4, 0.42])
        translate([0, 0, -beam_h + bench_t])
            cylinder(h = beam_h - 14, d = 12);
    }
}

module xy_stage_and_dish() {
    translate([410, bench_w/2, beam_h - 15]) {
        // stage base
        color([0.35, 0.38, 0.42])
        translate([-35, -35, -20]) cube([70, 70, 12]);
        // micrometers
        color([0.7, 0.7, 0.72])
        translate([40, 0, -14]) rotate([0, 90, 0]) cylinder(h = 30, d = 10);
        color([0.7, 0.7, 0.72])
        translate([0, 40, -14]) rotate([90, 0, 0]) cylinder(h = 30, d = 10);
        // dish
        color([0.85, 0.9, 0.95, 0.55])
        translate([0, 0, 0]) {
            difference() {
                cylinder(h = 8, d = 35);
                translate([0, 0, 1]) cylinder(h = 8, d = 31);
            }
        }
        // optical bottom hint
        color([0.6, 0.85, 1.0, 0.35])
        cylinder(h = 1, d = 30);
        // post
        color([0.4, 0.4, 0.42])
        translate([0, 0, -beam_h + bench_t + 15])
            cylinder(h = beam_h - 35, d = 16);
    }
}

module beam_dump() {
    translate([500, bench_w/2, beam_h]) {
        color([0.05, 0.05, 0.06])
        hull() {
            translate([-10, 0, 0]) cube([5, 50, 50], center = true);
            translate([25, 0, 0]) cube([5, 20, 20], center = true);
        }
        color([0.4, 0.4, 0.42])
        translate([0, 0, -beam_h + bench_t])
            cylinder(h = beam_h - 25, d = 12);
    }
}

module power_meter() {
    translate([410, 40, bench_t]) {
        color([0.2, 0.45, 0.35])
        cube([50, 70, 25]);
        color([0.1, 0.1, 0.12])
        translate([10, 70, 8]) cube([30, 40, 12]);
        // sensor head near beam (parked)
        color([0.25, 0.25, 0.28])
        translate([15, 55, 40])
            rotate([0, 90, 0])
                cylinder(h = 20, d = 25);
    }
}

// Uniform heat / IR panel: equal cell emitters bathe the sample plane evenly
// (dose-matched broad-field control vs focused whole).
panel_w = 80;
panel_d = 80;
panel_t = 10;
panel_cells = 4; // NxN equal radiation cells
panel_z = beam_h + 55; // above dish
panel_x = 410;
panel_y = bench_w / 2;

module heat_panel() {
    // support post (off beam axis toward +Y)
    color([0.4, 0.4, 0.42])
    translate([panel_x, panel_y + 55, bench_t])
        cylinder(h = panel_z - bench_t - 5, d = 14);
    color([0.3, 0.3, 0.32])
    translate([panel_x, panel_y + 55, bench_t])
        cylinder(h = 8, d = 36);

    // horizontal boom
    color([0.45, 0.45, 0.48])
    translate([panel_x - 6, panel_y, panel_z - 4])
        cube([12, 55, 8]);

    // panel chassis
    color([0.22, 0.24, 0.28])
    translate([panel_x - panel_w/2, panel_y - panel_d/2, panel_z])
        cube([panel_w, panel_d, panel_t]);

    // equal emitter cells (uniform irradiance grid)
    cell = (panel_w - 8) / panel_cells;
    gap = 1.5;
    for (ix = [0 : panel_cells - 1])
        for (iy = [0 : panel_cells - 1]) {
            color([0.95, 0.45, 0.18])
            translate([
                panel_x - panel_w/2 + 4 + ix * cell + gap/2,
                panel_y - panel_d/2 + 4 + iy * cell + gap/2,
                panel_z - 2
            ])
                cube([cell - gap, cell - gap, 2]);
        }

    // edge frame / heat shield
    color([0.55, 0.55, 0.58])
    difference() {
        translate([panel_x - panel_w/2 - 3, panel_y - panel_d/2 - 3, panel_z - 3])
            cube([panel_w + 6, panel_d + 6, 4]);
        translate([panel_x - panel_w/2 + 1, panel_y - panel_d/2 + 1, panel_z - 4])
            cube([panel_w - 2, panel_d - 2, 6]);
    }
}

module uniform_radiation_field() {
    // illustrative equal-distribution volume (not a focus cone)
    // encased between the two light plates
    color([1.0, 0.4, 0.15, 0.12])
    translate([panel_x - 36, panel_y - 36, beam_h - 10])
        cube([72, 72, panel_z - (beam_h - 10)]);
}

// Light plates on both sides of the target: reflective / luminous faces
// that encase heat from the radiation field in the sample volume.
plate_x0 = panel_x - panel_w / 2 - 4;
plate_x1 = panel_x + panel_w / 2 + 4;
plate_h0 = beam_h - 35;
plate_h1 = panel_z + 4;
plate_t = 4; // thin light plate thickness
plate_clear = panel_d / 2 + 6; // offset from centerline to inner face

module light_plate(y_inner_face, outward_sign) {
    // thin luminous plate
    color([0.95, 0.92, 0.82])
    translate([
        plate_x0,
        y_inner_face - (outward_sign > 0 ? 0 : plate_t),
        plate_h0
    ])
        cube([plate_x1 - plate_x0, plate_t, plate_h1 - plate_h0]);

    // emissive / reflective inner face strip
    color([1.0, 0.95, 0.7])
    translate([
        plate_x0 + 1,
        y_inner_face - (outward_sign > 0 ? 0.5 : plate_t - 0.5),
        plate_h0 + 2
    ])
        cube([plate_x1 - plate_x0 - 2, 1, plate_h1 - plate_h0 - 4]);

    // edge rails
    color([0.7, 0.72, 0.76])
    translate([plate_x0 - 2, y_inner_face - (outward_sign > 0 ? 1 : plate_t - 1), plate_h0])
        cube([2, plate_t + 2, plate_h1 - plate_h0]);
    color([0.7, 0.72, 0.76])
    translate([plate_x1, y_inner_face - (outward_sign > 0 ? 1 : plate_t - 1), plate_h0])
        cube([2, plate_t + 2, plate_h1 - plate_h0]);

    // post mounts to breadboard
    color([0.45, 0.47, 0.5])
    translate([plate_x0 + 8, y_inner_face + outward_sign * 8 - 4, bench_t])
        cylinder(h = plate_h0 - bench_t, d = 8);
    color([0.45, 0.47, 0.5])
    translate([plate_x1 - 8, y_inner_face + outward_sign * 8 - 4, bench_t])
        cylinder(h = plate_h0 - bench_t, d = 8);
}

module light_plates() {
    // plates on both sides encasing the radiation heat volume
    light_plate(panel_y - plate_clear, -1);
    light_plate(panel_y + plate_clear, +1);
}

module encased_heat_visual() {
    // heat glow held between the light plates
    color([1.0, 0.55, 0.2, 0.11])
    translate([plate_x0 + 2, panel_y - plate_clear, plate_h0 + 2])
        cube([plate_x1 - plate_x0 - 4, 2 * plate_clear, plate_h1 - plate_h0 - 6]);
}

// Compact fan at the side opening of the light-plate enclosure
// (no heat-feed cylinder — fan sits in the aperture).
fan_open_y = panel_y - plate_clear;
fan_open_z = beam_h + 8;
fan_open_x = panel_x;
fan_od = 36;
fan_depth = 12;

module opening_fan() {
    // short shroud in the plate-wall opening
    color([0.45, 0.48, 0.52])
    translate([fan_open_x, fan_open_y - fan_depth / 2, fan_open_z])
    difference() {
        cube([fan_od + 6, fan_depth, fan_od + 6], center = true);
        cube([fan_od - 2, fan_depth + 2, fan_od - 2], center = true);
    }

    // mounting flange against the opening
    color([0.35, 0.37, 0.4])
    translate([fan_open_x - fan_od / 2 - 4, fan_open_y - 2, fan_open_z - fan_od / 2 - 4])
        cube([fan_od + 8, 3, fan_od + 8]);

    // hub
    color([0.2, 0.2, 0.22])
    translate([fan_open_x, fan_open_y - fan_depth / 2, fan_open_z])
        rotate([90, 0, 0])
            cylinder(h = 6, d = 8, center = true);

    // blades in the opening (static in SCAD; animated in viewer)
    color([0.88, 0.9, 0.93])
    translate([fan_open_x, fan_open_y - fan_depth / 2, fan_open_z])
    rotate([90, 0, 0])
    for (a = [0 : 60 : 300]) {
        rotate([0, 0, a])
            hull() {
                translate([3, 0, 0]) cube([1, 1, 1.5], center = true);
                translate([fan_od / 2 - 5, 0, 0]) cube([1, 7, 1.2], center = true);
            }
    }

    // guard grill hint
    color([0.6, 0.62, 0.66])
    translate([fan_open_x, fan_open_y - fan_depth + 1, fan_open_z])
    for (dx = [-10, 0, 10])
        translate([dx, 0, 0])
            cube([1.5, 2, fan_od - 6], center = true);
}

module enclosure_rails() {
    color([0.5, 0.5, 0.52])
    for (y = [15, bench_w - 15]) {
        translate([10, y, bench_t])
            cube([bench_len - 20, 6, 6]);
        translate([10, y, bench_t + 160])
            cube([bench_len - 20, 6, 6]);
        translate([10, y, bench_t])
            cube([6, 6, 160]);
        translate([bench_len - 16, y, bench_t])
            cube([6, 6, 160]);
    }
}

module beam_cone_visual() {
    // illustrative converging beam (not physical part)
    color([1.0, 0.9, 0.3, 0.18])
    hull() {
        translate([228, bench_w/2, beam_h])
            rotate([0, 90, 0]) cylinder(h = 1, d = 60);
        translate([340, bench_w/2, beam_h])
            rotate([0, 90, 0]) cylinder(h = 1, d = 18);
    }
    color([1.0, 0.75, 0.2, 0.25])
    hull() {
        translate([355, bench_w/2, beam_h])
            rotate([0, 90, 0]) cylinder(h = 1, d = 12);
        translate([410, bench_w/2, beam_h])
            rotate([0, 90, 0]) cylinder(h = 1, d = 0.5);
    }
}

module labels() {
    // OpenSCAD text (optional; may slow preview)
}

module optical_bench() {
    breadboard();
    enclosure_rails();
    solar_simulator();
    shutter_nd();
    primary_fresnel();
    secondary_objective();
    xy_stage_and_dish();
    beam_dump();
    power_meter();
    heat_panel();
    light_plates();
    opening_fan();
    beam_cone_visual();
    uniform_radiation_field();
    encased_heat_visual();
}

optical_bench();
