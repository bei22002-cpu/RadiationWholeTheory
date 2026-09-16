// =====================================================================
//  RWT-OB-001 Rev B  --  Focused-Solar Optical Bench
//  MASTER PARAMETRIC CAD  (fabrication release)
// =====================================================================
//
//  Renders either the full assembly or any single custom part, so the
//  same file drives review renders and per-part STL export for CAM /
//  3D printing of fit-check models.
//
//  USAGE
//    Full assembly (default):   openscad rwt_ob_001_master.scad
//    Single part:               openscad -D 'PART="RWT-101"' ...
//    Exploded assembly:         openscad -D 'EXPLODE=60' ...
//    Batch export all parts:    python export_parts.py
//
//  UNITS: millimetres.  Datums per FABRICATION_PACKAGE.md section 2:
//    Datum A = breadboard TOP face  -> z = 0   (board occupies z -20..0)
//    Datum B = board -X end face    -> x = 0
//    Datum C = board -Y side face   -> y = 0
//  Beam centreline: y = 150, z = 100.
//
//  All controlled dimensions below are traceable to
//  custom_parts_schedule.csv.  Do not change a value here without
//  updating that schedule and the QC records.
// =====================================================================

// ------------------------- render control ---------------------------
PART    = "ALL";   // "ALL" or a part number e.g. "RWT-101"
EXPLODE = 0;       // 0 = assembled; try 60 for an exploded view
SHOW_FASTENERS = true;
SHOW_PURCHASED = true;   // purchased items shown as envelope blocks
SHOW_BEAM      = true;
$fn = 64;

// ------------------------- global datums ----------------------------
BOARD_L = 600; BOARD_W = 300; BOARD_T = 20;
GRID    = 25;    // M6 grid pitch
CL_Y    = 150;   // beam centreline Y
CL_Z    = 100;   // beam centreline Z above Datum A

// ------------------------- station X positions (Rev B) --------------
S1_X = 100;    // simulator exit flange
S2_X = 150;    // iris / shutter / ND stack plate
S3_X = 300;    // Fresnel flip cell
S4_X = 404;    // aspheric condenser cell  (5.3 mm working distance)
S5_X = 410;    // sample plane
S6_X = 480;    // beam dump entrance face
M1_X = 410; M1_Y = 55;   // power meter park

PANEL_UNDER_Z = 155;   // heat panel underside
PLATE_Y_LH    = 104;   // light plate inner faces
PLATE_Y_RH    = 196;
FAN_Z         = 108;

// ------------------------- fit allowances ---------------------------
// Nominal + allowance pairs used so H7/H8 intent is explicit in CAD.
H7 = 0.012;   // representative H7 upper deviation for small bores
H8 = 0.022;
CLR = 0.2;    // general clearance on mating puzzle/dovetail features

// ------------------------- colours by material ----------------------
C_MAT1 = [0.78, 0.79, 0.81];   // bare 6061
C_MAT2 = [0.16, 0.16, 0.18];   // black anodised
C_GLASS= [0.65, 0.85, 0.95];
C_BOARD= [0.55, 0.57, 0.60];
C_PUR  = [0.45, 0.52, 0.62];   // purchased envelope
C_BEAM = [1.00, 0.80, 0.20];

// =====================================================================
//  SHARED FEATURE MODULES
// =====================================================================

// Counterbored / clearance hole for a metric screw
module screw_clear(d = 6, depth = 20) {
    cylinder(d = d + 0.6, h = depth + 0.2, center = false);
}

// Tapped hole representation (minor diameter, for visual + print fit)
module tap_hole(d = 3, depth = 6) {
    cylinder(d = d - 0.35, h = depth + 0.2);
}

// Reamed dowel hole, H7
module dowel_hole(d = 4, depth = 12) {
    cylinder(d = d + H7, h = depth + 0.2);
}

// Dovetail male profile, extruded along Y
module dovetail_male(w = 20, h = 8, len = 6) {
    rotate([-90, 0, 0])
    linear_extrude(len)
        polygon([[-w/2, 0], [w/2, 0], [w/2 - h*0.45, h], [-w/2 + h*0.45, h]]);
}

module dovetail_female(w = 20, h = 8, len = 6) {
    dovetail_male(w + CLR, h + CLR/2, len + 0.4);
}

// 3-lug bayonet ring (male lugs)
module bayonet_lugs(r = 21, lug_w = 8, lug_h = 3, lug_t = 2) {
    for (a = [0, 120, 240])
        rotate([0, 0, a])
        translate([r, -lug_w/2, 0])
            cube([lug_t, lug_w, lug_h]);
}

// Radial cooling fins
module fins(n = 8, len = 60, t = 2, h = 6, pitch = 7) {
    for (i = [0 : n - 1])
        translate([0, i * pitch - (n - 1) * pitch / 2, 0])
            cube([len, t, h], center = false);
}

// =====================================================================
//  RWT-100  Breadboard (purchased, PUR-008)
// =====================================================================
module RWT_100() {
    color(C_BOARD)
    difference() {
        translate([0, 0, -BOARD_T]) cube([BOARD_L, BOARD_W, BOARD_T]);
        // M6 grid, 23 x 11 from 25 mm inset
        for (ix = [0 : 22]) for (iy = [0 : 10])
            translate([25 + ix * GRID, 25 + iy * GRID, -BOARD_T - 0.1])
                cylinder(d = 6.0, h = BOARD_T + 0.2);
        // Datum target holes, reamed 4.00 H7
        for (p = [[25, 25], [575, 25], [25, 275]])
            translate([p[0], p[1], -BOARD_T - 0.1])
                cylinder(d = 4 + H7, h = BOARD_T + 0.2);
    }
}

// =====================================================================
//  RWT-101  Heat panel chassis, 4 x 4 cell
//  80 x 80 x 10 body + 6 mm fins, 16 cells on 20.00 +/-0.05 pitch
// =====================================================================
module RWT_101() {
    cell_pitch = 20.0;
    color(C_MAT2)
    difference() {
        union() {
            cube([80, 80, 10], center = false);
            // back-face fins (bare-ish, still part of chassis)
            translate([10, 8, 10]) fins(n = 8, len = 60, t = 2, h = 6, pitch = 9);
        }
        // 16 emitter cell recesses, 16 x 16 x 2 deep, on 20 mm pitch
        for (ix = [0 : 3]) for (iy = [0 : 3])
            translate([10 + ix * cell_pitch - 8, 10 + iy * cell_pitch - 8, -0.1])
                cube([16, 16, 2.1]);
        // M3 emitter mounting taps, one per cell centre
        for (ix = [0 : 3]) for (iy = [0 : 3])
            translate([10 + ix * cell_pitch, 10 + iy * cell_pitch, -0.1])
                tap_hole(3, 6);
        // boom mounting: 4 x M4 clearance (F-08 through PTFE isolators)
        for (p = [[30, 30], [50, 30], [30, 50], [50, 50]])
            translate([p[0], p[1], -0.1]) screw_clear(4, 10);
        // 2 x dowel 4.00 H7 for repeatable relocation
        translate([15, 40, -0.1]) dowel_hole(4, 10);
        translate([65, 40, -0.1]) dowel_hole(4, 10);
    }
}

// =====================================================================
//  RWT-102  Heat panel boom arm  (70 x 20 x 12, Ø12.70 H7 post bore)
// =====================================================================
module RWT_102() {
    color(C_MAT1)
    difference() {
        cube([70, 20, 12]);
        // post bore, H7 slip fit on Ø12.7 post
        translate([58, 10, -0.1]) cylinder(d = 12.70 + H7, h = 12.2);
        // M6 clamp slot so the bore can grip the post
        translate([58, 10, -0.1]) rotate([0, 0, 90])
            translate([-3.25, 0, 0]) cube([6.5, 14, 12.2]);
        // 2 x M4 taps to panel
        translate([12, 10, -0.1]) tap_hole(4, 10);
        translate([32, 10, -0.1]) tap_hole(4, 10);
    }
}

// =====================================================================
//  RWT-103 / RWT-104  Light plate frames  (HANDED)
//  100 x 100 x 6, window 76 x 82, pocket 84 x 90 x 3.2
//  RWT-104 (RH) additionally carries the Ø36 fan bore.
// =====================================================================
module light_plate_frame(fan_bore = false) {
    difference() {
        cube([100, 6, 100]);
        // diffuser pocket, 3.2 deep from inner face (y = 0)
        translate([8, -0.1, 5]) cube([84, 3.3, 90]);
        // clear window through
        translate([12, -0.1, 9]) cube([76, 6.2, 82]);
        // 4 x M3 retainer taps
        for (p = [[14, 12], [86, 12], [14, 88], [86, 88]])
            translate([p[0], 5.9, p[1]]) rotate([90, 0, 0]) tap_hole(3, 5);
        // 2 x M4 through to riser brackets (bottom edge)
        translate([25, 3, -0.1]) screw_clear(4, 12);
        translate([75, 3, -0.1]) screw_clear(4, 12);
        // Fan bore, RH frame only. Frame bottom sits at Z = 60, so the global
        // S5c height of 108 is local z = 48.
        if (fan_bore)
            translate([50, -0.1, 48]) rotate([-90, 0, 0])
                cylinder(d = 36.2, h = 6.2);
    }
    // dovetail male at bottom edge, engages RWT-105
    translate([25, 3, 0]) rotate([0, 0, 0]) mirror([0, 0, 1])
        dovetail_male(20, 8, 6);
    translate([75, 3, 0]) mirror([0, 0, 1]) dovetail_male(20, 8, 6);
}

module RWT_103() { color(C_MAT1) light_plate_frame(fan_bore = false); }   // LH, -Y
module RWT_104() { color(C_MAT1) light_plate_frame(fan_bore = true ); }   // RH, +Y

// =====================================================================
//  RWT-105  Light plate riser bracket  (L-form 60 x 30 x 8)
// =====================================================================
module RWT_105() {
    color(C_MAT1)
    difference() {
        union() {
            cube([30, 8, 60]);          // upright
            cube([30, 30, 8]);          // foot
        }
        // 2 x M6 clearance SLOTS in foot (12 long) for lateral adjust
        for (x = [8, 22])
            translate([x, 12, -0.1]) hull() {
                cylinder(d = 6.6, h = 8.2);
                translate([0, 12, 0]) cylinder(d = 6.6, h = 8.2);
            }
        // 2 x M4 taps into upright for frame
        translate([15, 8.1, 30]) rotate([90, 0, 0]) tap_hole(4, 8);
        translate([15, 8.1, 48]) rotate([90, 0, 0]) tap_hole(4, 8);
        // dovetail female pocket at top
        translate([15, 4, 60]) dovetail_female(20, 8, 8);
    }
}

// =====================================================================
//  RWT-106  Fan adapter ring  (Ø56 x 8, Ø36 +0.2/0 bore, S5c key)
// =====================================================================
module RWT_106() {
    color(C_MAT1)
    difference() {
        cylinder(d = 56, h = 8);
        translate([0, 0, -0.1]) cylinder(d = 36.2, h = 8.2);     // fan bore
        // 4 x M3 through on 32 mm square PCD -> fan frame
        for (p = [[16, 16], [-16, 16], [16, -16], [-16, -16]])
            translate([p[0], p[1], -0.1]) screw_clear(3, 8);
        // 4 x M3 taps on 48 PCD -> plate
        for (a = [45, 135, 225, 315])
            rotate([0, 0, a]) translate([24, 0, -0.1]) tap_hole(3, 5);
        // S5c flange key notch 4.0 x 2.0 -- will not seat on RWT-103
        translate([-2, 26, -0.1]) cube([4, 3, 8.2]);
    }
}

// =====================================================================
//  RWT-107  Beam dump body, 30 deg wedge cavity
// =====================================================================
module RWT_107() {
    color(C_MAT2)
    difference() {
        union() {
            cube([60, 60, 60]);
            translate([60, 0, 25]) fins(n = 12, len = 10, t = 2, h = 10, pitch = 5);
        }
        // entrance aperture Ø25 on the -X face, at body centre height
        translate([-0.1, 30, 30]) rotate([0, 90, 0]) cylinder(d = 25, h = 12);
        // internal 30 deg included wedge cavity, 50 deep
        translate([10, 30, 30]) rotate([0, 90, 0])
            cylinder(h = 50, r1 = 13.4, r2 = 0.5);   // ~30 deg included
        // 4 x M6 taps in base
        for (p = [[12, 12], [48, 12], [12, 48], [48, 48]])
            translate([p[0], p[1], -0.1]) tap_hole(6, 12);
        // 2 x dowel 4.00 H7 in base (F-18, takes shear)
        translate([30, 15, -0.1]) dowel_hole(4, 10);
        translate([30, 45, -0.1]) dowel_hole(4, 10);
    }
}

// =====================================================================
//  RWT-108  Dish holder insert, 3-lug bayonet, Ø35.20 H7 pocket
// =====================================================================
module RWT_108() {
    color(C_MAT1)
    union() {
        difference() {
            cylinder(d = 60, h = 10);
            // 35 mm culture dish pocket, H7 so it locates with no slop
            translate([0, 0, 6]) cylinder(d = 35.20 + 0.025, h = 4.2);
            // centre through-hole: transillumination + thermocouple access
            translate([0, 0, -0.1]) cylinder(d = 20, h = 10.2);
            // 3 x M3 taps
            for (a = [0, 120, 240])
                rotate([0, 0, a]) translate([26, 0, -0.1]) tap_hole(3, 5);
        }
        bayonet_lugs(r = 30, lug_w = 8, lug_h = 3, lug_t = 2);
    }
}

// =====================================================================
//  RWT-109  Rail corner bracket  (40 x 40 x 6)
// =====================================================================
module RWT_109() {
    color(C_MAT1)
    difference() {
        cube([40, 40, 6]);
        translate([10, 10, -0.1]) screw_clear(6, 6);   // M6 to board
        translate([30, 10, -0.1]) screw_clear(6, 6);
        translate([10, 30, -0.1]) screw_clear(5, 6);   // M5 to T-slot
        translate([30, 30, -0.1]) screw_clear(5, 6);
        translate([20, 20, -0.1]) dowel_hole(4, 6);    // squares the frame
    }
}

// =====================================================================
//  RWT-110  Iris / shutter / ND stack plate  (80 x 90 x 8)
//  Three mount patterns on 25 mm spacing, all coaxial to 0.2 TIR.
// =====================================================================
// Plate is NORMAL TO THE BEAM: thin in X (8), 80 wide in Y, 90 tall in Z.
// Axial 0/25/50 mm element spacing is achieved with spacer standoffs off this
// one face -- not by features in the 8 mm plate.
module RWT_110() {
    color(C_MAT2)
    difference() {
        union() {
            cube([8, 80, 90]);
            // 20 x 20 pedestal boss, wide enough to carry the Ø12.70 post bore
            translate([-6, 30, -30]) cube([20, 20, 30]);
        }
        // central bore Ø50 H8 for the iris housing, on the beam CL
        translate([-0.1, 40, 45]) rotate([0, 90, 0]) cylinder(d = 50 + H8, h = 8.2);
        // 6 x M4 taps accepting spacer standoffs for shutter and ND stages
        for (a = [0, 60, 120, 180, 240, 300])
            translate([8.1, 40 + 33 * cos(a), 45 + 33 * sin(a)])
                rotate([0, -90, 0]) tap_hole(4, 8);
        // Ø12.70 H7 post bore, vertical, in the pedestal boss
        translate([4, 40, -30.1]) cylinder(d = 12.70 + H7, h = 26);
        // 2 x dowel
        translate([4, 20, -0.1]) dowel_hole(4, 8);
        translate([4, 60, -0.1]) dowel_hole(4, 8);
    }
}

// =====================================================================
//  RWT-111  Fresnel flip cell, Ø68 clear aperture
// =====================================================================
// Seat diameter suits the LENS OD (76.0); the 68.0 bore is the clear aperture
// and forms the 4.0 wide shoulder the lens rests on.
module RWT_111() {
    color(C_MAT2)
    union() {
        difference() {
            cylinder(d = 88, h = 16);
            translate([0, 0, 12]) cylinder(d = 76 + H8, h = 4.2);  // lens seat
            translate([0, 0, -0.1]) cylinder(d = 68, h = 16.2);    // clear aperture
            translate([0, 0, 13]) cylinder(d = 80, h = 3.2);       // M84x1 retainer relief
            translate([44, 0, 8]) rotate([0, 90, 0])
                cylinder(d = 6 + H7, h = 12);                      // pivot bore
        }
        bayonet_lugs(r = 44, lug_w = 8, lug_h = 3, lug_t = 2);
    }
}

// Retainer ring RWT-111-R (fastener schedule F-14, M84x1.0)
module RWT_111_R() {
    color(C_MAT2)
    difference() { cylinder(d = 88, h = 3); translate([0,0,-0.1]) cylinder(d = 68, h = 3.2); }
}

// =====================================================================
//  RWT-112  Aspheric condenser cell, Ø12 seat, Ø9 clear aperture
//  Front bore chamfered 45 deg so the NA 0.60 cone is not vignetted.
// =====================================================================
module RWT_112() {
    color(C_MAT2)
    difference() {
        cylinder(d = 25, h = 20);
        translate([0, 0, 15]) cylinder(d = 12.00 + H8, h = 5.2);   // lens seat
        translate([0, 0, -0.1]) cylinder(d = 9, h = 8);            // clear aperture
        translate([0, 0, 3]) cylinder(h = 6, r1 = 4.5, r2 = 9);    // 45 deg NA relief
        // Post bore along local X so that the assembly's rotate([0,90,0])
        // (which maps X -> -Z) leaves it VERTICAL for the Ø12.7 post.
        translate([-12.5, 0, 10]) rotate([0, 90, 0])
            cylinder(d = 12.70 + H7, h = 25);
        translate([9, -1.5, -0.1]) cube([4, 3, 20.2]);             // slide key
    }
}

module RWT_112_R() {   // retainer, F-15
    color(C_MAT2)
    difference() { cylinder(d = 16, h = 2.5); translate([0,0,-0.1]) cylinder(d = 9, h = 2.7); }
}

// =====================================================================
//  RWT-113  Stage adapter plate  (80 x 80 x 8)
// =====================================================================
module RWT_113() {
    color(C_MAT1)
    difference() {
        cube([80, 80, 8]);
        // 4 x M6 clearance to board grid (50 mm apart = 2 x grid)
        for (p = [[15, 15], [65, 15], [15, 65], [65, 65]])
            translate([p[0], p[1], -0.1]) screw_clear(6, 8);
        // 4 x M4 taps to purchased XY stage
        for (p = [[25, 25], [55, 25], [25, 55], [55, 55]])
            translate([p[0], p[1], -0.1]) tap_hole(4, 8);
        // 3-lug bayonet sockets for RWT-108, concentric to stage centre
        translate([40, 40, -0.1]) cylinder(d = 60.4, h = 3.2);
        for (a = [0, 120, 240])
            translate([40, 40, 0]) rotate([0, 0, a])
                translate([30, -4.2, -0.1]) cube([2.4, 8.4, 3.4]);
        // 2 x dowel
        translate([40, 12, -0.1]) dowel_hole(4, 8);
        translate([40, 68, -0.1]) dowel_hole(4, 8);
    }
}

// =====================================================================
//  RWT-115  Interlock switch bracket  (35 x 20 x 5)
// =====================================================================
module RWT_115() {
    color(C_MAT1)
    difference() {
        cube([35, 20, 5]);
        translate([8, 10, -0.1]) screw_clear(3, 5);
        translate([18, 10, -0.1]) screw_clear(3, 5);
        translate([29, 10, -0.1]) screw_clear(5, 5);
    }
}

// =====================================================================
//  RWT-117  Dump support post block  (50 x 50 x 50, Ø25.00 H7 bore)
// =====================================================================
module RWT_117() {
    color(C_MAT1)
    difference() {
        cube([50, 50, 50]);
        translate([25, 25, 10]) cylinder(d = 25.00 + H7, h = 40.2);   // post bore
        translate([25, 25, 30]) rotate([0, 90, 0])
            translate([0, 0, 0]) cylinder(d = 8.4, h = 30);           // M8 clamp
        for (p = [[10, 10], [40, 10], [10, 40], [40, 40]])
            translate([p[0], p[1], -0.1]) screw_clear(6, 50);
        translate([25, 8, 49.9]) rotate([0,0,0]) mirror([0,0,1]) dowel_hole(4, 10);
        translate([25, 42, 49.9]) mirror([0,0,1]) dowel_hole(4, 10);
    }
}

// =====================================================================
//  RWT-118  Thermocouple mast  (110 x 12 x 6, 4 x Ø1.6 TC holes)
// =====================================================================
// Integral foot so the mast bolts straight to the board grid.
module RWT_118() {
    color(C_MAT1)
    difference() {
        union() {
            translate([9, 0, 0]) cube([12, 6, 110]);   // mast
            cube([30, 30, 6]);                          // foot
        }
        for (z = [70, 82, 94, 106])
            translate([15, -0.1, z]) rotate([-90, 0, 0]) cylinder(d = 1.6, h = 6.2);
        translate([15, 18, -0.1]) screw_clear(6, 6);    // M6 to board grid
        translate([15, 6.1, 40]) rotate([90, 0, 0]) tap_hole(3, 5);
        translate([15, 6.1, 55]) rotate([90, 0, 0]) tap_hole(3, 5);
    }
}

// =====================================================================
//  PURCHASED ITEM ENVELOPES  (shown for interference checking only)
// =====================================================================
module post(len = 75) { color([0.7,0.7,0.72]) cylinder(d = 12.7, h = len); }
module post_holder()   { color([0.5,0.5,0.55])
    difference() { cylinder(d = 25, h = 50); translate([0,0,4]) cylinder(d=12.9,h=46.2); } }

module purchased_envelopes() {
    if (SHOW_PURCHASED) {
        // PUR-001 simulator body at S1
        color(C_PUR, 0.85) translate([20, CL_Y - 45, CL_Z - 45]) cube([80, 90, 90]);
        // PUR-012 XY stage under RWT-113
        color(C_PUR, 0.9) translate([S5_X - 40, CL_Y - 40, 8]) cube([80, 80, 40]);
        // PUR-014 power meter head, parked off-axis
        color(C_PUR, 0.9) translate([M1_X - 25, M1_Y - 20, 0]) cube([50, 40, 60]);
        // PUR-020 fan in RWT-106
        color([0.25,0.25,0.28]) translate([S5_X - 20, PLATE_Y_LH - 22, FAN_Z - 20])
            cube([40, 20, 40]);
        // PUR-019 LED panels behind diffusers
        for (y = [PLATE_Y_LH - 5, PLATE_Y_RH + 1])
            color([0.9,0.9,0.75], 0.9) translate([S5_X - 42, y, 9]) cube([84, 4, 90]);
        // PUR-007 borosilicate diffusers
        for (y = [PLATE_Y_LH, PLATE_Y_RH - 3])
            color(C_GLASS, 0.45) translate([S5_X - 42, y, 9]) cube([84, 3, 90]);
        // PUR-021 culture dish at sample plane
        color([0.95,0.95,0.98], 0.5)
            translate([S5_X, CL_Y, CL_Z - 4]) cylinder(d = 35, h = 10);
    }
}

// =====================================================================
//  BEAM PATH  (focused arm, Rev B)
// =====================================================================
module beam_path() {
    if (SHOW_BEAM) {
        color(C_BEAM, 0.28) {
            // collimated Ø9 working aperture from S1 to S4
            translate([S1_X, CL_Y, CL_Z]) rotate([0, 90, 0])
                cylinder(d = 9, h = S4_X - S1_X);
            // converging NA 0.60 cone, S4 vertex -> sample plane
            translate([S4_X, CL_Y, CL_Z]) rotate([0, 90, 0])
                cylinder(h = S5_X - S4_X, r1 = 4.5, r2 = 0.05);
            // diverging cone into the dump
            translate([S5_X, CL_Y, CL_Z]) rotate([0, 90, 0])
                cylinder(h = S6_X - S5_X, r1 = 0.05, r2 = 12.5);
        }
    }
}

// =====================================================================
//  ASSEMBLY
// =====================================================================
function ex(f) = EXPLODE * f;   // explode helper

module assembly() {
    RWT_100();
    purchased_envelopes();
    beam_path();

    // ---- S2 optical stack plate -------------------------------------
    translate([S2_X, CL_Y, 0]) post(60);
    translate([S2_X, CL_Y - 40, CL_Z - 45 + ex(0.4)]) RWT_110();

    // ---- S3 Fresnel flip cell ---------------------------------------
    translate([S3_X, CL_Y, 0]) post(90);
    translate([S3_X, CL_Y, CL_Z + ex(1.0)]) rotate([0, 90, 0]) RWT_111();
    translate([S3_X - 4, CL_Y, CL_Z + ex(1.4)]) rotate([0, 90, 0]) RWT_111_R();

    // ---- S4 condenser cell ------------------------------------------
    translate([S4_X, CL_Y, 0]) post(88);
    translate([S4_X, CL_Y, CL_Z + ex(0.8)]) rotate([0, 90, 0]) RWT_112();
    translate([S4_X - 3, CL_Y, CL_Z + ex(1.1)]) rotate([0, 90, 0]) RWT_112_R();

    // ---- S5 sample station ------------------------------------------
    translate([S5_X - 40, CL_Y - 40, 48 + ex(0.5)]) RWT_113();
    translate([S5_X, CL_Y, 56 + ex(0.9)]) RWT_108();

    // ---- S5a heat panel ---------------------------------------------
    translate([S5_X, CL_Y + 55, 0]) post(100);
    translate([S5_X - 58, CL_Y + 45, PANEL_UNDER_Z + 10 + ex(1.6)]) RWT_102();
    translate([S5_X - 40, CL_Y - 40, PANEL_UNDER_Z + ex(2.0)]) RWT_101();

    // ---- S5b light plates -------------------------------------------
    translate([S5_X - 50, PLATE_Y_LH - 6 - ex(1.2), 60]) RWT_103();
    translate([S5_X - 50, PLATE_Y_RH + ex(1.2), 60]) RWT_104();
    for (dx = [-25, 25]) {
        translate([S5_X + dx - 15, PLATE_Y_LH - 14 - ex(1.4), 0]) RWT_105();
        translate([S5_X + dx - 15, PLATE_Y_RH + 6 + ex(1.4), 0]) RWT_105();
    }

    // ---- S5c fan ring -----------------------------------------------
    translate([S5_X, PLATE_Y_LH - 6 - ex(1.8), FAN_Z]) rotate([90, 0, 0]) RWT_106();

    // ---- S6 beam dump -----------------------------------------------
    translate([S6_X, CL_Y - 25, 0 + ex(0.3)]) RWT_117();
    translate([S6_X, CL_Y - 30, 50 + ex(1.0)]) RWT_107();

    // ---- thermocouple mast ------------------------------------------
    translate([S5_X - 60, CL_Y - 50, 0 + ex(0.4)]) RWT_118();

    // ---- enclosure brackets -----------------------------------------
    for (p = [[10, 10], [550, 10], [10, 250], [550, 250]])
        translate([p[0], p[1], 0 + ex(0.15)]) RWT_109();

    // ---- interlock brackets -----------------------------------------
    translate([120, 8, 200 + ex(0.6)]) RWT_115();
    translate([460, 8, 200 + ex(0.6)]) RWT_115();
}

// =====================================================================
//  RENDER DISPATCH
// =====================================================================
if      (PART == "ALL")       assembly();
else if (PART == "RWT-100")   RWT_100();
else if (PART == "RWT-101")   RWT_101();
else if (PART == "RWT-102")   RWT_102();
else if (PART == "RWT-103")   RWT_103();
else if (PART == "RWT-104")   RWT_104();
else if (PART == "RWT-105")   RWT_105();
else if (PART == "RWT-106")   RWT_106();
else if (PART == "RWT-107")   RWT_107();
else if (PART == "RWT-108")   RWT_108();
else if (PART == "RWT-109")   RWT_109();
else if (PART == "RWT-110")   RWT_110();
else if (PART == "RWT-111")   RWT_111();
else if (PART == "RWT-111-R") RWT_111_R();
else if (PART == "RWT-112")   RWT_112();
else if (PART == "RWT-112-R") RWT_112_R();
else if (PART == "RWT-113")   RWT_113();
else if (PART == "RWT-115")   RWT_115();
else if (PART == "RWT-117")   RWT_117();
else if (PART == "RWT-118")   RWT_118();
else echo(str("UNKNOWN PART: ", PART));
