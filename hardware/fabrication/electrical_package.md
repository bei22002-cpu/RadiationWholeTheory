# Electrical Package — RWT-OB-001 Rev B

**Scope:** 24 VDC control and load wiring for the thermal package, shutter, fan,
and the safety interlock chain. AC mains terminates at the PSU (PUR-022) and
goes no further into the fixture.

> **Qualification requirement:** mains-side wiring shall be done by a person
> competent to do so under local regulations. The 24 V side is documented here in
> full and may be built by the assembly technician.

---

## 1. Power budget

| Ref | Load | Voltage | Current (A) | Power (W) | Duty |
|-----|------|---------|-------------|-----------|------|
| L1 | IR emitters, 16 × 10 W (PUR-018) | 24 VDC | 6.67 | 160.0 | PWM 0–100% |
| L2 | LED light panel, −Y (PUR-019) | 24 VDC | 0.75 | 18.0 | Dimmed 0–100% |
| L3 | LED light panel, +Y (PUR-019) | 24 VDC | 0.75 | 18.0 | Dimmed 0–100% |
| L4 | Axial fan (PUR-020) | 24 VDC | 0.10 | 2.4 | Continuous |
| L5 | Shutter solenoid (PUR-005) | 12 VDC via regulator | 0.42 | 5.0 | Intermittent |
| L6 | Safety relay coil (PUR-023) | 24 VDC | 0.05 | 1.2 | Continuous |
| L7 | Instrumentation (logger, controller) | 24 VDC | 0.20 | 4.8 | Continuous |
| | **Total connected** | | **8.94** | **209.4** | |

```
PSU rating           250 W  @ 24 VDC (10.42 A)
Peak load            209.4 W (8.94 A)
Utilisation          84% of rated power, 86% of rated current
Headroom             40.6 W
```

**Verdict: acceptable.** 84% is within a quality supply's continuous rating, but
it leaves no room for growth. If any emitter is uprated above 10 W, or a second
fan is added, **move to a 350 W supply** — do not run the 250 W unit above 90%.

### Thermal consequence of this load

209 W dissipated inside a 600 × 300 × 240 mm enclosure is a real heat problem.
The 40 mm fan moves ~8 CFM, which at a 10 °C rise removes on the order of
**~4 W** — about 2% of the load. Stated plainly so nobody misreads the design:

> **The fan is a local convection control at the dish surface, not the
> enclosure's thermal solution.** Bulk heat rejection relies on the open −Y face
> and on limiting emitter duty cycle. Sustained 100% panel duty with the
> enclosure sealed will overheat and will trip the 60 °C cutout. If long-duration
> full-power operation is required, add forced enclosure ventilation — that is
> outside this revision's scope.

---

## 2. Safety interlock logic

This is the part of the electrical package that must be correct. Everything else
is convenience; this prevents injury.

### Required behaviour

```
POWER ENABLE = PSU_OK  AND  ESTOP_CLOSED  AND  DOOR1_CLOSED  AND  DOOR2_CLOSED
                       AND  DUMP_PRESENT  AND  OVERTEMP_OK   AND  RESET_LATCHED

If POWER ENABLE goes false:
    1. Shutter power removed  -> shutter closes (fail-closed, PUR-005)   <= 20 ms
    2. 24 V load bus opened   -> emitters, LED panels off                <= 100 ms
    3. Fan remains powered from the un-switched bus  (purge residual heat)
    4. Safety relay latches OFF; requires deliberate manual RESET
```

### Chain elements

| Ref | Device | Type | Function | Failure mode |
|-----|--------|------|----------|--------------|
| IL1 | E-stop (PUR-023) | NC, latching, 2-pole | Operator abort | Open = safe |
| IL2 | Door switch, front | NC plunger, on RWT-115 | Enclosure open detection | Open = safe |
| IL3 | Door switch, −Y access | NC plunger, on RWT-115 | Second opening | Open = safe |
| IL4 | Dump-present switch | NC plunger at S6 | Proves RWT-107 fitted | Open = safe |
| IL5 | Over-temp alarm (PUR-017) | Relay contact, NC below trip | Dish > 60 °C | Open = safe |
| IL6 | Safety relay (PUR-023) | Dual-channel, forced-guided | Logic + latch | De-energise = safe |

**Every element is normally-closed and series-wired.** A broken wire, a pulled
connector, or a failed switch all open the chain, which is the safe state. Do not
substitute NO devices or wire anything in parallel around the chain.

### IL4 is not optional

The dump-present switch means the source physically cannot be enabled with the
beam dump removed. Rev A had no such feature and relied on procedure. A
mechanical proof is required because removing the dump for a "quick look" is the
single most likely way someone gets hurt with this bench.

### Interlock schematic (24 V control)

```
  +24V ──┬── IL1 E-STOP ── IL2 DOOR1 ── IL3 DOOR2 ── IL4 DUMP ── IL5 TEMP ──┐
         │                                                                   │
         │                                                     ┌─────────────┘
         │                                                     │
         │                                             [IL6 SAFETY RELAY]
         │                                              coil A1 ── A2 ── 0V
         │                                                     │
         │                                    contacts (forced-guided):
         │                                      13-14 ─────────┼──> SHUTTER PWR (12V reg)
         │                                      23-24 ─────────┼──> LOAD BUS CONTACTOR
         │                                      31-32 ─────────┼──> STATUS LAMP / PC input
         │                                                     │
         └── RESET pushbutton (NO, momentary) ── S11-S12 ──────┘
                                                     │
  +24V (un-switched) ────── FAN L4 ──────────────── 0V     [always powered]
```

### Verification

The interlock chain must be proven **before any optics are fitted** — see
`assembly_manual.md` step 11 and record QC-ELE-03. Test every element
individually, not just the E-stop:

| Test | Action | Pass criterion |
|------|--------|----------------|
| T1 | Press E-stop with panel at 50% | Shutter closed, bus dead ≤ 100 ms |
| T2 | Open front door | Same |
| T3 | Open −Y access | Same |
| T4 | Remove beam dump | Same |
| T5 | Heat dish above 60 °C with a hot-air source | Same |
| T6 | Disconnect any one interlock wire | Same (fails safe) |
| T7 | Release E-stop without pressing RESET | Bus stays dead — **must not auto-restart** |
| T8 | Press RESET with door still open | Bus stays dead |

T7 is the one people get wrong. Auto-restart on interlock clear is a defect.

---

## 3. Wiring schedule

### Cable / conductor sizing

| Circuit | Current | Conductor | Rationale |
|---------|---------|-----------|-----------|
| PSU → load bus | 8.94 A | **16 AWG (1.3 mm²)** | 22 AWG is **not** adequate here |
| Emitter bus → PWM | 6.67 A | 16 AWG | |
| Individual emitter drop | 0.42 A | 22 AWG | |
| LED panel | 0.75 A | 22 AWG | |
| Fan, shutter, logic | ≤ 0.42 A | 22 AWG | |
| Earth bonding | — | 16 AWG green/yellow | To all MAT-1/MAT-2 metalwork |

> PUR-026 lists 22 AWG for hook-up. **Add 16 AWG for the two bus runs above.**
> Running the 8.94 A bus on 22 AWG is a fire risk.

### Colour code

| Colour | Function |
|--------|----------|
| Red | +24 V switched (load bus) |
| Orange | +24 V un-switched (fan, logic) |
| Black | 0 V common |
| Blue | Interlock chain |
| White | Signal (0–10 V dim, TTL shutter, tach) |
| Green/yellow | Protective earth / chassis bond |

### Terminal block assignment

TB1 — Power distribution (DIN rail, 4-way)

| Term | Signal | Wire | To |
|------|--------|------|-----|
| TB1-1 | +24 V un-switched | Orange 16 | PSU V+ |
| TB1-2 | +24 V switched | Red 16 | Contactor output |
| TB1-3 | 0 V common | Black 16 | PSU V− |
| TB1-4 | PE / chassis | Grn-Yel 16 | Breadboard bond lug |

TB2 — Loads (DIN rail, 4-way)

| Term | Signal | Wire | To |
|------|--------|------|-----|
| TB2-1 | Emitter bus + (PWM out) | Red 16 | PUR-024 output |
| TB2-2 | Emitter bus − | Black 16 | 16 × emitter common |
| TB2-3 | LED panel + (dimmed) | Red 22 | Both panels, parallel |
| TB2-4 | LED panel − | Black 22 | Both panels |

TB3 — Control and signals (DIN rail, 4-way)

| Term | Signal | Wire | To |
|------|--------|------|-----|
| TB3-1 | Interlock chain in | Blue 22 | IL1 first element |
| TB3-2 | Interlock chain out | Blue 22 | IL6 coil A1 |
| TB3-3 | Shutter TTL | White 22 | PC / timer |
| TB3-4 | Fan tach | White 22 | Logger input |

### Emitter wiring — all 16 in parallel

Each emitter is 24 V / 0.42 A. Wire as **4 groups of 4 in parallel**, each group
on its own 22 AWG pair back to TB2, so a single emitter failure is diagnosable by
group and does not change the voltage on the others.

```
TB2-1 ──┬── Grp A: E1  E2  E3  E4   (1.67 A)
        ├── Grp B: E5  E6  E7  E8   (1.67 A)
        ├── Grp C: E9  E10 E11 E12  (1.67 A)
        └── Grp D: E13 E14 E15 E16  (1.67 A)
                                     ------
                                     6.67 A -> TB2-2
```

Do **not** wire emitters in series. One open-circuit emitter would take out its
whole string and silently destroy the panel's uniformity spec, which is the
control arm's validity condition.

Group-to-cell mapping on RWT-101 (4 × 4 grid, viewed from below, +X right):

```
        +X ->
  +Y   A1  A2  B1  B2
  |    A3  A4  B3  B4
  v    C1  C2  D1  D2
       C3  C4  D3  D4
```

Groups are **quadrants**, so if a group fails, the uniformity map in QC-THM-01
shows a corner defect and identifies it immediately.

---

## 4. Grounding and bonding

1. Single-point earth at the PSU chassis.
2. Bond the breadboard (RWT-100) to PE with a 16 AWG green/yellow lead and an M4
   lug (PUR-026). Anodising is an insulator — **scrape the anodise** under the
   lug to bare metal or the bond will not conduct.
3. Bond the enclosure extrusion (MAT-8) to the breadboard with a 16 AWG strap.
   T-slot joints are not a reliable electrical path.
4. Bond the light plate frames and heat panel chassis to the breadboard.
5. Acceptance: chassis-to-PE resistance **≤ 0.1 Ω** at every metal part
   (QC-ELE-01).
6. Signal 0 V and PE join only at the PSU. Do not create a second joint at the
   logger, or thermocouple readings will pick up ground-loop noise.

---

## 5. Control interfaces

| Interface | Signal | Range | Used by |
|-----------|--------|-------|---------|
| Panel power | 0–10 V → PWM (PUR-024) | 0–160 W | Dose matching |
| LED brightness | 0–10 V dim | 0–36 W | Ambient control |
| Shutter | TTL 5 V, high = open | ≤ ±5 ms timing | Exposure duration |
| Fan | Un-switched 24 V, tach out | 0–6000 rpm | Continuous + fail detect |
| Thermocouples | 4 × K-type → PUR-017 | −50 to 400 °C, 1 Hz | Uniformity map, over-temp |
| Power meter | USB → PC | 10 mW–5 W | Dose measurement |

### Data logging

All logged channels write to `data/raw/` per the repository convention, so that
`analysis/focus_map.py` and `analysis/viability.py` can consume them. Minimum
logged set per exposure:

```
timestamp, shutter_state, panel_duty_pct, led_duty_pct,
meter_power_W, tc_dish_C, tc_panel_1..4_C, tc_ambient_C, fan_rpm
```

Every exposure record must include the **integrated power × time** used for
dose matching between the focused and broad-field arms
(`OPTICAL_DESIGN_BASIS.md` §4).

---

## 6. Commissioning sequence (electrical)

Do these in order. Do not skip to 5.

1. **Continuity, unpowered.** Ring out every TB connection against §3. Confirm
   no short from any bus to PE.
2. **Bonding.** Measure ≤ 0.1 Ω from PE to breadboard, enclosure, plates, panel
   chassis. Record QC-ELE-01.
3. **PSU alone.** Power up with all loads disconnected. Confirm 24.0 V ±0.2 V.
4. **Interlock chain, no loads.** Run tests T1–T8 in §2 with a lamp substituted
   for the load bus. Record QC-ELE-03. **Do not proceed until T7 passes.**
5. **Loads, staged.** Connect fan → verify tach. Connect LED panels → verify
   dim. Connect emitter groups **one at a time**, checking current per group
   (1.67 A ±10%) before adding the next. Record QC-ELE-02.
6. **Full load soak.** 30 min at 100% panel duty with the enclosure open and
   thermocouples logging. Confirm PSU stays within spec and no part exceeds its
   rating. Record QC-ELE-05.
7. **Over-temp trip.** Verify the 60 °C trip with a hot-air source at the dish.
   Record as T5.

Only after all seven steps may optics be fitted (`assembly_manual.md` step 12).

---

## 7. Revision history

| Rev | Date | Description |
|-----|------|-------------|
| B | 2026-09-13 | Fabrication release. Power budget (209 W / 84% utilisation), NC series interlock chain with mandatory dump-present switch and no-auto-restart latch, 16 AWG bus sizing correction, parallel quadrant emitter wiring, bonding spec with anodise warning, 7-step commissioning sequence. |
