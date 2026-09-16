"""Unit tests for models.solar_focus against known geometric relations and solar constants."""

from __future__ import annotations

import math
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

from models.solar_focus import (
    AM1_5_DIRECT_W_M2,
    SOLAR_CONSTANT_W_M2,
    ConcentratorSpec,
    aperture_area_m2,
    compute_dose,
    gaussian_peak_from_total_power,
    geometric_concentration_ratio,
    irradiance_profile_gaussian,
    spot_area_from_fwhm_m2,
)


class TestSolarConstants(unittest.TestCase):
    def test_solar_constant_near_accepted(self) -> None:
        self.assertAlmostEqual(SOLAR_CONSTANT_W_M2, 1366.0, places=0)

    def test_am15_direct_reasonable(self) -> None:
        self.assertGreater(AM1_5_DIRECT_W_M2, 700)
        self.assertLess(AM1_5_DIRECT_W_M2, 1100)


class TestGeometry(unittest.TestCase):
    def test_aperture_area_unit_diameter(self) -> None:
        self.assertAlmostEqual(aperture_area_m2(1.0), math.pi / 4.0, places=9)

    def test_concentration_ratio_scales_with_area(self) -> None:
        # 10 mm aperture, 100 µm spot → area ratio = (10/0.1)^2 = 10000
        gcr = geometric_concentration_ratio(0.01, 100e-6)
        self.assertAlmostEqual(gcr, 10_000.0, places=6)

    def test_spot_area_fwhm(self) -> None:
        self.assertAlmostEqual(spot_area_from_fwhm_m2(2e-6), math.pi * 1e-12, places=20)


class TestGaussian(unittest.TestCase):
    def test_integrated_power_matches_input(self) -> None:
        power = 1.0
        fwhm = 20e-6
        sigma = fwhm / (2.0 * math.sqrt(2.0 * math.log(2.0)))
        i0 = gaussian_peak_from_total_power(power, fwhm)
        # Analytic: P = 2 pi sigma^2 I0
        recovered = 2.0 * math.pi * sigma**2 * i0
        self.assertAlmostEqual(recovered, power, places=9)

    def test_profile_half_max_at_half_fwhm(self) -> None:
        power = 0.5
        fwhm = 30e-6
        half = fwhm / 2.0
        (r0, i0), (r_half, i_half) = irradiance_profile_gaussian(power, fwhm, [0.0, half])
        self.assertEqual(r0, 0.0)
        self.assertAlmostEqual(r_half, half)
        self.assertAlmostEqual(i_half / i0, 0.5, places=6)


class TestDose(unittest.TestCase):
    def test_fluence_is_irradiance_times_time(self) -> None:
        spec = ConcentratorSpec(
            aperture_diameter_m=0.02,
            focal_length_m=0.05,
            optical_efficiency=0.8,
            secondary_spot_fwhm_m=50e-6,
            air_mass_irradiance_w_m2=900.0,
        )
        r1 = compute_dose(spec, 1.0)
        r2 = compute_dose(spec, 2.0)
        self.assertAlmostEqual(r2.fluence_j_cm2, 2.0 * r1.fluence_j_cm2, places=9)
        self.assertAlmostEqual(
            r1.fluence_j_cm2, r1.mean_spot_irradiance_w_cm2 * r1.exposure_s, places=9
        )

    def test_efficiency_scales_power(self) -> None:
        a = ConcentratorSpec(0.03, 0.1, optical_efficiency=0.5, secondary_spot_fwhm_m=40e-6)
        b = ConcentratorSpec(0.03, 0.1, optical_efficiency=1.0, secondary_spot_fwhm_m=40e-6)
        ra, rb = compute_dose(a, 1.0), compute_dose(b, 1.0)
        self.assertAlmostEqual(rb.focal_power_w, 2.0 * ra.focal_power_w, places=9)

    def test_small_aperture_may_fail_go(self) -> None:
        tiny = ConcentratorSpec(
            aperture_diameter_m=0.001,
            focal_length_m=0.01,
            optical_efficiency=0.5,
            secondary_spot_fwhm_m=50e-6,
        )
        result = compute_dose(tiny, exposure_s=0.01)
        # Very little energy in short pulse — should not pass lethal fluence gate
        self.assertFalse(result.go_no_go)

    def test_larger_collector_short_pulse_can_pass(self) -> None:
        big = ConcentratorSpec(
            aperture_diameter_m=0.1,
            focal_length_m=0.2,
            optical_efficiency=0.7,
            secondary_spot_fwhm_m=20e-6,
        )
        result = compute_dose(big, exposure_s=1.0)
        self.assertGreater(result.fluence_j_cm2, 1.0)
        self.assertTrue(result.go_no_go)

    def test_invalid_spec_raises(self) -> None:
        with self.assertRaises(ValueError):
            ConcentratorSpec(0.0, 0.1)
        with self.assertRaises(ValueError):
            compute_dose(
                ConcentratorSpec(0.01, 0.1),
                exposure_s=-1.0,
            )


if __name__ == "__main__":
    unittest.main()
