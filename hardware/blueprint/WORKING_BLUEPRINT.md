# Working Blueprint — Stage 2 Optical Bench

| Field | Value |
|-------|--------|
| **Drawing no.** | RWT-OB-001 |
| **Title** | Focused solar / simulator optical bench with heat-panel enclosure |
| **Revision** | A |
| **Units** | millimetres (unless noted) |
| **Datum** | Breadboard corner (0, 0, 0); +X optical axis; +Y across board; +Z up |
| **Beam height** | Z = 100 (centerline) |
| **Scale (sheets)** | 1:5 overall; details 1:2 |
| **3D source** | [`../optical_bench.scad`](../optical_bench.scad) |
| **Printable sheet** | [`blueprint_sheet.html`](blueprint_sheet.html) |
| **Parts schedule** | [`parts_schedule.csv`](parts_schedule.csv) |
| **Puzzle kit** | [`../puzzle/PUZZLE_ASSEMBLY.md`](../puzzle/PUZZLE_ASSEMBLY.md) · [`../puzzle/puzzle_assembly.html`](../puzzle/puzzle_assembly.html) |

**Safety:** Concentrated light hazard. Eye PPE, beam dumps, and enclosed path required before energizing. In-vitro Stage 3 only after Stage 1–2 gates and biosafety approval — see [`../../docs/ethics.md`](../../docs/ethics.md).

---

## 1. Design intent

Build a **working** Stage 2 bench that can:

1. Deliver a calibrated, cell-scale focus (FWHM ≤ 50 µm target).
2. Provide a **uniform heat panel** (4×4 emitters) for dose-matched broad-field control.
3. **Encase** radiation heat between **side light plates**.
4. Move air at the **side opening** with a compact axial fan.
5. Terminate residual beam in a dump; meter power at the sample plane.

This blueprint is the build authority for geometry and station locations. Protocols remain in [`../protocols/`](../) once linked from hardware README.

---

## 2. Coordinate stations (optical path)

All X positions are part centroids / beam-line stations on board centerline Y = 150.

| Station ID | X (mm) | Assembly | Function |
|------------|--------|----------|----------|
| S0 | — | Breadboard | 600 × 300 × 20; M6 on 25 mm grid |
| S1 | 60 | Solar simulator | Source housing; output port Ø40 |
| S2 | 130 | Shutter / ND | Timed stop + ND wheel Ø70 |
| S3 | 220 | Primary Fresnel | Clear aperture Ø68; mount Ø90 |
| S4 | 340 | Secondary objective | High-NA / RMS nose toward sample |
| S5 | 410 | XY stage + dish | Focus / sample plane; dish Ø35 |
| S5a | 410 | Heat panel | 80 × 80; Z ≈ 155 underside emitters |
| S5b | 410 ±46 | Light plates | Pair; 4 mm thick; encase heat |
| S5c | 410 | Opening fan | In −Y plate opening; Ø36 shroud |
| S6 | 500 | Beam dump | Absorptive wedge after sample |
| M1 | 410, Y≈40 | Power meter | Parked off-axis |

---

## 3. Balloon parts list (match sheet & technical 3D)

Part **types** used for color-coding in [`blueprint_3d_technical.html`](blueprint_3d_technical.html):
`STRUCTURE` · `SOURCE` · `OPTICS` · `SAMPLE` · `THERMAL` · `SAFETY` · `METROLOGY`

| Balloon | Part no. | Type | Description | Qty | Key dims (mm) |
|---------|----------|------|-------------|-----|----------------|
| 1 | RWT-BB-600 | STRUCTURE | Optical breadboard | 1 | 600 × 300 × 20; M6×1 grid 25 |
| 13 | RWT-RAIL | STRUCTURE | Enclosure rail set | 1 | Frame height ~160 above board |
| 2 | RWT-SS-001 | SOURCE | Solar simulator housing | 1 | 80 × 120 × 100; port Ø40 × 15 |
| 3 | RWT-SH-ND | SOURCE | Shutter + ND wheel | 1 | Frame 16 × 80 × 80; wheel Ø70 |
| 4 | RWT-FR-068 | OPTICS | Primary Fresnel + mount | 1 | Clear Ø68; ring Ø90; post Ø12 |
| 5 | RWT-OBJ-NA | OPTICS | Secondary objective | 1 | Body Ø28 × 45; nose Ø20 |
| 6 | RWT-XY-070 | SAMPLE | XY stage | 1 | Base 70 × 70 × 12; µmeters Ø10 |
| 7 | RWT-DISH-35 | SAMPLE | Optical-bottom dish | 1+ | Ø35 OD / Ø31 ID × 8 |
| 8 | RWT-HP-080 | THERMAL | Uniform heat panel 4×4 | 1 | 80 × 80 × 10; boom 12 × 55 × 8 |
| 9 | RWT-LP-004 | THERMAL | Side light plate | 2 | ~88 × 4 × ~94; clear ±46 from CL |
| 10 | RWT-FAN-036 | THERMAL | Opening axial fan | 1 | Shroud Ø36; depth 12 |
| 11 | RWT-DUMP-01 | SAFETY | Beam dump | 1 | Wedge ~50 tall on Ø12 post |
| 12 | RWT-PM-001 | METROLOGY | Power meter + head | 1 | Console 50 × 70 × 25 |

Full CSV: [`parts_schedule.csv`](parts_schedule.csv). Procurement notes: [`../bill_of_materials.md`](../bill_of_materials.md).

---

## 4. Critical dimensions & tolerances

| Feature | Nominal | Tolerance / note |
|---------|---------|------------------|
| Beam centerline height | 100 | ±0.5 to breadboard top |
| Board flatness | — | Optical table grade preferred |
| Station X positions | per §2 | ±1 mm coarse; optics ±0.2 after align |
| Fresnel clear Ø | 68 | ≥ 50 clear aperture absolute min |
| Focus FWHM (Stage 2 pass) | ≤ 50 µm | Measured; see optical alignment protocol |
| Heat panel cell grid | 4 × 4 | Equal cell pitch; ±0.5 mm |
| Light plate parallelism | — | Plates parallel to ±1°; gap symmetric ±2 mm |
| Fan opening | Ø36 | Centered on side opening; clear of beam CL |

---

## 5. Assembly sequence (working build)

Also the **puzzle snap order** (keyed pegs; see [`../puzzle/PUZZLE_ASSEMBLY.md`](../puzzle/PUZZLE_ASSEMBLY.md)):

1. **Base** — Place breadboard (1); verify M6 grid; attach enclosure rails (13).
2. **Source train** — Mount simulator (2) at S1; shutter/ND (3) at S2; coarse-align output to CL.
3. **Concentrator** — Install Fresnel (4) at S3; secondary (5) at S4; set posts to beam height 100.
4. **Sample** — Install XY stage (6) + dish (7) at S5; park power meter (12) off-axis.
5. **Thermal package** — Mount heat panel (8) on boom above S5; install light plates (9) both sides; install opening fan (10) in −Y opening.
6. **Termination** — Mount beam dump (11) at S6; confirm no line-of-sight past dump to operator.
7. **Metrology** — Run [`../protocols/optical_alignment.md`](../protocols/optical_alignment.md); map focus with [`../../analysis/focus_map.py`](../../analysis/focus_map.py).
8. **Sign-off** — Record FWHM, peak irradiance, three repeat alignments; Stage 2 complete only if FWHM ≤ 50 µm.

**Puzzle rule:** each part’s `puzzle_key` in [`parts_schedule.csv`](parts_schedule.csv) must match the board/plate socket at that station — wrong key will not seat.

---

## 6. Interface & controls

| Interface | Spec |
|-----------|------|
| Optical | AM1.5-class simulator or equivalent; ND + shutter for fluence control |
| Electrical | Heat panel supply per manufacturer; fan DC (typical 12 V) with independent switch |
| Data | Power meter → PC; logs under `data/raw/` |
| Safety | Interlock recommended on enclosure; dump always installed before power |

---

## 7. Drawing index

| Sheet | Content | File |
|-------|---------|------|
| 1 | Title block, TOP plan, FRONT/SIDE elevations with component callouts, build-layer key, balloons + types | [`blueprint_sheet.html`](blueprint_sheet.html) |
| 3D | Technical 3D model — orthographic Front & Side with part numbers and types (color-coded) | [`blueprint_3d_technical.html`](blueprint_3d_technical.html) |
| — | 3D reference model | [`../optical_bench_viewer.html`](../optical_bench_viewer.html) |
| — | Parametric CAD | [`../optical_bench.scad`](../optical_bench.scad) |
| — | STL mesh | [`../optical_bench.stl`](../optical_bench.stl) |

---

## 8. Revision history

| Rev | Date | Description |
|-----|------|-------------|
| A | 2026-09-13 | Initial working blueprint from as-modeled bench (simulator through dump + heat panel, light plates, opening fan) |
