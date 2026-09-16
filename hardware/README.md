# Optical bench 3D model & blueprint

CAD, viewer, and **working blueprint** for the Stage 2 tool used to form and measure a cell-scale solar focus (see [bill_of_materials.md](bill_of_materials.md)).

## Build authority — Rev B fabrication package

Everything below this section is layout intent. To actually have the bench
made, work from [`fabrication/FABRICATION_PACKAGE.md`](fabrication/FABRICATION_PACKAGE.md),
which supersedes the Rev A sheets on every dimension.

| File | What it is |
|------|------------|
| [fabrication/FABRICATION_PACKAGE.md](fabrication/FABRICATION_PACKAGE.md) | Master release: datums, tolerance standard, materials, document index |
| [fabrication/detail_drawings.html](fabrication/detail_drawings.html) | **One dimensioned detail sheet per part** — 18 third-angle A3 sheets with sections, hole callouts and per-part notes. Print to PDF from the browser |
| [fabrication/build_3d_blueprint.html](fabrication/build_3d_blueprint.html) | Interactive 3D blueprint: exploded views, section cuts, 14-step build walkthrough |
| [fabrication/OPTICAL_DESIGN_BASIS.md](fabrication/OPTICAL_DESIGN_BASIS.md) | Why each optical dimension is what it is, including the étendue limit that killed the Rev A spot spec |
| [cad/rwt_ob_001_master.scad](cad/rwt_ob_001_master.scad) | Parametric master CAD — renders the assembly or any single part |

Both HTML files load modules from a CDN, so open them over HTTP rather than
`file://`:

```bash
python -m http.server 8731
start http://localhost:8731/hardware/fabrication/detail_drawings.html
```

## Puzzle kit (piece together from blueprint)

Keyed parts that only seat at their blueprint stations:

```bash
start hardware/puzzle/puzzle_assembly.html
```

See [puzzle/PUZZLE_ASSEMBLY.md](puzzle/PUZZLE_ASSEMBLY.md) · OpenSCAD: [puzzle/parts/puzzle_parts.scad](puzzle/parts/puzzle_parts.scad)

## Working cycle animation


Animated demo of the bench running (beam → focus → heat panel → fan → target cue):

```bash
start hardware/working_animation.html
```

[working_animation.html](working_animation.html)

## Working blueprint (build authority)


| File | What it is |
|------|------------|
| [blueprint/WORKING_BLUEPRINT.md](blueprint/WORKING_BLUEPRINT.md) | Stations, balloons, types, tolerances, assembly sequence |
| [blueprint/blueprint_sheet.html](blueprint/blueprint_sheet.html) | Printable orthographic sheet (TOP / FRONT / SIDE) |
| [blueprint/blueprint_3d_technical.html](blueprint/blueprint_3d_technical.html) | Technical 3D Front & Side with part types |
| [blueprint/parts_schedule.csv](blueprint/parts_schedule.csv) | Parts schedule CSV (with type) |

```bash
start hardware/blueprint/blueprint_sheet.html
start hardware/blueprint/blueprint_3d_technical.html
```

## 3D model files

| File | What it is |
|------|------------|
| [optical_bench_viewer.html](optical_bench_viewer.html) | Interactive 3D view (open in a browser) |
| [optical_bench.scad](optical_bench.scad) | Parametric OpenSCAD source (export STL/OBJ from OpenSCAD) |
| [export_optical_bench_stl.py](export_optical_bench_stl.py) | Writes a simplified [optical_bench.stl](optical_bench.stl) |
| [optical_bench.stl](optical_bench.stl) | Mesh for CAD / slicers / viewers |

## Layout (along +X, mm)

1. Solar simulator housing  
2. Shutter / ND filter wheel  
3. Primary Fresnel collector (~Ø68 mm clear)  
4. Secondary high-NA / microscope objective  
5. XY translation stage + optical-bottom dish (focus plane)  
6. **Uniform heat panel** — 4×4 equal emitter grid above the dish for even irradiance (broad-field / dose-matched thermal control vs focused path)  
7. **Side light plates** — thin luminous plates on both sides of the target that encase heat from the radiation field  
8. **Opening fan** — compact fan mounted in the side opening of the light-plate enclosure (no heat-feed cylinder)  
9. Beam dump  

Power meter parks beside the stage. Enclosure rails frame the beam path.

## View 3D / regenerate STL

```bash
start hardware/optical_bench_viewer.html
python hardware/export_optical_bench_stl.py
```

Or open `optical_bench.scad` in [OpenSCAD](https://openscad.org), press F6, export STL.
