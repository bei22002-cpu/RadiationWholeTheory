# FABRICATION PACKAGE — RWT-OB-001 Rev B
## Focused-Solar Optical Bench for In-Vitro Exposure Testing

> **Release status:** FABRICATION RELEASE. This package is complete enough to
> hand to a machine shop and an assembly technician with no further design work.
> Everything needed to quote, cut, buy, wire, assemble, and accept the unit is in
> this folder.

| Field | Value |
|-------|-------|
| Assembly number | RWT-OB-001 |
| Revision | B |
| Release date | 2026-09-13 |
| Title | Focused-solar optical bench, in-vitro exposure test fixture |
| Overall envelope | 600 × 300 × 240 mm (L × W × H), excluding simulator |
| Mass (calculated) | 21.4 kg |
| Electrical | 24 VDC, 250 W PSU (209 W connected load), 120/230 VAC single phase input |
| Intended use | **In-vitro cell culture exposure only.** Not for use on, in, or near humans or animals. |
| Design authority | See `../../docs/ethics.md` for the safety gates this build must satisfy |

---

## 0. READ THIS FIRST — scope and safety boundary

This bench concentrates sunlight to **kilowatt-per-square-centimetre
irradiance**. At the design point it will ignite paper, cause immediate
full-thickness skin burns, and cause permanent retinal injury from scattered
light. The following are **build requirements**, not recommendations, and the unit
shall not be powered or exposed to sunlight until all are satisfied:

1. **Beam dump (RWT-107) installed** at S6 before any source is enabled. No
   operator line-of-sight past the dump at any point in the beam path.
2. **Enclosure rails and panels fitted** with the door interlock (§ electrical)
   proven to cut the 24 V bus and close the shutter within 100 ms.
3. **Shutter fail-closed** verified: loss of power must close the shutter.
4. **Eye protection** rated for 400–1100 nm at OD ≥ 5 worn by all personnel
   whenever the enclosure is open and a source is available.
5. **In-vitro only.** The sample station accepts a 35 mm culture dish. Any use
   involving a living subject is outside this design and expressly prohibited.

Full hazard analysis and required PPE: `../../docs/ethics.md`.

---

## 1. Document index

Everything in this package, in the order a builder uses it.

| # | Document | Purpose | Read when |
|---|----------|---------|-----------|
| 1 | `OPTICAL_DESIGN_BASIS.md` | Why every optical dimension is what it is; étendue limits; Rev B station table | Before quoting — explains the Rev A corrections |
| 2 | **this file** | Master release: datums, tolerance standard, materials, finishes, drawing index | First |
| 3 | `build_3d_blueprint.html` | **The 3D blueprint.** Interactive model: exploded views, section cuts, per-part dimensions, fastener callouts, 14-step build walkthrough | Continuously, alongside 5–9 |
| 4 | `detail_drawings.html` | **Per-part detail drawings.** One dimensioned third-angle sheet for each of the 18 custom parts, with sections, hole callouts, per-part notes and title blocks. Print to A3 | Quoting / machining / inspection |
| 5 | `custom_parts_schedule.csv` | Every machined part: material, stock, finish, tolerance class, qty | Quoting / machining |
| 6 | `purchase_specification.md` | Every bought item by required specification (vendor-neutral) | Procurement |
| 7 | `fastener_schedule.csv` | Every screw, pin, washer: size, length, grade, torque, location | Assembly |
| 8 | `electrical_package.md` | Loads, power budget, wiring, interlock logic, terminal table | Wiring |
| 9 | `assembly_manual.md` | 14 build steps with torques, alignment, per-step verification | Assembly |
| 10 | `inspection_qc.md` | Dimensional, electrical, optical, thermal acceptance records | Sign-off |
| 11 | `../cad/rwt_ob_001_master.scad` | Parametric master CAD; renders assembly or any single part | CAD / STL export |
| 12 | `../cad/export_parts.py` | Batch-exports every part to STL for printing or CAM | CAD / STL export |

The detail drawings, the parts schedule and the master CAD are three views of the
same geometry. If they ever disagree, **the parts schedule governs** — it is the
contractual document. Raise a non-conformance rather than machining to a drawing
you suspect is stale.

Supporting (pre-existing, still valid):
`../blueprint/WORKING_BLUEPRINT.md` (layout narrative),
`../blueprint/blueprint_sheet.html` (2D sheet, Rev A — see supersession below),
`../puzzle/PUZZLE_ASSEMBLY.md` (keyed-connector rationale),
`../../protocols/optical_alignment.md` (commissioning procedure).

### Supersession

`blueprint_sheet.html` and `blueprint_3d_technical.html` are **Rev A** and remain
valid for overall layout intent. Where they disagree with this package on the
**S3 and S4 optical station positions**, this package governs. The reason is
documented in `OPTICAL_DESIGN_BASIS.md` §2 and §6.

---

## 2. Datums and coordinate system

All dimensions in millimetres. Angles in degrees. Right-handed coordinates.

| Datum | Feature | Definition |
|-------|---------|------------|
| **A** | Breadboard **top face** | Primary. Z = 0 at this face. All heights measured up from A. |
| **B** | Breadboard **−X end face** | Secondary. X = 0 at this face. Station positions measured from B. |
| **C** | Breadboard **−Y side face** | Tertiary. Y = 0 at this face. Board is 300 wide, so beam CL is Y = 150. |

Beam centreline (CL) is the line **Y = 150.0, Z = 100.0** running in +X.

> **Note on Z:** the breadboard is 20 mm thick, so a part whose datum-A height is
> Z = 100 sits 120 mm above the bench surface the board rests on. The 3D
> blueprint displays both values.

Datum targets for inspection: three Ø4 H7 reamed holes in the breadboard at
(25, 25), (575, 25), (25, 275) establish A|B|C repeatably. Dowel-pin these
before any station is located — see `assembly_manual.md` step 1.

---

## 3. Tolerance and workmanship standard

### 3.1 General tolerances (apply unless a tighter value is stated on the part)

| Nominal dimension | Linear tolerance |
|-------------------|------------------|
| 0 – 6 mm | ±0.10 |
| over 6 – 30 mm | ±0.15 |
| over 30 – 120 mm | ±0.20 |
| over 120 – 400 mm | ±0.30 |
| over 400 – 1000 mm | ±0.50 |
| Angles | ±0.5° |
| Edge breaks | 0.3 × 45° all round unless noted |

### 3.2 Controlled features (tighter — these drive function)

| Feature | Part | Tolerance | Why |
|---------|------|-----------|-----|
| Beam CL height, assembled | Assembly | **100.0 ±0.5** to Datum A | Optical axis coincidence |
| Post bore Ø12.70 | RWT-102, 111, 112 | **H7 (+0.018/0)** | Slip fit on Ø12.7 post, no rock |
| Dish pocket Ø35.20 | RWT-108 | **H7 (+0.025/0)** | 35 mm dish locates without slop |
| Optical cell bore | RWT-111, 112 | **H8** on lens OD | Lens centring |
| Dowel holes Ø4.00 | Board, RWT-101, 103, 107 | **H7 (+0.012/0)** | Repeatable relocation |
| Panel cell pitch | RWT-101 | **20.00 ±0.05** cumulative | Heat uniformity ±10% |
| Light plate flatness | RWT-103 | **0.10 over 100** | Parallelism spec below |
| Plate parallelism, assembled | RWT-103 pair | **≤ 1.0°** to each other | Symmetric thermal enclosure |
| Fan bore Ø36.0 | RWT-106 | **+0.2/0** | Fan seat, no bypass leakage |
| Tapped hole perpendicularity | All | **0.1 over 10** | Fastener does not skew parts |

### 3.3 Workmanship

- No burrs, sharp edges, or swarf in any optical or airflow path.
- All tapped holes cleaned and thread-gauged before delivery.
- Optical surfaces: **do not touch.** Handle cells by the outer diameter only.
- All machined aluminium deburred and degreased before anodising.
- Absorptive coatings (RWT-107) applied **after** all machining and tapping.

---

## 4. Materials and finishes

| Code | Material | Spec | Used on |
|------|----------|------|---------|
| MAT-1 | Aluminium 6061-T6 | Plate/bar, mill finish stock | RWT-101, 102, 103, 105, 106, 108, 109, 110, 113, 115 |
| MAT-2 | Aluminium 6061-T6, **black anodised** | Type II, class 2, 15–25 µm, matt black | RWT-101, 107, 111, 112 |
| MAT-3 | Aluminium optical breadboard | 600×300×20, M6 on 25 grid, anodised | RWT-100 (purchased) |
| MAT-4 | Stainless steel A2 (304) | Fasteners, A2-70 | All SHCS / pins |
| MAT-5 | Borosilicate glass | Diffuser, 3 mm, 92% transmission | Purchased window, retained in RWT-103 / RWT-104 |
| MAT-6 | PTFE | Thermal isolator washers, 1 mm | RWT-101 mounting |
| MAT-7 | Absorptive optical black | Diffuse, ε ≥ 0.95, rated ≥ 5 kW/cm² transient | RWT-107 cavity |
| MAT-8 | Aluminium extrusion 20×20 | T-slot, anodised | RWT-114 enclosure rails |
| MAT-9 | Polycarbonate, 3 mm | Enclosure panels, **not** in beam path | RWT-116 panels |

### Finish notes

- **MAT-2 matt black anodise** is mandatory on every part with line-of-sight to
  the beam. Specular anodise creates uncontrolled stray reflections and will fail
  QC-SAF-02.
- **MAT-7** on the RWT-107 cavity only. Do not coat the fins — they need bare
  aluminium emissivity for radiative dumping.
- **MAT-6 PTFE washers** isolate the heat panel from the boom so that panel heat
  does not conduct into the optical posts and drift the alignment. Omitting these
  will cause a slow focus walk-off during long exposures.

---

## 5. Parts summary

Custom machined: **16 unique parts, 23 pieces**, plus 2 machined retainer rings
(RWT-111-R, RWT-112-R) carried on the fastener schedule as F-14/F-15. Full detail
in `custom_parts_schedule.csv`.

| PN | Name | Qty | Material |
|----|------|-----|----------|
| RWT-101 | Heat panel chassis, 4×4 cell | 1 | MAT-2 |
| RWT-102 | Heat panel boom arm | 1 | MAT-1 |
| RWT-103 | Light plate frame, **LH** (−Y) | 1 | MAT-1 |
| RWT-104 | Light plate frame, **RH** (+Y, carries fan bore) | 1 | MAT-1 |
| RWT-105 | Light plate riser bracket | 4 | MAT-1 |
| RWT-106 | Fan adapter ring | 1 | MAT-1 |
| RWT-107 | Beam dump body, 30° wedge cavity | 1 | MAT-2 + MAT-7 |
| RWT-108 | Dish holder insert, 3-lug bayonet | 1 | MAT-1 |
| RWT-109 | Rail corner bracket | 4 | MAT-1 |
| RWT-110 | Iris/shutter/ND stack plate | 1 | MAT-1 |
| RWT-111 | Fresnel flip cell, Ø68 | 1 | MAT-2 |
| RWT-112 | Aspheric condenser cell, Ø12 | 1 | MAT-2 |
| RWT-113 | Stage adapter plate | 1 | MAT-1 |
| RWT-115 | Interlock switch bracket | 2 | MAT-1 |
| RWT-117 | Dump support post block | 1 | MAT-1 |
| RWT-118 | Thermocouple mast | 1 | MAT-1 |

Purchased: **26 line items.** Full specification in `purchase_specification.md`.

Fasteners and hardware: **25 line items, 331 pieces** — 135 screws, 16 dowel
pins, 178 washers/nuts/T-nuts, 2 machined retainer rings. Full detail with
torque values and locations in `fastener_schedule.csv`.

---

## 6. The 3D blueprint

`build_3d_blueprint.html` is the primary build reference. Open it in any modern
browser — no install, no server, no account.

What it gives the builder:

| Control | What it does |
|---------|--------------|
| **Explode slider** | Continuous assembled → fully exploded, showing every interface |
| **Build step 1–14** | Walks the assembly manual; parts appear in build order, active part highlighted gold |
| **Part click** | Spec card: PN, material, finish, overall dims, tolerance class, mating fasteners, station |
| **Dimensions toggle** | 3D dimension lines with witness lines and values on the selected part |
| **Section slider** | Live clipping plane on X or Y — see inside the heat panel, dump cavity, and dish pocket |
| **Fasteners toggle** | Shows/hides all 118 fasteners in their true positions |
| **Datums toggle** | A/B/C datum planes, origin triad, and the 25 mm board grid |
| **Beam toggle** | Beam path with the Rev B focused and broad-field cones |
| **View buttons** | Orthographic FRONT / SIDE / TOP snaps matching the 2D sheet, plus ISO |
| **BOM panel** | Sortable parts list; clicking a row isolates and dimensions that part |

The model geometry, the BOM, and the dimension callouts are all generated from a
**single parts data table** inside the file, so they cannot drift out of sync with
each other.

---

## 7. How to build this — the short version

The long version, with torques and checks, is `assembly_manual.md`.

1. **Quote and order.** Send `custom_parts_schedule.csv` + the STLs from
   `../cad/export_parts.py` to the machine shop. Send
   `purchase_specification.md` to procurement. Lead time is driven by the solar
   simulator (PUR-001) — order it first.
2. **Receive and inspect.** Fill in `inspection_qc.md` §1 dimensional records
   before assembling anything. Reject out-of-tolerance controlled features.
3. **Assemble mechanically.** `assembly_manual.md` steps 1–10, following the 3D
   blueprint's build-step mode.
4. **Wire.** `electrical_package.md`. Prove the interlock **before** fitting any
   optics (step 11).
5. **Fit optics.** Steps 12–13. Matt-black everything in line of sight.
6. **Commission.** `../../protocols/optical_alignment.md`, then fill
   `inspection_qc.md` §4 optical records.
7. **Sign off.** Stage 2 is complete only when QC-OPT-01 records a measured
   FWHM ≤ 50 µm across three independent re-alignments.

---

## 8. What this package deliberately does *not* contain

Stated so nobody assumes coverage that is not there:

- **No structural analysis** of the enclosure under seismic or impact load. It is
  a light dust/stray-light enclosure, not a guard against mechanical failure.
- **No certified laser/optical safety classification.** The unit must be assessed
  in situ by the operating institution's safety officer before use.
- **No biological containment.** The sample station is not a biosafety cabinet.
  Cell handling happens elsewhere per `../../protocols/cell_exposure.md`.
- **No vendor part numbers.** Purchased items are specified by required
  performance so any equivalent may be used. Substitutions must be recorded in
  `inspection_qc.md` §0.

---

## 9. Revision history

| Rev | Date | Description |
|-----|------|-------------|
| B.1 | 2026-09-13 | **Per-part detail drawings issued** (`detail_drawings.html`, 18 sheets). Drafting the sheets exposed four dimensional errors, now corrected in the schedule, the master CAD and the 3D blueprint: (a) RWT-111 lens seat was sized to the Ø68 clear aperture instead of the Ø76 lens OD, leaving the lens nothing to sit on — seat is now Ø76.0 H8 with the Ø68 bore forming a 4 mm shoulder, cell OD 88, retainer M84×1.0; (b) RWT-110 had a Ø12.70 post bore in an 8 mm plate edge — a 20 × 20 pedestal boss now carries it; (c) RWT-104 fan bore was at local z 88, putting it 40 mm above station S5c — corrected to local z 48 (global Z 108); (d) RWT-118 had a vertical M6 hole with no foot to bolt through — integral 30 × 30 × 6 foot added. |
| B | 2026-09-13 | **Fabrication release.** Added datum scheme, tolerance standard, materials/finish spec, 15 custom parts with machining detail, 22-item purchase spec, 118-piece fastener schedule, electrical package with interlock logic, 14-step assembly manual with torques, QC acceptance records, buildable parametric CAD with per-part export, and interactive 3D fabrication blueprint. Corrected Rev A étendue violation and S4 working-distance error. |
| A | 2026-09-13 | Working blueprint from as-modelled bench. Layout intent only; not buildable. |
