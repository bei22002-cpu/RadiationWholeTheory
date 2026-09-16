# Radiation Whole Theory — Focused Solar Cell Testbed

Staged research scaffold to test whether **focused solar radiation “wholes”** dissipate targeted **cultured human cells** beyond ordinary photothermal/UV dose effects.

**In vitro only. No human subjects. No outdoor focusing toward people or animals.** See [docs/ethics.md](docs/ethics.md).

> ### Hazard notice — read before building anything here
>
> The bench in `hardware/` concentrates sunlight to the order of **1–2.5 kW/cm²**
> at the focus. At that irradiance the beam causes **instant, permanent retinal
> injury** from a stray specular reflection, and ignites most materials on
> contact. The design is only safe as an integrated whole: the enclosure, the
> series fail-safe interlock chain, the absorptive beam dump and the matt
> anodised finishes are **safety-critical parts, not finish options**.
>
> Do not build a subset. Do not substitute a polished finish for a matt one, omit
> the dump, or bypass the interlock chain — each of those individually makes the
> bench unsafe. Cell work additionally requires BSL-appropriate facilities and
> institutional approval. See [docs/ethics.md](docs/ethics.md) and
> `hardware/fabrication/electrical_package.md`.
>
> This repository documents a **test of a hypothesis, not a validated result.**
> Every performance number in it is a prediction awaiting measurement.

## Stages

| Stage | Contents |
|-------|----------|
| 0 | [docs/hypothesis.md](docs/hypothesis.md), [docs/glossary.md](docs/glossary.md), [docs/falsification.md](docs/falsification.md) |
| 1 | [models/solar_focus.py](models/solar_focus.py) — irradiance, fluence, UV, ΔT, go/no-go ([known limitation](#known-limitations)) |
| 2 | [hardware/bill_of_materials.md](hardware/bill_of_materials.md), [protocols/optical_alignment.md](protocols/optical_alignment.md), [analysis/focus_map.py](analysis/focus_map.py) |
| 3 | [protocols/cell_exposure.md](protocols/cell_exposure.md) |
| 4 | [preregistration.md](preregistration.md), [analysis/viability.py](analysis/viability.py) |

## Quick start (software)

```bash
# Stage 1 dose demo
python models/solar_focus.py

# Unit tests
python -m unittest tests.test_solar_focus -v

# Stage 2 example focus map
python analysis/focus_map.py --input data/raw/example_knifeedge.csv --method knifeedge --power-w 1.0

# Stage 4 example viability summary (synthetic CSV)
python analysis/viability.py --input data/raw/example_exposures.csv
```

## Optical bench — build authority (Rev B)

Rev B is the fabrication release and **governs every dimension**. Open the HTML
files over HTTP, not `file://`, since they load modules from a CDN:
`python -m http.server 8731`.

| Document | What it is |
|----------|------------|
| [fabrication/FABRICATION_PACKAGE.md](hardware/fabrication/FABRICATION_PACKAGE.md) | Master release: datums, tolerance standard, materials, document index |
| [fabrication/OPTICAL_DESIGN_BASIS.md](hardware/fabrication/OPTICAL_DESIGN_BASIS.md) | Why each optical dimension is what it is, including the étendue ceiling |
| [fabrication/detail_drawings.html](hardware/fabrication/detail_drawings.html) | 18 dimensioned third-angle detail sheets, one per part |
| [fabrication/build_3d_blueprint.html](hardware/fabrication/build_3d_blueprint.html) | Interactive 3D blueprint: exploded views, section cuts, 14-step build |
| [fabrication/assembly_manual.md](hardware/fabrication/assembly_manual.md) | 14 build steps with torques and per-step verification |
| [fabrication/electrical_package.md](hardware/fabrication/electrical_package.md) | Loads, wiring, fail-safe interlock logic, commissioning |
| [fabrication/inspection_qc.md](hardware/fabrication/inspection_qc.md) | Acceptance records and the non-conformance register |
| [cad/rwt_ob_001_master.scad](hardware/cad/rwt_ob_001_master.scad) | Parametric master CAD — assembly or any single part |

**Open item:** RWT-104 (light plate frame, RH) is released **ON HOLD** under
NCR-001 — its fan bore falls inside the diffuser window, so the two features
conflict geometrically. A design decision is required before that one part is
machined; the other 17 are releasable. See `inspection_qc.md` §7.

### Superseded (Rev A — layout intent only, not buildable)

[blueprint_sheet.html](hardware/blueprint/blueprint_sheet.html) ·
[blueprint_3d_technical.html](hardware/blueprint/blueprint_3d_technical.html) ·
[WORKING_BLUEPRINT.md](hardware/blueprint/WORKING_BLUEPRINT.md) ·
[puzzle_assembly.html](hardware/puzzle/puzzle_assembly.html) ·
[working_animation.html](hardware/working_animation.html) ·
[optical_bench_viewer.html](hardware/optical_bench_viewer.html)

Rev A specified a 50 µm spot from a Ø68 mm Fresnel, which violates étendue
conservation and is unachievable by any passive optic. Do not quote or build
from these.

## Decisive experiment

Focused arm vs **dose-matched defocus** at equal total energy. If they match, the result supports ordinary dose, not a novel “whole.” Details in the preregistration.

## Known limitations

**The Stage 1 dose model does not enforce étendue.**
`ConcentratorSpec.secondary_spot_fwhm_m` is a free parameter that defaults to
20 µm, so `models/solar_focus.py` will happily compute a dose for an optically
impossible configuration — the same class of error that Rev B corrected in the
hardware. Until a guard is added, cross-check any spot size against
`hardware/fabrication/OPTICAL_DESIGN_BASIS.md` §1: for a collector of diameter
`D` in direct sun, the spot cannot be smaller than roughly
`D / sqrt(46,300)`, and focal irradiance cannot exceed **4.63 kW/cm²**.
