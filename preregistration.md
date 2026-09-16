# Preregistration: Focused Solar Radiation Wholes (In Vitro)

**Status:** Locked for confirmatory analysis once Stage 3 data collection begins.  
**Do not** change primary endpoint, arms, or alpha after unblinding confirmatory data. Exploratory analyses must be labeled exploratory.

## Study title

Test of whether a focused solar (or solar-simulator) radiation whole dissipates a targeted cultured human cell beyond ordinary dose effects.

## Hypotheses

- **H0 (ordinary dose):** Targeted-cell death rate at T+1 h does not differ between focused and dose-matched defocus arms (equal total energy ±10%).
- **H1 (geometry / whole signal):** Focused arm death rate exceeds dose-matched defocus at T+1 h.
- **Practical efficacy vs sham:** Focused arm death rate exceeds sham at T+1 h (necessary for any actionable claim).

Definitions: [docs/hypothesis.md](docs/hypothesis.md), [docs/glossary.md](docs/glossary.md), [docs/falsification.md](docs/falsification.md).

## Design

| Element | Choice |
|---------|--------|
| Model system | Adherent HeLa or HEK293 on optical-bottom dish / coverslip |
| Arms | Focused, dose-matched defocus, sham; optional IR-filtered |
| Randomization | Arm order randomized within session; coded dish IDs |
| Blinding | Scoring blinded to arm when images are batch-coded |
| Primary endpoint | Binary live/dead of targeted cell at **T+1 h** |
| Secondary | T+0, T+24 h; neighbor dead fraction in 1–2× FWHM annulus; morphology |

## Sample size (default lock)

**n = 24 targeted cells per arm** (focused, defocus, sham) unless a formal power calculation is substituted **before** first confirmatory exposure.

Rationale: detects a large absolute difference (e.g. 50% vs 15% death) at α = 0.05 with approximate power ≥ 0.8 under two-proportion assumptions. Optional IR-filtered arm may use n ≥ 12 exploratory.

Stopping: if biosafety or optical stop criteria fire; or if Stage 2 metrology fails mid-study (pause, do not reinterpret primary).

## Statistical analysis plan

Software: `analysis/viability.py`.

1. Exclude unscorable cells; report exclusions.
2. For each arm: death rate with Wilson 95% CI.
3. Primary confirmatory tests (two-sided α = 0.05, two-proportion z / normal approximation):
   - Focused vs sham
   - Focused vs dose-matched defocus
4. Secondary: defocus vs sham; neighbor dead-fraction means; optional IR-filtered contrasts (exploratory unless n locked above).
5. No multiple-comparison adjustment for the two primary contrasts (pre-declared). Secondary tests labeled secondary.

## Interpretation rules (locked)

| Result | Interpretation label |
|--------|----------------------|
| Focused not > sham (p ≥ α) | **FALSIFY_PRACTICAL** — claim fails under tested conditions |
| Focused > sham, focused ≈ defocus (p ≥ α on focused vs defocus) | **ORDINARY_DOSE** — known photothermal/UV focusing; not a novel whole |
| Focused > sham and focused > defocus (p < α) | **GEOMETRY_SIGNAL** — geometry-dependent excess; deepen physics; not proof of non-physical mechanism |
| High targeted death, low neighbor death | **SPATIAL_SPECIFICITY** (supportive descriptive) |
| High neighbor death | **SPATIAL_BROAD** — spillover / oversized focus |

## Reporting

- Effect sizes (rate differences) and 95% CIs for all primary contrasts
- Full arm counts, exclusions, fluence / energy logs
- All null results
- Link Stage 1 model outputs and Stage 2 focus-map JSON used for presets

## Out of scope (still)

No human subjects, animals, clinical claims, or outdoor focusing toward organisms.
