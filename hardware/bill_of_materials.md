# Optical Bench Bill of Materials

Stage 2 hardware for forming and measuring a cell-scale solar (or solar-simulator) focus. No biological samples on this bench until Stage 3 protocols and approvals are complete.

## Preferred source

| Item | Spec / notes | Qty |
|------|----------------|-----|
| Solar simulator | Class AAA preferred; AM1.5G; collimated output usable with concentrator | 1 |
| Neutral density filters | Calibrated set for power control | 1 set |
| Mechanical shutter / beam stop | Opaque, timed exposures | 1 |

Outdoor sun + tracker is acceptable only with enclosed beam path, dump, and PPE; simulator is preferred for repeatability and safety.

## Collection and focusing

| Item | Spec / notes | Qty |
|------|----------------|-----|
| Primary collector | Fresnel lens or refractive singlet; clear aperture ≥ 50 mm recommended | 1 |
| Secondary optic | Microscope objective or high-NA lens to reduce spot toward ≤ 50 µm FWHM | 1 |
| Lens mounts / cage system | Kinematic, compatible with optic diameters | as needed |
| Fold mirrors (if needed) | Protected aluminum or dielectric; beam-height control | 1–2 |

## Metrology

| Item | Spec / notes | Qty |
|------|----------------|-----|
| Optical power meter + sensor | Spectral response covering UV–NIR of source; calibrated | 1 |
| Beam profiler or scanning knife-edge | Resolve ≤ 10 µm features at focus | 1 |
| IR camera or contact thermocouple | Dish / coverslip temperature monitoring | 1 |
| Calibrated translation stage | µm-resolution XY (and Z for focus) | 1 |

## Sample interface (empty dish for Stage 2)

| Item | Spec / notes | Qty |
|------|----------------|-----|
| Optical-bottom dish or coverslip holder | Same geometry as Stage 3 cell dishes | several |
| Uniform heat / IR panel | Flat panel with equal-cell emitters over sample for spatially even irradiance (dose-matched broad field) | 1 |
| Side light plates | Pair of thin luminous plates flanking the target to encase heat from the radiation field | 1 pair |
| Opening fan | Compact axial fan in the side opening of the light-plate enclosure | 1 |
| Beam dump | High-absorbance, non-reflective dump beyond sample plane | 1 |
| Enclosure / blackout panels | Control stray light and access | 1 |

## Safety PPE and controls

| Item | Spec / notes | Qty |
|------|----------------|-----|
| Eye protection | Rated for simulator / concentrated solar spectrum | per operator |
| Interlock or cover for beam path | Prevent accidental exposure | 1 |
| Warning labels | Concentrated light hazard | as needed |

## Consumables / software

| Item | Spec / notes | Qty |
|------|----------------|-----|
| Data logging PC | Runs `analysis/focus_map.py` | 1 |
| Notebook / CSV templates | Under `data/raw/` | — |

## Approximate cost bands (planning)

- Simulator-based bench: typically thousands of USD depending on Class AAA vs LED approx sources.
- Profiler + power meter: often the largest metrology cost after the simulator.
- Start with knife-edge scan + power meter if a 2D profiler is unavailable; document resolution limits.

## Acceptance for Stage 2 complete

Measured focal FWHM ≤ ~50 µm, calibrated irradiance map \(I(r)\), and repeatability across ≥ 3 alignments logged under `data/raw/`.
