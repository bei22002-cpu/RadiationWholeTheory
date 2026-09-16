# Protocol: Optical Alignment and Focus Mapping

**Stage:** 2 (no cells)  
**Goal:** Form a stable micron-scale focus and record a calibrated irradiance map \(I(r)\).  
**Success metric:** Measured FWHM ≤ ~50 µm (ideally ≤ cell diameter), with repeatability across ≥ 3 alignments.

## Prerequisites

- Read [docs/ethics.md](../docs/ethics.md)
- Hardware present per [hardware/bill_of_materials.md](../hardware/bill_of_materials.md)
- Stage 1 model run for planned aperture / efficiency / exposure (`models/solar_focus.py`) with go/no-go documented

## Hazard controls

1. Eye protection on before energizing source.
2. Beam dump installed; never look into the optic train.
3. Start at lowest usable power (ND filters); raise only after coarse alignment.
4. Abort if dish/holder temperature rises uncontrollably or smoke/odor appears.

## Procedure

### A. Coarse alignment

1. Place empty optical-bottom dish or coverslip at the sample plane.
2. Energize simulator (or unlock solar path) at low power.
3. Center the primary collector on the beam; verify spot on a card **before** secondary optic if possible.
4. Insert secondary optic; bring a visible spot onto the sample plane using Z translation.

### B. Power calibration

1. With focus blocked or defocused onto the power-meter sensor per sensor aperture rules, record total power \(P\) at the sample conjugate (document geometry).
2. Note ND filter OD and source setting; do not change mid-map without re-calibration.
3. Log ambient temperature and dish temperature baseline.

### C. Focus size measurement

**Option 1 — Beam profiler**

1. Place profiler at sample plane (or equivalent conjugate); record 2D profile.
2. Fit or measure FWHM along major/minor axes; store raw frame under `data/raw/`.

**Option 2 — Knife-edge scan**

1. Translate a sharp opaque edge through the focus in ≤ 5 µm steps while logging power on a large-area sensor after the edge.
2. Save CSV: `position_um,power_w`.
3. Run `python analysis/focus_map.py --input data/raw/<file>.csv --method knifeedge`.

### D. Irradiance map

1. Convert total power + spatial profile to \(I(r)\) (W/cm²) using `analysis/focus_map.py`.
2. Record peak irradiance, FWHM, and geometric center.
3. Repeat alignment from a broken/rebuilt state twice more (n = 3 total). Mean FWHM and CV go in the Stage 2 report note.

### E. Dose-matched defocus preset (for Stage 3)

1. Defocus or insert a known beam expander so FWHM increases by a documented factor (e.g. 5–10×).
2. Adjust exposure time or ND so **total energy** \(E = P \cdot t\) matches the focused preset within ±10%.
3. Save both presets: `focused` and `defocus_dose_matched`.

## Data products

| File | Content |
|------|---------|
| `data/raw/focus_scan_*.csv` | Knife-edge or radial samples |
| `data/processed/focus_map_*.json` | Peak I, FWHM, power, metadata |
| Lab notebook entry | Alignment ID, operator, PPE check |

## Pass / fail

| Criterion | Pass |
|-----------|------|
| FWHM | ≤ 50 µm |
| Repeatability | CV of FWHM across 3 alignments ≤ 20% (or justify) |
| Calibration | Power meter + profile → \(I(r)\) with documented assumptions |
| Safety | No uncontrolled beam; dump verified |

Fail → iterate optics; do not proceed to Stage 3 cell exposure.
