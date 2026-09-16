# Inspection & Acceptance Records — RWT-OB-001 Rev B

Print this document and fill it in as the build proceeds. A unit is **not
accepted** until every record below is complete and signed, with every
non-conformance either corrected or formally dispositioned in §6.

| Field | Value |
|-------|-------|
| Assembly | RWT-OB-001 Rev B |
| Serial number | |
| Build start date | |
| Build complete date | |
| Inspector | |

**Measurement equipment used** (record so results are traceable):

| Instrument | ID / serial | Calibration due |
|------------|-------------|-----------------|
| Caliper | | |
| Height gauge | | |
| Dial indicator | | |
| Torque driver (0.5–3 N·m) | | |
| Torque wrench (3–15 N·m) | | |
| Multimeter | | |
| Power meter (PUR-014) | | |
| Thermocouple logger (PUR-017) | | |

---

## §0 — Substitution register

Every purchased item that differs from `purchase_specification.md` must be
recorded here **with the parameter that was traded**, because some substitutions
invalidate the acceptance gates.

| PUR item | Specified | Supplied | Parameter traded | Effect on acceptance | Approved by |
|----------|-----------|----------|------------------|----------------------|-------------|
| | | | | | |
| | | | | | |
| | | | | | |

> **Critical:** if PUR-001 (simulator) is supplied with collimation worse than
> ±0.10°, the ≤ 50 µm gate in QC-OPT-01 will likely fail and **the
> preregistration must be amended before any biological work**. See
> `OPTICAL_DESIGN_BASIS.md` §3.2. Do not quietly relax the gate.

---

## §1 — Receiving inspection, custom parts

Check controlled features only (general tolerances are the shop's
responsibility). Reject rather than rework any controlled feature.

| Record | Part | Feature | Spec | Measured | P/F | Init |
|--------|------|---------|------|----------|-----|------|
| QC-RCV-01 | RWT-101 | Cell pitch, cumulative | 20.00 ±0.05 | | | |
| QC-RCV-02 | RWT-101 | Chassis flatness | ≤ 0.10 / 80 | | | |
| QC-RCV-03 | RWT-101 | Dowel holes Ø4.00 | H7 (+0.012/0) | | | |
| QC-RCV-04 | RWT-102 | Post bore Ø12.70 | H7 (+0.018/0) | | | |
| QC-RCV-05 | RWT-102 | Bore perpendicularity | 0.1 / 10 | | | |
| QC-RCV-06 | RWT-103 | Flatness, inner face | ≤ 0.10 / 100 | | | |
| QC-RCV-07 | RWT-103 | **No fan bore present** | LH part | | | |
| QC-RCV-08 | RWT-104 | Flatness, inner face | ≤ 0.10 / 100 | | | |
| QC-RCV-09 | RWT-104 | Fan bore Ø36.0 | +0.2 / 0 | | | |
| QC-RCV-10 | RWT-104 | Fan bore centre height | Z = 108 ±0.3 | | | |
| QC-RCV-11 | RWT-105 ×4 | Dovetail female | 20.2 / 8.1 | | | |
| QC-RCV-12 | RWT-106 | Bore Ø36.0, concentricity | +0.2/0, 0.1 TIR | | | |
| QC-RCV-13 | RWT-106 | S5c key notch | 4.0 × 2.0 present | | | |
| QC-RCV-14 | RWT-107 | Cavity coating | MAT-7 present, ε ≥ 0.95 | | | |
| QC-RCV-15 | RWT-107 | **Fins uncoated** | Bare aluminium | | | |
| QC-RCV-16 | RWT-107 | Wedge included angle | 30.0° ±0.5 | | | |
| QC-RCV-17 | RWT-108 | Dish pocket Ø35.20 | H7 (+0.025/0) | | | |
| QC-RCV-18 | RWT-108 | 3-lug bayonet | 120° ±0.5 spacing | | | |
| QC-RCV-19 | RWT-110 | Central bore Ø50.0 | H8 | | | |
| QC-RCV-20 | RWT-110 | 6 × M4 standoff taps, PCD | 66.0 ±0.1 | | | |
| QC-RCV-21 | RWT-111 | Lens seat Ø76.0 (to lens OD) | H8 | | | |
| QC-RCV-21b | RWT-111 | Clear aperture bore Ø68.0 | +0.3/0 | | | |
| QC-RCV-22 | RWT-112 | Lens seat Ø12.00 | H8 | | | |
| QC-RCV-23 | RWT-112 | Front chamfer clears NA 0.60 | Visual / gauge | | | |
| QC-RCV-24 | RWT-113 | Bayonet concentric to stage centre | ≤ 0.2 | | | |
| QC-RCV-25 | RWT-117 | Post bore Ø25.00 | H7 | | | |
| QC-RCV-26 | All MAT-2 | Anodise is **matt**, not specular | Visual | | | |
| QC-RCV-27 | All | Tapped holes thread-gauged, no burrs | Visual / gauge | | | |

---

## §2 — Dimensional records, assembled

From `assembly_manual.md`. All Z from Datum A (board top face).

| Record | Step | Feature | Spec | Measured | P/F | Init |
|--------|------|---------|------|----------|-----|------|
| QC-DIM-01 | 1 | Board flatness | ≤ 0.1 / 300 | | | |
| QC-DIM-01b | 1 | Grid pitch cumulative | ±0.1 / 100 | | | |
| QC-DIM-01c | 1 | Datum pins square to A | 0.1 / 10 | | | |
| QC-DIM-02 | 3 | S1 exit aperture centre Z | 100 ±1.0 | | | |
| QC-DIM-03 | 4 | S2 three-aperture coaxiality | ≤ 0.2 TIR | | | |
| QC-DIM-03b | 4 | Iris range | Ø1.0–25.0 free | | | |
| QC-DIM-04 | 5 | **Sample plane Z** | **100.0 ±0.3** | | | |
| QC-DIM-04b | 5 | Stage travel, both axes | ≥ 13 mm, no foul | | | |
| QC-DIM-04c | 5 | Dish seats, no rock | Pass/fail | | | |
| QC-DIM-05 | 6 | Panel underside Z | 155.0 ±0.5 | | | |
| QC-DIM-05b | 6 | Panel centre X, Y | 410, 150 ±1.0 | | | |
| QC-DIM-05c | 6 | **F-22 PTFE isolators fitted** | 4 off, confirmed | | | |
| QC-DIM-06 | 7 | Plate inner face Y, LH | 104.0 ±1.0 | | | |
| QC-DIM-06b | 7 | Plate inner face Y, RH | 196.0 ±1.0 | | | |
| QC-DIM-06c | 7 | **Plate parallelism** | **≤ 1.0°** | | | |
| QC-DIM-06d | 7 | Gap symmetry about CL | ±2.0 | | | |
| QC-DIM-06e | 7 | Plate-to-panel clearance | ≥ 6.0 each side | | | |
| QC-DIM-07 | 8 | Fan bore centre X,Y,Z | 410, 104, 108 ±1.0 | | | |
| QC-DIM-07b | 8 | Fan structure clear of CL | ≥ 15 mm | | | |
| QC-DIM-08 | 9 | Fresnel IN, centring on CL | ≤ 0.5 | | | |
| QC-DIM-08b | 9 | Fresnel OUT, clearance to CL | ≥ 40 mm | | | |
| QC-DIM-08c | 9 | Flip repeatability, 10 cycles | ≤ 0.5 | | | |
| QC-DIM-09 | 10 | Dump aperture centre Z | 100 ±0.5 | | | |
| QC-DIM-09b | 10 | Dump aperture concentric to CL | ≤ 1.0 | | | |
| QC-DIM-10 | 12 | Condenser lens centre Z | 100 ±0.3 | | | |
| QC-DIM-10b | 12 | **As-built S4 X position** | record actual | | | |
| QC-DIM-10c | 12 | Measured lens working distance | record actual | | | |
| QC-DIM-10d | 12 | No vignetting of NA 0.60 cone | Visual | | | |

**Torque audit** — spot-check 10% of joints with the torque driver set to the
specified value; the joint must not move.

| Size | Joints checked | Moved? | Init |
|------|----------------|--------|------|
| M3 | | | |
| M4 | | | |
| M6 | | | |

---

## §3 — Electrical records

| Record | Test | Spec | Measured | P/F | Init |
|--------|------|------|----------|-----|------|
| QC-ELE-01 | PE to breadboard | ≤ 0.1 Ω | | | |
| QC-ELE-01b | PE to enclosure frame | ≤ 0.1 Ω | | | |
| QC-ELE-01c | PE to light plate frames | ≤ 0.1 Ω | | | |
| QC-ELE-01d | PE to heat panel chassis | ≤ 0.1 Ω | | | |
| QC-ELE-01e | Bus-to-PE insulation | > 10 MΩ | | | |
| QC-ELE-02 | PSU output, no load | 24.0 ±0.2 V | | | |
| QC-ELE-02b | Emitter group A current | 1.67 A ±10% | | | |
| QC-ELE-02c | Emitter group B current | 1.67 A ±10% | | | |
| QC-ELE-02d | Emitter group C current | 1.67 A ±10% | | | |
| QC-ELE-02e | Emitter group D current | 1.67 A ±10% | | | |
| QC-ELE-02f | Total load current, 100% duty | 8.94 A ±10% | | | |
| QC-ELE-02g | PSU output at full load | 24.0 ±0.5 V | | | |
| QC-ELE-02h | Bus conductor is 16 AWG | Confirmed | | | |
| QC-ELE-04 | Fan tach reading | within spec rpm | | | |
| QC-ELE-05 | 30 min full-load soak, max part temp | no part over rating | | | |
| QC-ELE-05b | Soak: PSU case temp | within spec | | | |

### QC-ELE-03 — Interlock proving (all eight must pass)

| Test | Action | Pass criterion | Measured response | P/F | Init |
|------|--------|----------------|-------------------|-----|------|
| T1 | E-stop pressed | Shutter closed, bus dead ≤ 100 ms | | | |
| T2 | Front door opened | Same | | | |
| T3 | −Y access opened | Same | | | |
| T4 | Beam dump removed | Same | | | |
| T5 | Dish heated > 60 °C | Same | | | |
| T6 | One interlock wire disconnected | Same (fails safe) | | | |
| T7 | E-stop released, **no** reset pressed | **Bus stays dead — no auto-restart** | | | |
| T8 | Reset pressed with door open | Bus stays dead | | | |

> **T7 is the test most often failed and the most dangerous to pass over.** An
> auto-restarting interlock means the beam can come back on while someone has
> their hands in the enclosure. If T7 fails, the wiring is wrong — fix it, do not
> proceed.

**Stop gate:** steps 12–14 of the assembly manual shall not begin until T1–T8
are all signed as passed.

Signed (interlock proven): ______________________ Date: ____________

---

## §4 — Optical acceptance

### QC-OPT-01 — Focused arm spot size (**Stage 2 gate**)

Configuration: Fresnel **OUT**, iris Ø9.0 mm, simulator at 1.0 sun.
Method: knife-edge scan at the sample plane → `../../analysis/focus_map.py`.

| Run | Alignment from scratch | Measured FWHM (µm) | Peak irradiance (kW/cm²) | Date | Init |
|-----|------------------------|--------------------|--------------------------|------|------|
| 1 | Yes | | | | |
| 2 | Yes | | | | |
| 3 | Yes | | | | |

```
Mean FWHM        = ____________ um
Std deviation    = ____________ um
CV = sd/mean     = ____________ %

ACCEPTANCE:  mean FWHM <= 50 um            PASS / FAIL
             CV <= 20% across three runs   PASS / FAIL
```

**Sanity check on irradiance:** the measured peak irradiance **must be
≤ 4.63 kW/cm²**. A value above this is physically impossible for concentrated
sunlight and means the spot area or the power reading is in error. Do not record
a super-limit value as a result — find the measurement fault.

| Check | Value | P/F |
|-------|-------|-----|
| Peak irradiance ≤ 4.63 kW/cm² | | |

### QC-OPT-02 — Broad-field arm

Configuration: Fresnel **IN**, condenser slid out.

| Measurement | Spec | Measured | P/F | Init |
|-------------|------|----------|-----|------|
| Field diameter at sample plane | 2.0–4.0 mm | | | |
| Field uniformity across central 2 mm | ±15% | | | |
| Total power at sample | record | | | |

### QC-OPT-03 — Dose match between arms

| Measurement | Spec | Measured | P/F | Init |
|-------------|------|----------|-----|------|
| Focused arm integrated energy (J) | record | | | |
| Broad-field integrated energy (J) | record | | | |
| **Match** | **within ±5%** | | | |
| Resulting irradiance ratio | record (expect ~10³) | | | |

The dose match is what makes the control arm valid. If the arms cannot be matched
within ±5%, the experiment cannot distinguish a focal effect from bulk heating.

---

## §5 — Thermal acceptance

### QC-THM-01 — Heat panel uniformity

4 thermocouples on RWT-118 at the sample plane, panel at 100% duty, 15 min
settle.

| TC position | Temp (°C) | Deviation from mean |
|-------------|-----------|---------------------|
| A quadrant | | |
| B quadrant | | |
| C quadrant | | |
| D quadrant | | |

```
Mean = ________ C      Max deviation = ________ %
ACCEPTANCE: +/-10%                      PASS / FAIL
```

A corner-localised deviation indicates a failed emitter quadrant — see
`electrical_package.md` §3 group mapping.

| Record | Test | Spec | Measured | P/F | Init |
|--------|------|------|----------|-----|------|
| QC-THM-02 | Dish temp rise, panel 100%, 15 min | record, < 60 °C | | | |
| QC-THM-03 | Over-temp trip actuates | at 60 °C ±3 | | | |
| QC-THM-04 | Alignment drift over 30 min at 100% duty | spot centre ≤ 20 µm | | | |

QC-THM-04 verifies the F-22 PTFE isolators are doing their job. Significant
drift means the panel is conducting heat into the optical posts.

---

## §6 — Safety acceptance

| Record | Test | Spec | Result | P/F | Init |
|--------|------|------|--------|-----|------|
| QC-SAF-01 | Operator line-of-sight past dump | **Zero, from all positions** | | | |
| QC-SAF-02 | Stray-light survey, all seams | No visible escape | | | |
| QC-SAF-03 | Enclosure panels opaque (not clear acrylic) | Confirmed | | | |
| QC-SAF-04 | Shutter fail-closed on power loss | Closes ≤ 20 ms | | | |
| QC-SAF-05 | OD ≥ 5 eyewear available, one per operator | Confirmed | | | |
| QC-SAF-06 | Hazard labelling fitted at enclosure | Confirmed | | | |
| QC-SAF-07 | `docs/ethics.md` safety gates reviewed and signed | Confirmed | | | |
| QC-SAF-08 | In-vitro-only restriction understood and posted | Confirmed | | | |

---

## §7 — Non-conformance register

Any failed record above gets an entry. A unit may be accepted with open
non-conformances **only** if none of them affect a gate marked critical
(QC-OPT-01, QC-ELE-03 T1–T8, QC-SAF-01 through QC-SAF-04).

| NCR | Record ref | Description | Disposition (rework / use-as-is / reject) | Rationale | Approved by | Date |
|-----|------------|-------------|-------------------------------------------|-----------|-------------|------|
| 001 | QC-RCV-10 | **OPEN — RWT-104 released ON HOLD.** The Ø36.0 fan bore at local z 48 (station S5c, Z 108) falls inside the 76 × 82 diffuser window, so it lands in open air rather than solid material. The diffuser window and the fan both want the sample height and cannot share it. Raised while drafting `detail_drawings.html`. | **Pending design decision — do not machine RWT-104** | Geometric interference, not a tolerance issue. See options below. | | |
| 002 | | | | | | |
| 003 | | | | | | |

### NCR-001 — resolution options

None of these can be chosen by inspection; it is a design decision with
different cost and schedule consequences.

| Option | Change | Consequence |
|--------|--------|-------------|
| A | Move the fan off the light plate onto the enclosure +Y panel | Cleanest thermally (extraction belongs high and outboard). RWT-103 and RWT-104 become identical, so the handed pair and the S5c key collapse to one part. Station S5c moves to the panel; RWT-106 mates to sheet metal instead of the frame. |
| B | Grow the RH frame to 100 × 140 and put the fan above the window | Keeps the fan on the light plate and keeps the handed pair. Window stays 76 × 56 centred on the sample at Z 100; fan moves to roughly Z 154. Requires an enclosure height check and a new riser height. |
| C | Shrink the RH diffuser window and accept asymmetric plates | Smallest drawing change, worst physics: the two light plates would no longer present matching emissive areas to the sample, which undermines the symmetry the dose-matched control arm depends on. Not recommended. |

Whichever is chosen, it must be carried through the station table in
`OPTICAL_DESIGN_BASIS.md`, `custom_parts_schedule.csv`, the master CAD,
`build_3d_blueprint.html`, `detail_drawings.html`, assembly step 8 and QC-RCV-10.

---

## §8 — Final acceptance sign-off

```
Mechanical assembly complete per assembly_manual.md steps 1-10

    Signed ______________________________  Date ______________

Electrical complete, interlock proven (QC-ELE-03 T1-T8 all pass)

    Signed ______________________________  Date ______________

Optical commissioning complete (QC-OPT-01 mean FWHM <= 50 um, CV <= 20%)

    Signed ______________________________  Date ______________

Safety acceptance complete (QC-SAF-01 .. 08)

    Signed ______________________________  Date ______________

Stage 2 of the research program is hereby complete and the unit is
released for Stage 3 in-vitro work per protocols/cell_exposure.md.

    Authorised by ________________________  Date ______________
```

> If the optical sign-off cannot be given — i.e. measured FWHM exceeds 50 µm —
> the unit is **not** released for Stage 3. Diagnose per
> `OPTICAL_DESIGN_BASIS.md` §3.2 (source collimation is the usual cause), or
> amend the preregistration to reflect the achievable spot size before
> proceeding. Do not carry an unmet gate forward silently.

---

## Revision history

| Rev | Date | Description |
|-----|------|-------------|
| B | 2026-09-13 | Fabrication release. 27 receiving records, 30 assembled dimensional records, full electrical and 8-test interlock proving, optical/thermal/safety acceptance with étendue sanity check, NCR register and staged sign-off. |
