# Copyright (c) 2026 John Beimfohr. All rights reserved.
"""
Focus irradiance mapping from knife-edge scans or sampled radial profiles.

Produces peak irradiance, FWHM, and a JSON summary under data/processed/.
"""

from __future__ import annotations

import argparse
import csv
import json
import math
from dataclasses import asdict, dataclass
from datetime import datetime, timezone
from pathlib import Path


@dataclass
class FocusMapResult:
    method: str
    total_power_w: float
    fwhm_m: float
    fwhm_um: float
    peak_irradiance_w_cm2: float
    mean_spot_irradiance_w_cm2: float
    center_m: float
    n_points: int
    source_file: str
    created_utc: str
    notes: str
    pass_fwhm_le_50um: bool


def _read_xy_csv(path: Path) -> tuple[list[float], list[float]]:
    xs: list[float] = []
    ys: list[float] = []
    with path.open(newline="", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        if not reader.fieldnames:
            raise ValueError(f"No header in {path}")
        # Accept common column aliases
        fields = {name.lower(): name for name in reader.fieldnames}
        x_key = fields.get("position_um") or fields.get("position_m") or fields.get("x") or fields.get("r_um")
        y_key = fields.get("power_w") or fields.get("irradiance") or fields.get("y") or fields.get("i")
        if not x_key or not y_key:
            raise ValueError(
                "CSV must include position_um (or position_m/x/r_um) and power_w (or irradiance/y/i)"
            )
        pos_is_um = x_key.lower() in {"position_um", "r_um"} or x_key.lower().endswith("_um")
        for row in reader:
            if row[x_key] == "" or row[y_key] == "":
                continue
            x = float(row[x_key])
            if pos_is_um:
                x *= 1e-6
            xs.append(x)
            ys.append(float(row[y_key]))
    if len(xs) < 5:
        raise ValueError("Need at least 5 samples for a focus map")
    return xs, ys


def knife_edge_to_beam_width(positions_m: list[float], powers_w: list[float]) -> tuple[float, float, float]:
    """
    Estimate Gaussian beam FWHM and center from knife-edge power transmission.

    Uses 10%–90% clip levels on sorted rising edge: for a Gaussian,
    width between 10% and 90% ≈ 1.561 * FWHM? Actually standard relation:
    D86 ≈ diameter; common approximation: FWHM ≈ 1.561 * (x_90 - x_10) is wrong.

    For Gaussian knife-edge, distance between 10% and 90% power points:
    x90 - x10 ≈ 1.561 * sigma, and FWHM = 2.355 * sigma, so
    FWHM ≈ (2.355 / 1.561) * (x90 - x10) ≈ 1.509 * (x90 - x10).

    Returns (fwhm_m, center_m, total_power_w).
    """
    pairs = sorted(zip(positions_m, powers_w), key=lambda p: p[0])
    xs = [p[0] for p in pairs]
    ps = [p[1] for p in pairs]
    p_min, p_max = min(ps), max(ps)
    span = p_max - p_min
    if span <= 0:
        raise ValueError("Knife-edge power does not change; check alignment")

    def interp_level(frac: float) -> float:
        target = p_min + frac * span
        # Rising edge assumed; if falling, flip
        for i in range(1, len(ps)):
            y0, y1 = ps[i - 1], ps[i]
            if (y0 - target) * (y1 - target) <= 0 and y1 != y0:
                t = (target - y0) / (y1 - y0)
                return xs[i - 1] + t * (xs[i] - xs[i - 1])
        # Fallback endpoints
        return xs[0] if frac < 0.5 else xs[-1]

    # Detect falling edge
    if ps[0] > ps[-1]:
        xs = list(reversed(xs))
        ps = list(reversed(ps))
        # re-bind min/max unchanged
        def interp_level_falling(frac: float) -> float:
            target = p_min + frac * span
            for i in range(1, len(ps)):
                y0, y1 = ps[i - 1], ps[i]
                if (y0 - target) * (y1 - target) <= 0 and y1 != y0:
                    t = (target - y0) / (y1 - y0)
                    return xs[i - 1] + t * (xs[i] - xs[i - 1])
            return xs[0] if frac < 0.5 else xs[-1]

        x10 = interp_level_falling(0.1)
        x50 = interp_level_falling(0.5)
        x90 = interp_level_falling(0.9)
    else:
        x10 = interp_level(0.1)
        x50 = interp_level(0.5)
        x90 = interp_level(0.9)

    delta = abs(x90 - x10)
    fwhm = 1.509 * delta
    center = x50
    total = span  # differential power through full cut ≈ beam power if sensor captures all
    return fwhm, center, abs(total) if total != span else p_max - p_min


def radial_profile_fwhm(radii_m: list[float], values: list[float]) -> tuple[float, float]:
    """FWHM from a radial irradiance or proxy profile; center assumed at r=0 or peak."""
    pairs = sorted(zip(radii_m, values), key=lambda p: p[0])
    peak_idx = max(range(len(pairs)), key=lambda i: pairs[i][1])
    r_peak, i_peak = pairs[peak_idx]
    half = i_peak / 2.0
    # Search outward from peak for half-max
    right = None
    for i in range(peak_idx, len(pairs) - 1):
        y0, y1 = pairs[i][1], pairs[i + 1][1]
        if (y0 - half) * (y1 - half) <= 0 and y1 != y0:
            t = (half - y0) / (y1 - y0)
            right = pairs[i][0] + t * (pairs[i + 1][0] - pairs[i][0])
            break
    left = None
    for i in range(peak_idx, 0, -1):
        y0, y1 = pairs[i][1], pairs[i - 1][1]
        if (y0 - half) * (y1 - half) <= 0 and y1 != y0:
            t = (half - y0) / (y1 - y0)
            left = pairs[i][0] + t * (pairs[i - 1][0] - pairs[i][0])
            break
    if right is None and left is None:
        raise ValueError("Could not locate half-maximum on radial profile")
    if left is None:
        fwhm = 2.0 * abs(right - r_peak)
    elif right is None:
        fwhm = 2.0 * abs(r_peak - left)
    else:
        fwhm = abs(right - left)
    return fwhm, r_peak


def peak_and_mean_irradiance_w_cm2(total_power_w: float, fwhm_m: float) -> tuple[float, float]:
    sigma = fwhm_m / (2.0 * math.sqrt(2.0 * math.log(2.0)))
    i0_w_m2 = total_power_w / (2.0 * math.pi * sigma**2)
    mean_w_m2 = total_power_w / (math.pi * (fwhm_m / 2.0) ** 2)
    return i0_w_m2 / 1e4, mean_w_m2 / 1e4


def build_focus_map(
    path: Path,
    method: str,
    total_power_w: float | None = None,
    notes: str = "",
) -> FocusMapResult:
    xs, ys = _read_xy_csv(path)
    method = method.lower()
    if method == "knifeedge":
        fwhm, center, span_power = knife_edge_to_beam_width(xs, ys)
        power = total_power_w if total_power_w is not None else span_power
    elif method == "radial":
        fwhm, center = radial_profile_fwhm(xs, ys)
        if total_power_w is None:
            raise ValueError("radial method requires --power-w")
        power = total_power_w
    else:
        raise ValueError("method must be 'knifeedge' or 'radial'")

    peak, mean = peak_and_mean_irradiance_w_cm2(power, fwhm)
    return FocusMapResult(
        method=method,
        total_power_w=power,
        fwhm_m=fwhm,
        fwhm_um=fwhm * 1e6,
        peak_irradiance_w_cm2=peak,
        mean_spot_irradiance_w_cm2=mean,
        center_m=center,
        n_points=len(xs),
        source_file=str(path),
        created_utc=datetime.now(timezone.utc).isoformat(),
        notes=notes,
        pass_fwhm_le_50um=fwhm * 1e6 <= 50.0,
    )


def save_result(result: FocusMapResult, out_path: Path) -> None:
    out_path.parent.mkdir(parents=True, exist_ok=True)
    with out_path.open("w", encoding="utf-8") as f:
        json.dump(asdict(result), f, indent=2)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Map focal irradiance from scan CSV")
    parser.add_argument("--input", required=True, help="CSV path under data/raw/")
    parser.add_argument("--method", choices=("knifeedge", "radial"), default="knifeedge")
    parser.add_argument("--power-w", type=float, default=None, help="Total beam power in watts")
    parser.add_argument(
        "--output",
        default=None,
        help="JSON output path (default: data/processed/<input_stem>_focus_map.json)",
    )
    parser.add_argument("--notes", default="")
    args = parser.parse_args(argv)

    in_path = Path(args.input)
    result = build_focus_map(in_path, args.method, args.power_w, args.notes)
    out = Path(args.output) if args.output else Path("data/processed") / f"{in_path.stem}_focus_map.json"
    save_result(result, out)
    print(json.dumps(asdict(result), indent=2))
    print(f"Wrote {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
