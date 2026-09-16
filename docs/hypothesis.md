# Hypothesis: Focused Solar Radiation Wholes

## Claim (operationalized)

Concentrating sunlight through a focusing optic creates a localized radiation **whole** (high-irradiance focal volume). When that volume is aimed at a cultured human cell, the cell **dissipates** (loses viability / structural integrity) more than neighboring cells outside the focus.

## Scope

- **In vitro only** — adherent human cell lines (primary plan: HeLa or HEK293).
- **Never** live human subjects or outdoor focusing toward people or animals.
- Wet-lab cell exposure begins only after Stage 1 dose go/no-go and Stage 2 optical metrology succeed.

## Null hypothesis (H0)

Focused solar irradiance causes the **same** damage as an equal fluence (J/cm²) delivered by a defocused / broad-beam solar source over the same ROI energy budget.

In other words: there is **no special “whole” effect** beyond known photothermal and UV photochemical dose (irradiance × time, spectrum-weighted).

## Alternative hypothesis (H1)

Focal geometry produces **extra** localized dissipation beyond what total energy / fluence predicts when compared to a dose-matched defocused control.

## Predicted observables

| Observable | H0 prediction | H1 prediction |
|------------|---------------|---------------|
| Live/dead status of targeted cell | Death only when focal fluence enters known lethal photothermal/UV ranges | Death exceeds that expected from equal-energy defocus |
| Neighbor cells (outside FWHM) | Survive when irradiance is sub-lethal | Survive (spatial specificity still required) |
| Focused vs dose-matched defocus | No significant difference in targeted-cell death rate | Focused arm shows higher death rate at equal total energy |
| Sham (no light) | Baseline death only | Baseline death only |

## Primary endpoint

Membrane-integrity live/dead classification of the **targeted cell** at T+1 h post-exposure (see [preregistration.md](../preregistration.md)).

## Secondary endpoints

- Targeted-cell status at T+0 and T+24 h
- Fraction of neighbors within 2× FWHM that die
- Morphological lysis / detachment on phase-contrast time-lapse
- Optional: IR-filtered vs full-spectrum arm (heat vs UV contribution)

## Decision rule (summary)

See [falsification.md](falsification.md) and [preregistration.md](../preregistration.md) for locked statistical criteria. Brief interpretation:

1. Targeted death **only** when fluence matches known lethal ranges, and focused ≈ defocus → ordinary dose effect; **not** evidence of a novel whole.
2. Focused death **significantly above** dose-matched defocus with equal energy → warrants deeper physics; still not proof of a non-physical mechanism.
3. No difference vs sham after adequate power → practical claim **falsified** under tested conditions.
