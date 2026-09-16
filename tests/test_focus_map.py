"""Tests for analysis.focus_map knife-edge path."""

from __future__ import annotations

import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from analysis.focus_map import build_focus_map


class TestFocusMap(unittest.TestCase):
    def test_example_knifeedge_passes_gate(self) -> None:
        path = ROOT / "data" / "raw" / "example_knifeedge.csv"
        result = build_focus_map(path, "knifeedge", total_power_w=1.0)
        self.assertTrue(result.pass_fwhm_le_50um)
        self.assertGreater(result.fwhm_um, 0.0)
        self.assertGreater(result.peak_irradiance_w_cm2, 0.0)


if __name__ == "__main__":
    unittest.main()
