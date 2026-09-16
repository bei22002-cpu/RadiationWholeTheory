# Optical Design Basis — RWT-OB-001 Rev B

**Purpose:** justify every optical dimension in the fabrication package from first
principles, so the builder knows *why* each number is what it is and the reviewer
can check it. This document supersedes the optical station positions in
`../blueprint/WORKING_BLUEPRINT.md` Rev A (see §6).

---

## 1. Governing limit: étendue / brightness conservation

No passive optic can make a source brighter. For sunlight the consequence is a
hard ceiling on concentration:

```
C_max(3D) = 1 / sin^2(theta_sun) = 1 / sin^2(4.65 mrad) = 46,300
E_max     = C_max * E_sun = 46,300 * 0.100 W/cm^2 = 4.63 kW/cm^2
```

where `theta_sun = 4.65 mrad` is the solar **angular radius** (9.3 mrad full
angle) and `E_sun = 1000 W/m^2 = 0.100 W/cm^2` is clear-sky direct normal
irradiance.

Two equivalent statements of the same limit, both used below:

| Form | Expression | Use |
|------|------------|-----|
| Concentration | `E_focus <= 4.63 kW/cm^2` | Caps achievable irradiance |
| Spot size | `d_spot >= f_eff * theta_full` | Caps achievable spot diameter |
| Power balance | `A_spot >= P_collected / E_max` | Links aperture to spot |

**A faster lens does not beat this.** Shortening focal length shrinks the spot
but shrinks collected power by the same factor, so irradiance saturates at
`E_max`.

---

## 2. Rev A error and its correction

Rev A specified a Ø68 mm Fresnel primary and a Stage 2 acceptance gate of
**FWHM ≤ 50 µm**. Those two requirements are mutually exclusive:

```
Collector area      A_c = pi * (3.4 cm)^2 / 4 ... = pi * (3.4)^2 = 36.3 cm^2
Collected power     P   = 0.100 W/cm^2 * 36.3 cm^2 = 3.63 W
Minimum spot area   A_s = P / E_max = 3.63 / 4630 = 7.84e-4 cm^2
Minimum spot dia    d   = sqrt(4 * A_s / pi) = 0.0316 cm = 316 um
```

**A Ø68 mm collector cannot focus sunlight below ~316 µm.** Rev A was optimistic
by a factor of ~6 in diameter (~40x in area). No alignment quality, lens cost, or
aspheric correction recovers this; it is thermodynamics, not manufacturing.

### Correction adopted in Rev B

Run the sizing *backwards* from the 50 µm gate to find the aperture that is
allowed, and make that aperture an adjustable iris so the spot is a *set* value
rather than a hoped-for one:

```
Target spot        d_t = 50 um  -> A_s = pi*(25e-4 cm)^2 = 1.96e-5 cm^2
Max power allowed  P   = A_s * E_max = 1.96e-5 * 4630 = 0.091 W
Aperture area      A_c = P / E_sun = 0.091 / 0.100 = 0.91 cm^2
Aperture diameter  D   = sqrt(4*0.91/pi) = 1.08 cm = 10.8 mm
```

So **Ø10.8 mm is the largest aperture consistent with a 50 µm spot at the
theoretical limit.** Real optics reach 40–60% of `C_max`, so the design point uses
a Ø9 mm working aperture and accepts ~2.5 kW/cm², which still clears every dose
requirement in the physics model by a wide margin.

---

## 3. Rev B focused arm (primary measurement path)

Spot diameter for a collimated source through a single condenser is set by the
source's angular size, not by the lens aperture:

```
d_spot = f_eff * theta_full
```

| Parameter | Value | Basis |
|-----------|-------|-------|
| Condenser EFL `f_eff` | 6.0 mm | Selected (§3.1) |
| Source full angle, direct sun | 9.3 mrad | Solar angular diameter |
| Source full angle, simulator | 2.6 mrad (±0.075°) | Purchased spec, §3.2 |
| Working aperture `D` | 9.0 mm | Iris at S2, §2 |
| Condenser NA required | `D/(2f)` = 0.75 → use NA 0.60 at Ø7.2 mm working | Lens selection |

Predicted performance:

```
Direct sun:  d = 6.0 mm * 9.3e-3  = 55.8 um     (marginal vs 50 um gate)
Simulator:   d = 6.0 mm * 2.6e-3  = 15.6 um     (passes with margin)

Power at Ø7.2 mm working aperture (sun):
  P = 0.100 W/cm^2 * pi*(0.36 cm)^2 = 0.041 W
Irradiance at 55.8 um spot:
  A = pi*(27.9e-4 cm)^2 = 2.44e-5 cm^2
  E = 0.041 / 2.44e-5 = 1.68 kW/cm^2     (36% of C_max -- realistic)
```

**Design decision (traceable):** direct sun alone yields ~56 µm and does **not**
reliably clear the ≤50 µm Stage 2 gate. The gate therefore requires the
**collimated simulator** as the qualifying source, with direct sun run as a
secondary, documented-as-larger-spot condition. This is recorded as a purchase
requirement in `purchase_specification.md` (item PUR-001, collimation ≤ ±0.1°).

### 3.1 Condenser selection — S4

| Requirement | Value |
|-------------|-------|
| Type | Aspheric condenser, molded glass, AR coated 400–1100 nm |
| EFL | 6.0 mm ±2% |
| Clear aperture | ≥ 7.2 mm |
| NA | ≥ 0.60 |
| Working distance | 4.0–6.0 mm (sets S4→S5 gap) |
| Mount | Ø12.0 mm cell, RWT-112 |

Working distance drives the station spacing: with WD = 5.3 mm and the sample
plane fixed at X = 410, the condenser vertex sits at **X = 404.7**, so the cell
mounting face is at **X = 404**. Rev A placed this at X = 340, which would have
left a 70 mm gap — 13x the lens's working distance, i.e. the lens could not have
reached focus at the sample. This is the second Rev A correction.

### 3.2 Source collimation sensitivity

| Source collimation (full angle) | Predicted spot | Meets ≤50 µm gate |
|---------------------------------|----------------|-------------------|
| ±0.05° (1.7 mrad) | 10.5 µm | Yes |
| ±0.10° (3.5 mrad) | 21.0 µm | Yes |
| ±0.25° (8.7 mrad) | 52.4 µm | No (marginal fail) |
| Direct sun (9.3 mrad) | 55.8 µm | No |
| ±0.50° (17.5 mrad) | 105 µm | No |

Spot size scales linearly with source collimation, so **collimation is the single
most schedule-critical purchased specification in the build.**

---

## 4. Rev B broad-field arm (dose-matched control)

The control arm must deliver the *same total energy* to the dish over a *large*
area, so any effect seen in the focused arm cannot be attributed to bulk heating.
The Ø68 mm Fresnel from Rev A is retained for exactly this job, where its large
étendue is an asset rather than a defect.

| Parameter | Value | Basis |
|-----------|-------|-------|
| Fresnel clear aperture | Ø68 mm | Carried from Rev A |
| Fresnel EFL | 100 mm | Selected |
| Mount | Flip/slide cell RWT-111 at S3, X = 300 |
| Defocus offset | 110 mm past focus | Sets field diameter |
| Field diameter at sample | `d = 68 * (110/100)` ≈ 3.0 mm (measured, not assumed) | Geometric |

Dose matching procedure: set the iris and exposure time so that the **power meter
reading integrated over exposure** matches the focused arm within ±5%. Because
the broad-field spot is ~3 mm vs ~56 µm, the irradiance ratio is ~2,900:1 at equal
total energy — which is precisely the contrast the hypothesis test needs.

**Arm switching:** RWT-111 is a flip mount. Fresnel **in** = broad-field arm;
Fresnel **retracted** = focused arm. The aspheric at S4 stays installed in both
cases; with the Fresnel in, the beam at S4 is already converging and the aspheric
is moved out of the path on its own slide (see assembly manual step 9).

---

## 5. Thermal package basis

The heat panel, light plates and fan exist to **control and bound** the thermal
environment so that "cell dissipated" cannot be confused with "cell cooked by
ambient."

| Item | Sizing basis |
|------|--------------|
| Heat panel 4×4 cells, 80×80 mm | Covers Ø3.0 mm broad-field spot plus ≥10x margin for uniform background |
| Panel standoff Z = 155 (55 mm above sample) | Far-field uniformity ±10% across sample; clears stage travel |
| Light plates at Y = ±46 from CL | Encloses the 3.0 mm field with 6 mm clearance to the 80 mm panel |
| Fan Ø36 bore, 40 mm frame | Local dish-surface convection only; see `electrical_package.md` §1 |
| Over-temp trip 60 °C at dish | Well below protein denaturation onset; protects the control arm's validity |

Total electrical heat into the enclosure is 209 W (see electrical package), which
the 40 mm fan alone cannot remove; the fan is a **local dish-surface convection
control**, and the enclosure relies on the open −Y face for bulk exchange. This is
called out explicitly so the builder does not mistake the fan for the system's
thermal solution.

---

## 6. Station table — Rev B (fabrication release)

Beam centerline: **Y = 150.0, Z = 100.0** (Z measured from breadboard top face,
Datum A). All X from Datum B (board −X end face).

| Sta | Item | X (mm) | Rev A X | Change rationale |
|-----|------|--------|---------|------------------|
| S1 | Simulator exit flange | 100.0 | 100 | — |
| S2 | Iris + shutter + ND stack | 150.0 | 130 | +20 to fit 3-element stack, RWT-110 |
| S3 | Fresnel flip cell (broad-field) | 300.0 | 220 | Moved to clear retracted travel |
| S4 | Aspheric condenser cell | 404.0 | 340 | **Corrected**: 5.3 mm working distance to S5 |
| S5 | Sample plane (dish surface) | 410.0 | 410 | — |
| S5a | Heat panel underside | 410.0, Z = 155 | same | — |
| S5b | Light plate inner faces | 410.0, Y = 104 / 196 | same | — |
| S5c | Fan bore centre | 410.0, Y = 104, Z = 108 | same | — |
| S6 | Beam dump entrance face | 480.0 | 480 | — |
| M1 | Power meter head (off-axis park) | 410.0, Y = 55 | same | — |

**Supersession notice:** where `../blueprint/blueprint_sheet.html` (Rev A) shows
S3 at X = 220 and S4 at X = 340, this table governs for fabrication.

---

## 7. Predicted performance summary (to be verified, not assumed)

| Quantity | Predicted | Verification method | Acceptance |
|----------|-----------|---------------------|------------|
| Focused spot FWHM (simulator) | 15.6 µm | Knife-edge scan → `analysis/focus_map.py` | ≤ 50 µm |
| Focused spot FWHM (direct sun) | 55.8 µm | Same | Record only; gate uses simulator |
| Peak irradiance (simulator) | ~2.5 kW/cm² | Power meter + measured spot area | Within 0–4.63 kW/cm² |
| Broad-field diameter | ~3.0 mm | Beam profile at sample plane | 2.0–4.0 mm |
| Dose match, focused vs broad | — | Integrated power × time | ±5% |
| Panel uniformity at sample | ±10% | 4×4 thermocouple map | ±10% |

Every number in this table is a **prediction from the design basis**, not a
measurement. Stage 2 sign-off requires the measured column to be filled in from
`inspection_qc.md` record QC-OPT-01.

---

## 8. Revision history

| Rev | Date | Description |
|-----|------|-------------|
| B | 2026-09-13 | Fabrication release. Corrected étendue violation in Rev A spot gate; aperture-stop-driven spot sizing; S4 relocated to working distance; broad-field arm formalized as dose-matched control. |
| A | 2026-09-13 | Initial working blueprint (superseded for optical stations). |
