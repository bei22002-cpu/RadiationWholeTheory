# Assembly Manual — RWT-OB-001 Rev B

Work through the steps in order. Open `build_3d_blueprint.html` alongside this
document and use its **Build step** mode — the step numbers here match the step
numbers there, and the active part is highlighted in the 3D view.

**Before starting:** complete the receiving inspection in `inspection_qc.md` §1.
Do not assemble out-of-tolerance controlled features; they will not come right
later.

---

## Tools required

| Tool | Spec | Used for |
|------|------|----------|
| Torque driver | 0.5–3.0 N·m, ±6% | M3 / M4 joints |
| Torque wrench | 3–15 N·m, ±4% | M5 / M6 / M8 joints |
| Hex bits | 2.5, 3, 4, 5, 6 mm | All SHCS |
| Dial indicator + magnetic base | 0.01 mm resolution | CL height, parallelism |
| Height gauge or depth micrometer | 0.01 mm, 0–150 mm | Z heights from Datum A |
| Vernier / digital caliper | 0.02 mm, 0–200 mm | General |
| Feeler gauges | 0.05–1.0 mm | Plate gap symmetry |
| Machinist's square | 100 mm, grade B | Squareness |
| Dowel pin punch + soft mallet | Brass or nylon face | F-16/17/18 press fits |
| Digital multimeter | With continuity and ≤ 0.1 Ω range | Bonding, wiring |
| Thread gauges | M3, M4, M6 | Verifying tapped holes |
| Alignment laser or autocollimator | Class 2 max | Optical axis setting |

PPE from `purchase_specification.md` §7 must be on hand before step 12.

---

## Torque reference

A2-70 stainless into tapped 6061-T6, dry, no thread locker:

| Size | Torque | Note |
|------|--------|------|
| M3 | **1.0 N·m** | Easy to strip — use a torque driver, not a hex key |
| M4 | **2.4 N·m** | |
| M5 | **4.5 N·m** | |
| M6 | **8.0 N·m** | Do not exceed into anodised board threads |
| M8 | **12.0 N·m** | Clamp screw (F-13) only |
| Retainer rings | **hand tight + 1/8 turn** | F-14/F-15 — **never** torque against glass |

Where a joint is thermally cycled (heat panel, light plates), apply removable
thread-locking compound. Where a joint is slotted for adjustment (RWT-105
risers), torque **only after** the adjustment is set and verified.

---

## Step 1 — Establish datums on the breadboard

1. Clean the breadboard (RWT-100) top face. Verify flatness ≤ 0.1 mm over 300 mm
   with the indicator.
2. Verify the M6 grid: 23 × 11 holes on 25.0 mm pitch, first hole 25 mm from each
   edge. Thread-gauge a sample of 10 holes.
3. Confirm the three Ø4.00 H7 datum-target holes at **(25, 25), (575, 25),
   (25, 275)** were reamed per PUR-008. If the supplier did not ream them, do it
   now — everything downstream locates from these.
4. Press 3 × F-16 dowel pins into the datum targets using the brass punch. Pins
   must stand 8 ±0.5 mm proud.
5. Mark Datum B (−X end face) and Datum C (−Y side face) with a permanent
   witness line.

**Verify before continuing:** grid pitch within ±0.1 mm cumulative over any
100 mm; datum pins square to Datum A within 0.1/10.
**Record:** QC-DIM-01.

---

## Step 2 — Enclosure rails

1. Fit 4 × RWT-109 corner brackets to the board corners. Locate each with an
   F-17 dowel **before** bolting, so the frame is square by construction.
2. Bolt to board with 2 × F-01 (M6 × 16) each, washers F-19 + F-20,
   **8.0 N·m**.
3. Assemble the 20 × 20 extrusion frame (PUR-025): 4 × 600, 4 × 300, 4 × 240 mm
   with corner connectors.
4. Attach the frame to RWT-109 with F-04 (M5 × 12) + F-24 T-nuts, **4.5 N·m**.
5. Bond the frame to the board with a 16 AWG strap — **scrape the anodise** under
   the lug (see `electrical_package.md` §4).

**Verify:** frame diagonals equal within 1.0 mm; uprights square to Datum A
within 0.5°. Do **not** fit panels or the door yet — they obstruct steps 3–10.

---

## Step 3 — Source station S1

1. Mount the solar simulator (PUR-001) so its exit aperture centre is at
   **X = 100, Y = 150, Z = 100 ±1.0** from datums A/B/C.
2. Use its own base if supplied; otherwise 2 × Ø12.7 posts (PUR-009, 100 mm) in
   post holders (PUR-010), F-01 to board, **8.0 N·m**.
3. Set Z with the height gauge, not by eye. Shim if needed.
4. Do **not** power the simulator yet.

**Verify:** exit aperture centre Z = 100 ±1.0 to Datum A.
**Record:** QC-DIM-02.

---

## Step 4 — Optical stack station S2

1. Mount RWT-110 on a Ø12.7 post (PUR-009, 50 mm) so the plate's upstream face
   sits at **X = 150** and the Ø50 bore centre is on the CL at **Z = 100 ±0.5**.
   The plate is **normal to the beam** — its 8 mm dimension runs along X.
   Dowel with 2 × F-17, bolt the post holder with F-01, **8.0 N·m**.
2. Fit the iris (PUR-004) into the Ø50 H8 central bore. Confirm it rotates freely
   through its full Ø1–25 mm range.
3. Fit the shutter (PUR-005) on **25 mm spacer standoffs** off the downstream
   face, into the M4 taps on the 66 mm PCD, with F-05 (M4 × 10), **2.4 N·m**.
4. Fit the ND holder on **50 mm standoffs** at the same PCD with F-05,
   **2.4 N·m**.
5. **Coaxiality check:** all three apertures must be coaxial to the beam CL
   within **0.2 mm TIR**. Check with the alignment laser through all three at
   minimum aperture.

**Verify:** coaxiality 0.2 TIR; iris full travel; shutter closes on power
removal (bench-test the solenoid before installation).
**Record:** QC-DIM-03.

---

## Step 5 — Sample stage station S5

1. Bolt the XY stage (PUR-012) to RWT-113 with 4 × F-06 (M4 × 12), **2.4 N·m**.
   **Check stage thread depth first** — bottoming the screw will damage the
   stage's bearing preload.
2. Dowel RWT-113 to the board with 2 × F-17; bolt with 4 × F-01, **8.0 N·m**.
   Stage travel centre at **X = 410, Y = 150**.
3. Fit RWT-108 dish holder into the RWT-113 3-lug bayonet. Rotate 40° to lock.
   Secure with 3 × F-12 (M3 × 16), **1.0 N·m**.
4. Set the dish seating surface to **Z = 100.0 ±0.3** with the height gauge,
   shimming under RWT-113 if required. This is the sample plane and it must
   coincide with the optical axis.
5. Insert a sacrificial 35 mm dish (PUR-021) and confirm it seats in the
   Ø35.20 H7 pocket with no rock and no force.

**Verify:** sample plane Z = 100.0 ±0.3; stage travel ≥ 13 mm both axes without
fouling; dish seats without slop.
**Record:** QC-DIM-04.

---

## Step 6 — Heat panel station S5a

1. Fit 16 emitters (PUR-018) into the RWT-101 cell recesses. Apply a thin film of
   non-silicone thermal paste to each cell floor.
2. Secure each with F-09 (M3 × 8), **1.0 N·m**, tightening in a **cross pattern**
   across the panel so the chassis does not bow. A bowed chassis fails the
   uniformity spec.
3. Wire emitters as 4 parallel quadrant groups per `electrical_package.md` §3.
   Label each group A–D at the tail.
4. Mount RWT-102 boom arm on a Ø12.7 post (PUR-009, 100 mm) in a post holder at
   **(X = 410, Y = 205)**. F-01 to board, **8.0 N·m**.
5. Attach RWT-101 to RWT-102 with 4 × F-08 (M4 × 20) **and 4 × F-22 PTFE isolator
   washers**, **2.4 N·m**.

> **F-22 is mandatory.** Without the PTFE isolators, panel heat conducts through
> the boom into the post and the optical axis drifts during long exposures. This
> produces a slow focus walk-off that looks exactly like a real biological
> time-dependence. Do not omit them.

6. Set panel underside to **Z = 155.0 ±0.5**, panel centred on
   (X = 410, Y = 150) within ±1.0 mm.

**Verify:** underside Z = 155.0 ±0.5; cell pitch 20.00 ±0.05 cumulative;
chassis flat (no bow) within 0.1 mm; all 4 groups read 1.67 A ±10% at 24 V when
tested individually later in step 11.
**Record:** QC-DIM-05.

---

## Step 7 — Light plates station S5b

1. Fit the borosilicate diffusers (PUR-007) into the RWT-103 (LH) and RWT-104
   (RH) pockets. Retain with clips and F-10 (M3 × 10), **1.0 N·m**.

> Do not overtighten F-10. Borosilicate will crack and you will be waiting on a
> replacement window.

2. Fit LED panels (PUR-019) behind each diffuser. Route leads out the top of each
   frame.
3. Bolt 2 × RWT-105 risers to each frame via the dovetail with F-07 (M4 × 16),
   **2.4 N·m**.
4. Place both assemblies on the board with F-03 (M6 × 25) through the **slotted**
   holes — **finger tight only for now.**
5. **Set the geometry**, then torque:
   - Inner faces at **Y = 104.0** (LH) and **Y = 196.0** (RH), i.e. ±46.0 from CL.
   - Gap symmetric about CL to **±2.0 mm** — check both sides with feeler gauges.
   - Plates parallel to each other within **1.0°** — measure with the indicator
     sweeping along each inner face.
6. Torque F-03 to **8.0 N·m** only after 5 is verified, then **re-check** — the
   plates move slightly as the slotted joints clamp.

**Verify:** inner faces Y = 104.0 / 196.0 ±1.0; parallelism ≤ 1.0°; gap symmetry
±2.0 mm; both plates clear the heat panel (80 mm wide, spans Y 110–190) with
≥ 6 mm each side.
**Record:** QC-DIM-06.

**Confirm RWT-103 and RWT-104 are not swapped.** They are handed, and only
RWT-104 has the Ø36 fan bore. If the bore is on the wrong side, stop and swap —
do not drill the other frame.

---

## Step 8 — Fan station S5c

1. Fit the 40 mm fan (PUR-020) into RWT-106 with 4 × F-11 (M3 × 12), **1.0 N·m**.
   Airflow direction **outward** (extracting from the enclosure).
2. Align the RWT-106 key notch with the **S5c keyway on RWT-104 only**, then
   bolt with 4 × F-11, **1.0 N·m**.
3. Confirm the bore centre is at **(X = 410, Y = 104, Z = 108)** and the impeller
   clears the beam CL — there must be no fan hardware within 15 mm of the CL.
4. Check for air bypass around the fan frame; the Ø36.0 +0.2/0 bore should leave
   no significant gap.

**Verify:** bore centre position ±1.0 mm; no fan structure within 15 mm of beam
CL; key notch engaged (it will not seat on RWT-103 — that is the design intent).
**Record:** QC-DIM-07.

---

## Step 9 — Fresnel flip cell station S3

1. Fit the Fresnel (PUR-003) into the RWT-111 Ø76.0 H8 seat, **grooved face
   toward the source**. The lens rests on the 4 mm shoulder formed by the Ø68
   clear-aperture bore.
2. Retain with RWT-111-R (F-14), **hand tight + 1/8 turn**. Never torque against
   the lens.
3. Mount RWT-111 on the flip mechanism (PUR-013), on a Ø12.7 post at **X = 300,
   Y = 150**, with lens centre at **Z = 100 ±0.5**.
4. Set both hard stops:
   - **IN** position: lens centred on CL within 0.5 mm (broad-field arm).
   - **OUT** position: lens fully clear, **no part within 40 mm of the CL**
     (focused arm).
5. Verify flip repeatability: 10 cycles, lens centre returns within **0.5 mm**.

**Verify:** IN centring ≤ 0.5 mm; OUT clearance ≥ 40 mm; repeatability ≤ 0.5 mm
over 10 cycles.
**Record:** QC-DIM-08.

---

## Step 10 — Beam dump station S6

1. Confirm the MAT-7 absorptive coating is present in the RWT-107 cavity and
   **absent from the fins** (the fins need bare-aluminium emissivity).
2. Press 2 × F-18 dowels into RWT-117, then seat RWT-107 on them and bolt with
   4 × F-02 (M6 × 20), **8.0 N·m**. The dowels take the shear so the bolts see
   tension only.
3. Fit the Ø25 pedestal post (PUR-011) into the RWT-117 Ø25.00 H7 bore. Clamp
   with F-13 (M8 × 30), **12.0 N·m**.
4. Dowel and bolt RWT-117 to the board with 4 × F-02, **8.0 N·m**. Dump entrance
   face at **X = 480**, aperture centre at **Y = 150, Z = 100 ±0.5**.
5. Fit the IL4 dump-present switch so that removing the dump opens the interlock.
6. **Line-of-sight check:** with your eye at every accessible position around the
   bench, confirm you cannot see into the dump cavity along the beam axis, and
   that no specular path exists from the cavity back out past the dump.

**Verify:** aperture centre Z = 100 ±0.5; Ø25 aperture concentric with CL within
1.0 mm; IL4 actuates; **zero operator line-of-sight past the dump.**
**Record:** QC-DIM-09, QC-SAF-01.

---

## Step 11 — Electrical: wire and prove the interlock

Complete all seven steps of `electrical_package.md` §6 now.

1. Mount the PSU (PUR-022), safety relay and PWM controller outside the beam
   enclosure.
2. Install E-stop (IL1), both door switches on RWT-115 (IL2, IL3), and confirm
   the dump switch (IL4) from step 10.
3. Fit RWT-118 thermocouple mast and 4 panel thermocouples + dish + ambient
   (PUR-016). Mast must clear the beam CL by ≥ 15 mm.
4. Wire TB1/TB2/TB3 per `electrical_package.md` §3. Use **16 AWG** for the two
   bus runs.
5. Bond everything; prove ≤ 0.1 Ω to PE at every metal part.
6. Run interlock tests **T1–T8**. **T7 (no auto-restart) must pass.**
7. Run the 30 min full-load soak with the enclosure open.

> **Stop gate:** do not fit the condenser lens (step 12) until T1–T8 all pass.
> Once the focused arm is live, a failed interlock is a burn injury.

**Record:** QC-ELE-01 through QC-ELE-05.

---

## Step 12 — Condenser cell station S4

**PPE from here on: OD ≥ 5 eyewear at 400–1100 nm whenever a source is
available.**

1. Fit the aspheric (PUR-002) into the RWT-112 Ø12.00 H8 seat. **Convex face
   toward the source** (collimated side).
2. Retain with RWT-112-R (F-15), **hand tight only**.
3. Mount RWT-112 on a Ø12.7 post at **Y = 150**, lens centre at **Z = 100 ±0.3**.
4. Set X so the lens's **measured** working distance lands on the sample plane at
   X = 410. Nominal cell mounting face **X = 404** for a 5.3 mm WD.

> If the delivered lens WD differs from 5.3 mm, move S4, not S5. Record the
> as-built X in QC-DIM-10. The sample plane is the fixed reference.

5. Confirm the cell's front bore chamfer does not shadow the 0.60 NA cone.
6. Verify the Fresnel (step 9) in its **OUT** position clears this cell.

**Verify:** lens centre Z = 100 ±0.3; as-built X recorded; no vignetting of the
NA 0.60 cone; both arm configurations mechanically clear.
**Record:** QC-DIM-10.

---

## Step 13 — Enclosure panels and stray-light seal

1. Fit the 5 opaque polycarbonate panels (PUR-025) to the extrusion.
   **Clear acrylic is not acceptable** — it transmits the hazard.
2. Fit the access door with hinges and latch; confirm IL2 actuates at
   2.0 ±0.5 mm of travel.
3. Leave the **−Y face open** as designed for bulk thermal exchange
   (`electrical_package.md` §1).
4. **Stray-light survey:** with the simulator at full output and the shutter open
   onto the dump, darken the room and inspect every seam, the fan bore, and the
   −Y opening for escaping light. Patch with matt blackout tape.
5. Re-run the line-of-sight check from step 10 with panels fitted.

**Verify:** no visible beam-path light escaping any seam; no operator
line-of-sight to the focus or into the dump; door interlock actuates.
**Record:** QC-SAF-02.

---

## Step 14 — Optical commissioning and sign-off

1. Run `../../protocols/optical_alignment.md` in full.
2. Focused arm: Fresnel **OUT**, iris set to Ø9.0 mm. Perform a knife-edge scan
   at the sample plane; process with `../../analysis/focus_map.py`.
3. Record measured FWHM. **Acceptance: ≤ 50 µm.** Predicted 15.6 µm with a
   ±0.10° simulator (`OPTICAL_DESIGN_BASIS.md` §3).
4. Repeat the **full alignment from scratch three times**, independently.
   Acceptance: FWHM CV ≤ 20% across the three.
5. Measure peak irradiance from meter power ÷ measured spot area. Sanity check:
   the result **must not exceed 4.63 kW/cm²**. A higher number means the spot or
   the power measurement is wrong, not that you beat thermodynamics.
6. Broad-field arm: Fresnel **IN**, condenser slid out. Measure field diameter at
   the sample plane. Acceptance: 2.0–4.0 mm.
7. Dose-match the two arms: adjust iris and exposure time until integrated
   power × time matches within ±5%.
8. Panel uniformity: 4-point thermocouple map at the sample plane.
   Acceptance ±10%.
9. Complete `inspection_qc.md` §4 and §5, and the final sign-off block.

**Stage 2 of the research program is complete only when step 14.3 and 14.4 both
pass.** If FWHM exceeds 50 µm, do not proceed to Stage 3 — diagnose against
`OPTICAL_DESIGN_BASIS.md` §3.2 (collimation is the usual cause) and re-test.

---

## Post-assembly: as-built record

Fill in and keep with the unit:

| Field | Value |
|-------|-------|
| Serial number | |
| Build completed (date) | |
| Built by | |
| Inspected by | |
| As-built S4 X position | |
| Measured FWHM, 3 runs | |
| Measured peak irradiance | |
| Substitutions from purchase spec | |
| Open deviations | |

---

## Revision history

| Rev | Date | Description |
|-----|------|-------------|
| B | 2026-09-13 | Fabrication release. 14 steps with torque values, per-step verification criteria and QC record references, dowel-first datum strategy, interlock stop-gate before focused arm, PTFE isolator and handed-plate warnings, étendue sanity check on measured irradiance. |
