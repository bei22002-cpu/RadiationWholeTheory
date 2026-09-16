"""Tests for analysis.viability interpretation helpers."""

from __future__ import annotations

import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from analysis.viability import run_analysis, wilson_ci


class TestViability(unittest.TestCase):
    def test_wilson_ci_bounds(self) -> None:
        lo, hi = wilson_ci(1, 10)
        self.assertGreaterEqual(lo, 0.0)
        self.assertLessEqual(hi, 1.0)
        self.assertLess(lo, hi)

    def test_example_exposures_runs(self) -> None:
        path = ROOT / "data" / "raw" / "example_exposures.csv"
        result = run_analysis(path)
        self.assertEqual(result["n_rows"], 9)
        arms = {a["arm"] for a in result["arms"]}
        self.assertIn("focused", arms)
        self.assertIn("sham", arms)
        self.assertTrue(result["interpretation"])


if __name__ == "__main__":
    unittest.main()
