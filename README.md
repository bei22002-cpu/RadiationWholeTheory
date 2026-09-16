# Radiation Whole Theory — Focused Solar Cell Testbed

Staged research scaffold to test whether **focused solar radiation “wholes”** dissipate targeted **cultured human cells** beyond ordinary photothermal/UV dose effects.

**In vitro only. No human subjects. No outdoor focusing toward people or animals.** See [docs/ethics.md](docs/ethics.md).

## Stages

| Stage | Contents |
|-------|----------|
| 0 | [docs/hypothesis.md](docs/hypothesis.md), [docs/glossary.md](docs/glossary.md), [docs/falsification.md](docs/falsification.md) |
| 1 | [models/solar_focus.py](models/solar_focus.py) — irradiance, fluence, UV, ΔT, go/no-go |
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

## 3D optical bench & working blueprint

- **Puzzle assemble (keyed parts):** [hardware/puzzle/puzzle_assembly.html](hardware/puzzle/puzzle_assembly.html)
- **Working cycle animation:** [hardware/working_animation.html](hardware/working_animation.html)
- Interactive visual 3D: [hardware/optical_bench_viewer.html](hardware/optical_bench_viewer.html)
- **Working blueprint (build sheet):** [hardware/blueprint/blueprint_sheet.html](hardware/blueprint/blueprint_sheet.html)
- **Technical 3D (Front & Side + part types):** [hardware/blueprint/blueprint_3d_technical.html](hardware/blueprint/blueprint_3d_technical.html)
- Design authority: [hardware/blueprint/WORKING_BLUEPRINT.md](hardware/blueprint/WORKING_BLUEPRINT.md)
- CAD: [hardware/optical_bench.scad](hardware/optical_bench.scad), [hardware/optical_bench.stl](hardware/optical_bench.stl) — see [hardware/README.md](hardware/README.md)

## Decisive experiment

Focused arm vs **dose-matched defocus** at equal total energy. If they match, the result supports ordinary dose, not a novel “whole.” Details in the preregistration.
