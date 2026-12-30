# Copyright (c) 2026 John Beimfohr. All rights reserved.
"""
Viability analysis for Stage 3–4: spatial specificity and dose-matched comparisons.

Reads exposure CSV rows and summarizes targeted-cell death rates by arm with
Wilson score confidence intervals and pairwise two-proportion z-tests.
"""

from __future__ import annotations

import argparse
import csv
import json
import math
from dataclasses import asdict, dataclass
from pathlib import Path


ARMS = ("focused", "defocus", "sham", "ir_filtered")


@dataclass
class ArmSummary:
    arm: str
    n: int
    n_dead: int
    death_rate: float
    ci95_low: float
    ci95_high: float
    mean_neighbor_dead_frac: float | None


@dataclass
class PairwiseTest:
    arm_a: str
    arm_b: str
    z: float
    p_two_sided: float
    rate_a: float
    rate_b: float
    rate_diff: float


def wilson_ci(successes: int, n: int, z: float = 1.96) -> tuple[float, float]:
    if n <= 0:
        return (float("nan"), float("nan"))
    p = successes / n
    denom = 1.0 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    margin = (z / denom) * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2))
    return max(0.0, center - margin), min(1.0, center + margin)


def two_proportion_z(s1: int, n1: int, s2: int, n2: int) -> tuple[float, float]:
    """Return (z, two-sided p) under normal approximation; p via erfc."""
    if n1 <= 0 or n2 <= 0:
        return float("nan"), float("nan")
    p1, p2 = s1 / n1, s2 / n2
    p_pool = (s1 + s2) / (n1 + n2)
    se = math.sqrt(p_pool * (1 - p_pool) * (1 / n1 + 1 / n2))
    if se == 0:
        return 0.0, 1.0
    z = (p1 - p2) / se
    # two-sided p-value from Normal(0,1)
    p = math.erfc(abs(z) / math.sqrt(2.0))
    return z, p


def _normalize_arm(raw: str) -> str:
    key = raw.strip().lower().replace("-", "_").replace(" ", "_")
    aliases = {
        "focused": "focused",
        "focus": "focused",
        "defocus": "defocus",
        "dose_matched_defocus": "defocus",
        "defocus_dose_matched": "defocus",
        "sham": "sham",
        "control": "sham",
        "ir_filtered": "ir_filtered",
        "ir": "ir_filtered",
    }
    if key not in aliases:
        raise ValueError(f"Unknown arm '{raw}'")
    return aliases[key]


def load_exposures(path: Path) -> list[dict]:
    rows: list[dict] = []
    with path.open(newline="", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        required = {"exposure_id", "arm", "targeted_dead_t1h"}
        if not reader.fieldnames or not required.issubset(set(reader.fieldnames)):
            raise ValueError(f"CSV must include columns {sorted(required)}")
        for row in reader:
            arm = _normalize_arm(row["arm"])
            dead_raw = row["targeted_dead_t1h"].strip().lower()
            if dead_raw in {"", "na", "unscorable", "nan"}:
                continue
            if dead_raw in {"1", "true", "dead", "yes"}:
                dead = 1
            elif dead_raw in {"0", "false", "live", "no"}:
                dead = 0
            else:
                dead = int(dead_raw)
            neighbor = row.get("neighbor_dead_frac_t1h", "")
            neighbor_f = float(neighbor) if neighbor not in ("", None) else None
            rows.append(
                {
                    "exposure_id": row["exposure_id"],
                    "arm": arm,
                    "targeted_dead_t1h": dead,
                    "neighbor_dead_frac_t1h": neighbor_f,
                }
            )
    return rows


def summarize_arms(rows: list[dict]) -> list[ArmSummary]:
    out: list[ArmSummary] = []
    for arm in ARMS:
        subset = [r for r in rows if r["arm"] == arm]
        if not subset:
            continue
        n = len(subset)
        n_dead = sum(r["targeted_dead_t1h"] for r in subset)
        lo, hi = wilson_ci(n_dead, n)
        neighbors = [r["neighbor_dead_frac_t1h"] for r in subset if r["neighbor_dead_frac_t1h"] is not None]
        mean_n = sum(neighbors) / len(neighbors) if neighbors else None
        out.append(
            ArmSummary(
                arm=arm,
                n=n,
                n_dead=n_dead,
                death_rate=n_dead / n,
                ci95_low=lo,
                ci95_high=hi,
                mean_neighbor_dead_frac=mean_n,
            )
        )
    return out


def pairwise_tests(rows: list[dict], pairs: list[tuple[str, str]]) -> list[PairwiseTest]:
    tests: list[PairwiseTest] = []
    for a, b in pairs:
        sa = [r for r in rows if r["arm"] == a]
        sb = [r for r in rows if r["arm"] == b]
        if not sa or not sb:
            continue
        s1, n1 = sum(r["targeted_dead_t1h"] for r in sa), len(sa)
        s2, n2 = sum(r["targeted_dead_t1h"] for r in sb), len(sb)
        z, p = two_proportion_z(s1, n1, s2, n2)
        r1, r2 = s1 / n1, s2 / n2
        tests.append(
            PairwiseTest(
                arm_a=a,
                arm_b=b,
                z=z,
                p_two_sided=p,
                rate_a=r1,
                rate_b=r2,
                rate_diff=r1 - r2,
            )
        )
    return tests


def interpret(
    summaries: list[ArmSummary],
    tests: list[PairwiseTest],
    alpha: float = 0.05,
) -> list[str]:
    """Apply preregistered interpretation rules (qualitative labels for the report)."""
    by_arm = {s.arm: s for s in summaries}
    messages: list[str] = []
    test_map = {(t.arm_a, t.arm_b): t for t in tests}

    focused = by_arm.get("focused")
    sham = by_arm.get("sham")
    defocus = by_arm.get("defocus")

    if focused and sham:
        t = test_map.get(("focused", "sham"))
        if t and t.p_two_sided >= alpha:
            messages.append(
                "FALSIFY_PRACTICAL: focused not significantly above sham at primary endpoint."
            )
        elif t and t.p_two_sided < alpha and t.rate_diff > 0:
            messages.append("FOCUSED_GT_SHAM: focused death rate exceeds sham.")

    if focused and defocus:
        t = test_map.get(("focused", "defocus"))
        if t and t.p_two_sided >= alpha:
            messages.append(
                "ORDINARY_DOSE: focused ≈ dose-matched defocus; no evidence of novel whole beyond dose."
            )
        elif t and t.p_two_sided < alpha and t.rate_diff > 0:
            messages.append(
                "GEOMETRY_SIGNAL: focused > defocus at equal energy; investigate spectrum/gradients."
            )

    if focused and focused.mean_neighbor_dead_frac is not None:
        if focused.mean_neighbor_dead_frac < 0.2 and focused.death_rate > 0.5:
            messages.append("SPATIAL_SPECIFICITY: high targeted death with relatively spared neighbors.")
        elif focused.mean_neighbor_dead_frac > 0.5:
            messages.append("SPATIAL_BROAD: neighbors often die; check FWHM / dose spillover.")

    if not messages:
        messages.append("INCONCLUSIVE: insufficient arms or no decisive contrast under alpha.")
    return messages


def run_analysis(path: Path, alpha: float = 0.05) -> dict:
    rows = load_exposures(path)
    summaries = summarize_arms(rows)
    pairs = [("focused", "sham"), ("focused", "defocus"), ("defocus", "sham")]
    tests = pairwise_tests(rows, pairs)
    labels = interpret(summaries, tests, alpha=alpha)
    return {
        "n_rows": len(rows),
        "alpha": alpha,
        "arms": [asdict(s) for s in summaries],
        "pairwise": [asdict(t) for t in tests],
        "interpretation": labels,
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Analyze Stage 3 viability exposures")
    parser.add_argument("--input", required=True, help="CSV path (e.g. data/raw/exposures.csv)")
    parser.add_argument("--output", default="data/processed/viability_summary.json")
    parser.add_argument("--alpha", type=float, default=0.05)
    args = parser.parse_args(argv)

    result = run_analysis(Path(args.input), alpha=args.alpha)
    out = Path(args.output)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(result, indent=2), encoding="utf-8")
    print(json.dumps(result, indent=2))
    print(f"Wrote {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
