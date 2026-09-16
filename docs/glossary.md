# Glossary

Operational definitions for this research program. If a term is used in protocols or analysis, it means what is written here.

## Radiation whole

A **localized high-irradiance focal volume** produced by concentrating sunlight (or a solar simulator) through focusing optics.

For measurement and modeling, a whole is characterized by:

- Peak irradiance \(I_0\) (W/cm²) at the focal plane
- Spatial profile \(I(r)\) (assumed approximately Gaussian unless measured otherwise)
- Full width at half maximum (FWHM) of \(I(r)\)
- Exposure duration \(t\) and resulting fluence \(F = I \cdot t\) (J/cm²)
- Spectrum (full solar vs IR-filtered, etc.)

Until a distinct measurable field quantity (beyond irradiance / fluence / spectrum) is defined and instrumented, experiments test ordinary focused photothermal/photochemical effects. A future extension may add a topological or field construct; it must be written as a measurable quantity before Stage 3 claims novelty beyond dose.

## Magnifying rays

Sunlight (or solar-simulator output) collected by an aperture and redirected/concentrated by refractive or Fresnel optics so that power from a larger area is delivered into a smaller focal spot. Optical efficiency \(\eta\) accounts for reflection, absorption, and geometric fill losses.

## Dissipate / dissipation

Measurable loss of cell viability or structural integrity within a pre-defined observation window:

- **Primary operationalization:** loss of membrane integrity on live/dead staining (dead = membrane-compromised).
- **Secondary:** cell lysis, fragmentation, or detachment visible on phase-contrast imaging.

“Dissipate” does **not** mean mystical disappearance without a measurable remnant or stain outcome.

## Target volume / ROI

The focal region intended to overlap a single adherent cell:

- Ideal FWHM ≤ cell diameter (~10–20 µm for many mammalian lines)
- Stage 2 success gate: measured FWHM ≤ ~50 µm
- **Targeted cell:** the cell whose centroid lies nearest the measured focus peak at exposure time
- **Neighbor cells:** cells with centroids between 1× and 2× FWHM from the focus peak (unless a protocol amends this)

## Fluence

Time-integrated irradiance at a point: \(F = \int I(t)\,dt\). For constant irradiance, \(F = I \cdot t\). Units: J/cm².

## Dose-matched defocus

Control condition delivering approximately the **same total optical energy** into a larger spot (or lower peak irradiance) so that mean fluence over a defined ROI matches the focused arm’s energy budget, isolating geometry/peak effects from total energy.

## Sham

Identical handling, staging, and timing with the beam blocked or source off; no intentional optical exposure.

## Go / no-go (Stage 1)

Model-based gate: predicted focal fluence at temperatures and exposure times that keep dish/optics within safe limits must be able to approach published lethal photothermal or UV ranges for mammalian cells; otherwise revise optics or conclude magnified-sun alone is implausible for the claim.
