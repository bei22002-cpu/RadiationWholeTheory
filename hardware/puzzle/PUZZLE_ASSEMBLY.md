# Puzzle assembly kit — piece the bench using the blueprint

Each blueprint part is a **keyed puzzle piece**. Connectors only mate at the matching station from [WORKING_BLUEPRINT.md](../blueprint/WORKING_BLUEPRINT.md). Wrong station = no seat.

| Resource | File |
|----------|------|
| Connector system | [connectors.scad](connectors.scad) |
| Per-part models | [parts/puzzle_parts.scad](parts/puzzle_parts.scad) |
| Full kit tray | [puzzle_kit.scad](puzzle_kit.scad) |
| Interactive assemble | [puzzle_assembly.html](puzzle_assembly.html) |
| 2D blueprint sheet | [../blueprint/blueprint_sheet.html](../blueprint/blueprint_sheet.html) |

---

## Key system (why it only fits one way)

| Feature | Rule |
|---------|------|
| **Station peg / socket** | Notch count + flat angle unique per station (`S1`…`S6`, `S5a`, `S5bL/R`, `S5c`, `M1`) |
| **Dovetail** | Light plates ↔ XY stage edges |
| **Bayonet (3-lug)** | Dish ↔ stage top only |
| **Fan flange** | `S5c` key — only the −Y plate opening |

Clearance: **0.25 mm** on register diameter (`KEY_CLEAR` in connectors.scad).

---

## Piece → blueprint map

| Step | Balloon | Part | Peg key | Seats into | Puzzle mate |
|------|---------|------|---------|------------|-------------|
| 1 | 1 | Breadboard | — (sockets) | Datum | All station sockets on top face |
| 2 | 13 | Rails | corner clips | Board corners | Frame |
| 3 | 2 | Simulator | **S1** | Board @ X60 | Source |
| 4 | 3 | Shutter/ND | **S2** | Board @ X130 | Source |
| 5 | 4 | Fresnel | **S3** | Board @ X220 | Optics |
| 6 | 5 | Objective | **S4** | Board @ X340 | Optics |
| 7 | 6 | XY stage | **S5** | Board @ X410 | Sample |
| 8 | 7 | Dish | bayonet | Stage top | Sample |
| 9 | 9L | Light plate −Y | **S5bL** + dovetail | Board feet + stage | Thermal wall |
| 10 | 9R | Light plate +Y | **S5bR** + dovetail | Board feet + stage | Thermal wall |
| 11 | 10 | Fan | **S5c** flange | Plate −Y opening | Thermal |
| 12 | 8 | Heat panel | **S5a** | Board @ (410, 205) | Thermal ceiling |
| 13 | 11 | Dump | **S6** | Board @ X500 | Safety |
| 14 | 12 | Power meter | **M1** | Board @ (410, 40) | Metrology |

Build order matches blueprint assembly sequence (base → source → optics → sample → thermal → dump → meter).

---

## How to export a single piece (OpenSCAD)

1. Open `parts/puzzle_parts.scad`
2. Set `PART = "fresnel";` (or `board`, `sim`, `shutter`, `objective`, `stage`, `dish`, `heat_panel`, `plate_L`, `plate_R`, `fan`, `dump`, `meter`, `rail`)
3. F6 → Export STL as `RWT-*-puzzle.stl`

Kit overview: open `puzzle_kit.scad` (scaled tray of all pieces).

---

## Interactive puzzle

```bash
start hardware/puzzle/puzzle_assembly.html
```

Exploded pieces animate into blueprint stations. Click a step or part to highlight the mate key.

---

## Tolerances (kit)

| Interface | Fit |
|-----------|-----|
| Station peg → socket | Sliding; notches must align |
| Dovetail plate → stage | Slide along +Z then seat |
| Dish bayonet | Insert, twist 30° |
| Fan flange | Clock to flat, press |

Educational / mock-up kit: print at **50%** scale if desired; keep relative key geometry. Full-size optical hardware still follows the blueprint BOM for real optics.
