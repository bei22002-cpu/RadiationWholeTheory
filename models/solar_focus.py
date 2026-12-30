# Copyright (c) 2026 John Beimfohr. All rights reserved.
"""
Solar concentrator dose model for Radiation Whole Theory Stage 1.

Estimates focal irradiance, fluence, simple thermal rise, and UV-band dose
from aperture geometry and exposure time. Used for go/no-go before wet lab.
"""

from __future__ import annotations

from dataclasses import dataclass
import math

# ASTM G173-ish / common engineering constants
SOLAR_CONSTANT_W_M2 = 1366.0  # top of atmosphere
AM1_5_GLOBAL_W_M2 = 1000.0  # approximate terrestrial global irradiance on clear day
AM1_5_DIRECT_W_M2 = 900.0  # approximate direct-beam component usable by concentrators

# Rough AM1.5 spectral energy fractions (engineering approximations)
FRAC_UVB = 0.0015  # ~280–315 nm
FRAC_UVA = 0.05  # ~315–400 nm
FRAC_VIS = 0.45
FRAC_IR = 0.4985

# Order-of-magnitude mammalian cell reference bands (literature-informed gates, not therapy claims)
# Photothermal: brief local heating above ~43°C sustained, or much higher for acute ablation
LETHAL_FLUENCE_PHOTOTHERMAL_J_CM2 = 10.0  # conservative lower gate for short pulses / local heat
LETHAL_UV_UVA_J_CM2 = 20.0  # rough UVA cytotoxicity / damage order for gate checks
SAFE_DISH_DELTA_T_C = 40.0  # avoid melting polystyrene / media boil as a soft stop


@dataclass(frozen=True)
class ConcentratorSpec:
    """Primary collector + secondary focus parameters."""

    aperture_diameter_m: float
    focal_length_m: float
    optical_efficiency: float = 0.7
    secondary_spot_fwhm_m: float = 20e-6  # target cell-scale spot after secondary optic
    air_mass_irradiance_w_m2: float = AM1_5_DIRECT_W_M2

    def __post_init__(self) -> None:
        if self.aperture_diameter_m <= 0:
            raise ValueError("aperture_diameter_m must be positive")
        if self.focal_length_m <= 0:
            raise ValueError("focal_length_m must be positive")
        if not 0 < self.optical_efficiency <= 1:
            raise ValueError("optical_efficiency must be in (0, 1]")
        if self.secondary_spot_fwhm_m <= 0:
            raise ValueError("secondary_spot_fwhm_m must be positive")
        if self.air_mass_irradiance_w_m2 <= 0:
            raise ValueError("air_mass_irradiance_w_m2 must be positive")


@dataclass(frozen=True)
class DoseResult:
    collected_power_w: float
    focal_power_w: float
    peak_irradiance_w_cm2: float
    mean_spot_irradiance_w_cm2: float
    fluence_j_cm2: float
    uv_a_fluence_j_cm2: float
    uv_b_fluence_j_cm2: float
    delta_t_estimate_c: float
    geometric_concentration: float
    fwhm_m: float
    exposure_s: float
    go_no_go: bool
    go_no_go_reasons: tuple[str, ...]


def aperture_area_m2(diameter_m: float) -> float:
    return math.pi * (diameter_m / 2.0) ** 2


def spot_area_from_fwhm_m2(fwhm_m: float) -> float:
    """Equivalent circular area using FWHM as diameter (engineering approximation)."""
    return math.pi * (fwhm_m / 2.0) ** 2


def geometric_concentration_ratio(aperture_diameter_m: float, fwhm_m: float) -> float:
    return aperture_area_m2(aperture_diameter_m) / spot_area_from_fwhm_m2(fwhm_m)


def gaussian_peak_from_total_power(power_w: float, fwhm_m: float) -> float:
    """
    Peak irradiance (W/m²) for a 2D Gaussian where FWHM defines the width.

    I(r) = I0 * exp(-r^2 / (2 sigma^2)), FWHM = 2 sqrt(2 ln 2) sigma
    Total power P = 2 pi sigma^2 I0
    """
    sigma = fwhm_m / (2.0 * math.sqrt(2.0 * math.log(2.0)))
    i0 = power_w / (2.0 * math.pi * sigma**2)
    return i0


def estimate_delta_t_c(
    mean_irradiance_w_m2: float,
    exposure_s: float,
    absorptance: float = 0.3,
    areal_heat_capacity_j_m2_k: float = 4.2e4,
) -> float:
    """
    Crude lumped heating of a thin water-like layer (~100 µm effective).

    areal_heat_capacity default ~ 4180 J/(kg·K) * 1000 kg/m³ * 1e-4 m ≈ 4.2e4 J/(m²·K).
    Ignores conduction/convection; upper-bound local heating estimate.
    """
    energy_absorbed_j_m2 = mean_irradiance_w_m2 * exposure_s * absorptance
    return energy_absorbed_j_m2 / areal_heat_capacity_j_m2_k


def compute_dose(spec: ConcentratorSpec, exposure_s: float) -> DoseResult:
    if exposure_s <= 0:
        raise ValueError("exposure_s must be positive")

    collected = spec.air_mass_irradiance_w_m2 * aperture_area_m2(spec.aperture_diameter_m)
    focal_power = collected * spec.optical_efficiency
    spot_area = spot_area_from_fwhm_m2(spec.secondary_spot_fwhm_m)
    mean_irr_w_m2 = focal_power / spot_area
    peak_irr_w_m2 = gaussian_peak_from_total_power(focal_power, spec.secondary_spot_fwhm_m)

    # Convert to W/cm² and fluence
    mean_w_cm2 = mean_irr_w_m2 / 1e4
    peak_w_cm2 = peak_irr_w_m2 / 1e4
    fluence = mean_w_cm2 * exposure_s
    uva = fluence * FRAC_UVA
    uvb = fluence * FRAC_UVB
    delta_t = estimate_delta_t_c(mean_irr_w_m2, exposure_s)
    gcr = geometric_concentration_ratio(spec.aperture_diameter_m, spec.secondary_spot_fwhm_m)

    reasons: list[str] = []
    lethal_fluence_ok = fluence >= LETHAL_FLUENCE_PHOTOTHERMAL_J_CM2
    uv_ok = uva >= LETHAL_UV_UVA_J_CM2 or uvb * 50 >= LETHAL_UV_UVA_J_CM2  # UVB weighted loosely
    thermal_safe = delta_t <= SAFE_DISH_DELTA_T_C * 5  # allow high local ΔT estimate; flag extreme

    if not lethal_fluence_ok and not uv_ok:
        reasons.append(
            f"Mean fluence {fluence:.3g} J/cm^2 below photothermal gate "
            f"({LETHAL_FLUENCE_PHOTOTHERMAL_J_CM2} J/cm^2) and UV gates."
        )
    if delta_t > SAFE_DISH_DELTA_T_C * 20:
        reasons.append(
            f"Estimated delta-T {delta_t:.1f} C is extreme; dish/media may fail before controlled exposure."
        )
        thermal_safe = False

    # Go if we can reach a lethal-ish fluence band; short pulses may still pass with high local delta-T estimates
    energy_ok = lethal_fluence_ok or uv_ok
    short_pulse_ok = lethal_fluence_ok and exposure_s <= 5.0
    go = energy_ok and (thermal_safe or short_pulse_ok)

    if go and not reasons:
        reasons.append("Predicted fluence can approach reference lethal bands under modeled assumptions.")
    elif go:
        reasons.append("Borderline: fluence gate passed but review thermal/optics carefully.")
    elif not reasons:
        reasons.append("Failed go/no-go for unspecified reason.")

    return DoseResult(
        collected_power_w=collected,
        focal_power_w=focal_power,
        peak_irradiance_w_cm2=peak_w_cm2,
        mean_spot_irradiance_w_cm2=mean_w_cm2,
        fluence_j_cm2=fluence,
        uv_a_fluence_j_cm2=uva,
        uv_b_fluence_j_cm2=uvb,
        delta_t_estimate_c=delta_t,
        geometric_concentration=gcr,
        fwhm_m=spec.secondary_spot_fwhm_m,
        exposure_s=exposure_s,
        go_no_go=go,
        go_no_go_reasons=tuple(reasons),
    )


def irradiance_profile_gaussian(
    power_w: float, fwhm_m: float, radii_m: list[float]
) -> list[tuple[float, float]]:
    """Return list of (r_m, I_W_per_m2) for a Gaussian focal spot."""
    sigma = fwhm_m / (2.0 * math.sqrt(2.0 * math.log(2.0)))
    i0 = gaussian_peak_from_total_power(power_w, fwhm_m)
    out: list[tuple[float, float]] = []
    for r in radii_m:
        i = i0 * math.exp(-(r**2) / (2.0 * sigma**2))
        out.append((r, i))
    return out


def evaluate_go_no_go(spec: ConcentratorSpec, exposure_s: float) -> DoseResult:
    """Public Stage 1 gate helper."""
    return compute_dose(spec, exposure_s)


if __name__ == "__main__":
    demo = ConcentratorSpec(
        aperture_diameter_m=0.05,
        focal_length_m=0.1,
        optical_efficiency=0.65,
        secondary_spot_fwhm_m=25e-6,
    )
    result = compute_dose(demo, exposure_s=1.0)
    print("Focal power (W):", round(result.focal_power_w, 4))
    print("Peak irradiance (W/cm^2):", round(result.peak_irradiance_w_cm2, 2))
    print("Fluence (J/cm^2):", round(result.fluence_j_cm2, 2))
    print("Delta-T estimate (C):", round(result.delta_t_estimate_c, 1))
    print("Go/no-go:", result.go_no_go)
    for reason in result.go_no_go_reasons:
        print("-", reason)
