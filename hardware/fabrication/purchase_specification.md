# Purchase Specification — RWT-OB-001 Rev B

Items are specified by **required performance**, not vendor part number, so any
equivalent may be used. Every substitution must be recorded in
`inspection_qc.md` §0 with the parameter that was traded.

**Order PUR-001 first** — the solar simulator drives the whole schedule and its
collimation spec is what makes the Stage 2 acceptance gate achievable
(see `OPTICAL_DESIGN_BASIS.md` §3.2).

---

## 1. Critical path — order immediately

### PUR-001 · Solar simulator, collimated — Qty 1

The single most schedule- and performance-critical purchase in the build.

| Parameter | Requirement | Why it matters |
|-----------|-------------|----------------|
| Spectral class | AM1.5G, class BBA or better | Matches the physics model's source assumption |
| Output aperture | ≥ Ø50 mm | Must overfill the Ø9 mm working aperture with margin |
| Irradiance at aperture | 1.0 sun (1000 W/m²) adjustable 0.1–1.5 sun | Dose control |
| **Collimation (full angle)** | **≤ ±0.10° (3.5 mrad)** | **Sets focused spot size directly: d = 6 mm × θ. At ±0.25° the ≤50 µm gate fails.** |
| Spatial non-uniformity | ≤ ±2% over central Ø25 mm | Reproducible dose across runs |
| Temporal instability | ≤ ±0.5% over 60 min | Long exposures without drift |
| Spectral range | 350–1100 nm minimum | Covers the measurement band |
| Warm-up to spec | ≤ 15 min | Practical run scheduling |
| Exit flange | Mountable to Ø12.7 post array or its own base at CL Z = 100 ±5 | Station S1 interface |

**Do not accept a non-collimated ("diverging beam") simulator.** Most low-cost
simulators are uncollimated flood sources at ±10° or worse, which would give a
~1 mm spot — 20× the gate. If budget forces an uncollimated unit, the build is
still usable for the **broad-field arm only**, and the focused-arm gate must be
re-derived and the preregistration amended.

---

## 2. Optics

### PUR-002 · Aspheric condenser lens — Qty 1 (order 2, spares)

| Parameter | Requirement |
|-----------|-------------|
| Type | Aspheric condenser, moulded glass |
| EFL | 6.0 mm ±2% |
| Diameter | 12.0 mm −0.05/−0.00 (to seat in RWT-112 H8 bore) |
| Numerical aperture | ≥ 0.60 |
| Clear aperture | ≥ 9.0 mm |
| Working distance | 4.0–6.0 mm (target 5.3) |
| Coating | AR, broadband 400–1100 nm, R ≤ 1% avg |
| Damage threshold | ≥ 5 kW/cm² CW at 1064 nm equivalent |
| Surface quality | 40-20 scratch-dig or better |

> Working distance is a **fit-critical** dimension: it sets station S4 at X = 404.
> If the delivered lens has a different WD, shift S4 so that WD lands on the
> sample plane at X = 410 and record the as-built X in `inspection_qc.md`.

### PUR-003 · Fresnel lens, broad-field arm — Qty 1

| Parameter | Requirement |
|-----------|-------------|
| Type | Fresnel, grooved, acrylic or glass |
| Clear aperture | Ø68 mm minimum (Ø50 absolute floor) |
| EFL | 100 mm ±5% |
| Outer diameter | 76.0 mm −0.1/−0.0 (seats in RWT-111) |
| Thickness | ≤ 4.0 mm (RWT-111 seat depth) |
| Groove density | ≥ 100 grooves/inch |
| Transmission | ≥ 85% over 400–1100 nm |

### PUR-004 · Variable iris diaphragm — Qty 1

| Parameter | Requirement |
|-----------|-------------|
| Aperture range | Ø1.0 – Ø25.0 mm continuous |
| Leaf count | ≥ 10 (round aperture, not polygonal) |
| Mount | Ø50 mm housing to seat RWT-110 H8 bore |
| Blade material | Blackened metal — **not** plastic (beam power) |
| Calibration | Engraved scale, or supply a measured diameter-vs-detent table |

**This is the part that sets the spot size** (`OPTICAL_DESIGN_BASIS.md` §2).
Its diameter must be known to ±0.2 mm, so either buy a calibrated iris or
measure and record the scale during commissioning.

### PUR-005 · Mechanical shutter, fail-closed — Qty 1

| Parameter | Requirement |
|-----------|-------------|
| Aperture | ≥ Ø25 mm |
| Actuation | 12 VDC solenoid or stepper |
| **Fail state** | **CLOSED on loss of power — mandatory safety requirement** |
| Response time | ≤ 20 ms open/close |
| Blade | Metal, matt black, rated for focused beam dwell |
| Cycle life | ≥ 10⁶ |
| Control | TTL/5 V logic input, plus manual override |
| Exposure timing | Timing accuracy ≤ ±5 ms (sets fluence accuracy) |

### PUR-006 · Neutral density filter set — Qty 1 set

| Parameter | Requirement |
|-----------|-------------|
| OD values | 0.3, 0.6, 1.0, 2.0, 3.0 (5 filters minimum) |
| Format | Ø25 mm mounted, or unmounted to fit RWT-110 |
| Type | **Absorptive or reflective, rated for the incident power** — check the filter's own damage threshold against 1.68 kW/cm² |
| Flatness | ≤ λ/4 (must not add aberration to the focused arm) |
| Spectral | Neutral ±5% over 400–1100 nm |

> Warning: cheap gelatin/plastic ND will **burn** at this station. Confirm the
> damage rating before the first exposure.

### PUR-007 · Borosilicate diffuser window — Qty 2

| Parameter | Requirement |
|-----------|-------------|
| Size | 84.0 × 90.0 × 3.0 mm (−0.2 on thickness) |
| Material | Borosilicate glass, ground/frosted one face |
| Transmission | ≥ 90% diffuse |
| Thermal shock | ΔT ≥ 100 °C |
| Edges | Ground, no chips (retained under M3 clips, F-10) |

---

## 3. Opto-mechanics

### PUR-008 · Optical breadboard (RWT-100) — Qty 1

| Parameter | Requirement |
|-----------|-------------|
| Size | 600 × 300 × 20 mm |
| Material | Aluminium, anodised |
| Hole pattern | M6 tapped on **25.0 mm grid**, first hole 25 mm from each edge (23 × 11 array) |
| Flatness | ≤ 0.1 mm over 300 mm |
| Thread depth | ≥ 12 mm |
| Modification required | Ream 3 × Ø4.00 H7 datum-target holes at (25,25), (575,25), (25,275) — see `FABRICATION_PACKAGE.md` §2 |

### PUR-009 · Optical posts, Ø12.7 mm — Qty 8

Lengths: 2 × 50 mm, 4 × 75 mm, 2 × 100 mm. Stainless, M6 tapped base,
M4 tapped top. Straightness ≤ 0.05 mm.

### PUR-010 · Post holders, Ø12.7 mm — Qty 8

With thumbscrew clamp, M6 base counterbore, 50 mm height, slip fit
(not press) on Ø12.7 post.

### PUR-011 · Pedestal post, Ø25 mm — Qty 1

50 mm long, for the beam dump at S6 into RWT-117's Ø25.00 H7 bore.

### PUR-012 · XY translation stage — Qty 1

| Parameter | Requirement |
|-----------|-------------|
| Travel | ≥ 13 mm each axis |
| Resolution | ≤ 10 µm per division (micrometre or differential drive) |
| Load capacity | ≥ 2 kg vertical |
| Top plate | M4 pattern to mate RWT-113 (adapt if different) |
| Backlash | ≤ 10 µm |

Resolution matters: the focused spot is ~16 µm, so the stage must position the
dish to a fraction of that to hit a target cell repeatably.

### PUR-013 · Kinematic / flip mount hardware — Qty 1 set

Flip mount or rotary detent mechanism for RWT-111 (Fresnel arm switching),
with repeatability ≤ 0.5 mm at the sample plane and hard stops at both ends.

---

## 4. Metrology

### PUR-014 · Optical power meter + thermal head — Qty 1

| Parameter | Requirement |
|-----------|-------------|
| Head type | **Thermopile** (broadband; a photodiode head will saturate) |
| Power range | 10 mW – 5 W minimum |
| Aperture | ≥ Ø10 mm |
| Spectral range | 350–1100 nm flat ±3% |
| Damage threshold | ≥ 5 kW/cm² |
| Interface | USB or RS-232 logging to PC, ≥ 1 Hz |
| Calibration | NIST-traceable certificate required |

### PUR-015 · Beam profiling method — Qty 1 (choose one)

| Option | Requirement | Note |
|--------|-------------|------|
| A: Knife-edge scan | Razor edge on the XY stage + power meter | Cheapest; works with `analysis/focus_map.py` as written |
| B: Scanning slit profiler | ≤ 5 µm slit, 10–500 µm spot range | Faster, direct |
| C: Beam camera | ≤ 5 µm pixel, ND-attenuated | Best, most expensive |

Option A is the assumed baseline and is what `../../protocols/optical_alignment.md`
documents. Choosing B or C requires updating that protocol's data format.

### PUR-016 · Thermocouples, K-type — Qty 6

Ø1.0–1.6 mm sheath, −50 to +400 °C, ±1.5 °C or class 1, 1 m lead.
4 for the panel uniformity map (RWT-118), 1 at the dish, 1 ambient.

### PUR-017 · Thermocouple datalogger — Qty 1

≥ 4 K-type channels, ≥ 1 Hz, ±1 °C, USB logging, with a
**programmable alarm output** used for the 60 °C over-temp trip.

---

## 5. Thermal package

### PUR-018 · IR emitters, heat panel cells — Qty 16 (order 18)

| Parameter | Requirement |
|-----------|-------------|
| Type | Ceramic IR emitter or IR LED module |
| Voltage | 24 VDC |
| Power | 10 W ±10% each (160 W panel total) |
| Footprint | ≤ 16 × 16 mm (fits RWT-101 cell recess) |
| Mounting | M3 centre or flange |
| Peak wavelength | 2–5 µm (ceramic) or 850–940 nm (LED) — declare which, it changes the dish absorption |
| Uniformity | Matched set, ±5% output spread |

### PUR-019 · LED light panels — Qty 2

24 VDC, 18 W each, 84 × 90 mm active area, diffuse output, **0–10 V dimmable**,
uniformity ≥ 85%. Mount behind PUR-007 diffuser in RWT-103/104.

### PUR-020 · Axial fan, 40 mm — Qty 1

| Parameter | Requirement |
|-----------|-------------|
| Size | 40 × 40 × 20 mm |
| Voltage | 24 VDC |
| Airflow | ≥ 8 CFM |
| Current | ≤ 0.10 A |
| Bearing | Ball (continuous duty) |
| Tach output | Required (3-wire) — feeds the QC-ELE-04 fail check |
| Noise | ≤ 30 dBA |

### PUR-021 · Culture dishes, 35 mm — Qty 50 (consumable)

Polystyrene, 35 mm OD (nominal 35.0, must fit RWT-108's Ø35.20 H7 pocket),
sterile, with lid. Optical-bottom dishes preferred if imaging through the base.

---

## 6. Electrical / enclosure

### PUR-022 · Power supply, 24 VDC — Qty 1

| Parameter | Requirement |
|-----------|-------------|
| Output | 24 VDC, ≥ 250 W (10.4 A) |
| Input | 100–240 VAC, 50/60 Hz |
| Regulation | ≤ ±1% |
| Protection | OVP, OCP, OTP; short-circuit proof |
| Safety | CE/UL listed, earthed metal case |
| Load margin | 209 W calculated load = 84% of 250 W (see `electrical_package.md`) |

### PUR-023 · Safety relay + E-stop — Qty 1 set

| Item | Requirement |
|------|-------------|
| Safety relay | Dual-channel, forced-guided contacts, manual reset, 24 V coil |
| E-stop | Mushroom head, latching, **NC** contacts, ≥ 2 poles |
| Door switches | 2 × NC roller/plunger, actuated at 2.0 ±0.5 mm (mount to RWT-115) |
| Response | Must open the 24 V bus and drop shutter power in ≤ 100 ms (verified in QC-ELE-03) |

### PUR-024 · PWM controller for heat panel — Qty 1

24 VDC, ≥ 8 A, 0–100% duty, with 0–10 V or potentiometer input, and an enable
input wired to the safety relay.

### PUR-025 · Enclosure extrusion and panels

| Item | Requirement | Qty |
|------|-------------|-----|
| T-slot extrusion 20 × 20 | Anodised aluminium | 4 × 600 mm, 4 × 300 mm, 4 × 240 mm |
| Polycarbonate panel 3 mm | **Opaque or IR-blocking — not clear acrylic** | 5 panels to suit |
| Corner connectors | For 20 × 20 T-slot | 12 |
| Hinges + latch | For access door | 1 set |

> Panels must not be in the beam path. They are stray-light and dust control
> only. Clear acrylic is **not acceptable** — it transmits the hazard.

### PUR-026 · Wiring and misc

22 AWG hook-up wire (red/black/blue, 10 m each), 4-way DIN-rail terminal blocks
(×3), 6 mm cable braid (2 m), M4 earth bonding lugs (×4), ferrules,
heat-shrink assortment, cable ties and adhesive mounts.

---

## 7. Consumables for commissioning

| Item | Use |
|------|-----|
| Isopropyl alcohol 99%, lint-free wipes | Optics cleaning |
| Razor blades (box) | Knife-edge scans, PUR-015 option A |
| Thermal paste, non-silicone | Emitter-to-chassis interface |
| Thread-locking compound, removable grade | Fasteners subject to thermal cycling |
| Blackout tape, matt | Stray-light patching found during QC-SAF-02 |
| Laser safety eyewear, OD ≥ 5 @ 400–1100 nm | **PPE — one per operator, mandatory** |

---

## 8. Cost planning note

No prices are given here — they vary too much by region and date to commit to in
a fabrication release. The cost structure is strongly dominated by **PUR-001
(simulator)**, typically 50–70% of the total build. Budget accordingly, and if
PUR-001 is descoped, read the warning in §1 first: it changes what the bench can
prove.

---

## 9. Revision history

| Rev | Date | Description |
|-----|------|-------------|
| B | 2026-09-13 | Fabrication release. 26 line items specified by performance. Collimation elevated to critical-path requirement; ND and iris damage-threshold warnings added; opaque enclosure panels mandated. |
