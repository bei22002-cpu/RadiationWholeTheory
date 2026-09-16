# Protocol: In-Vitro Cell Exposure

**Stage:** 3  
**Prerequisites:** Stage 1 go/no-go pass; Stage 2 focus map pass (FWHM ≤ 50 µm); institutional biosafety approval; [docs/ethics.md](../docs/ethics.md).  
**Primary endpoint:** Live/dead (membrane integrity) of the targeted cell at **T+1 h**.

## Cell system

| Parameter | Plan default |
|-----------|----------------|
| Line | HeLa or HEK293 (adherent) |
| Substrate | Optical-bottom dish or #1.5 coverslip in holder matching Stage 2 geometry |
| Confluence | Sparse enough to identify single-cell ROIs (≈ 20–40% confluence) |
| Media | Standard complete media; volume documented; avoid bubbles in beam path |

## Experimental arms

| Arm | Description |
|-----|-------------|
| **Focused** | Stage 2 `focused` preset aimed at one cell centroid |
| **Dose-matched defocus** | Stage 2 `defocus_dose_matched` preset; same total energy \(E = P \cdot t\) ±10% |
| **Sham** | Identical staging/timing; beam blocked or source off |
| **IR-filtered (optional)** | Focused arm with IR-blocking filter to separate heat vs UV/vis contribution |

Randomize arm order per session; operator scoring blinded to arm where feasible (coded dish IDs).

## Exposure procedure

1. Equilibrate cultures to exposure temperature; record incubator and bench temps.
2. Mount dish on stage; locate candidate cell; record phase-contrast image (T−pre).
3. Align focus peak to cell centroid using Stage 2 coordinates / fiducials.
4. Deliver exposure per preset; log \(P\), \(t\), ND, spectrum mode, dish temperature.
5. Return to incubator (or remain on stage for immediate T+0 imaging as designed).
6. At T+0, T+1 h, T+24 h: phase image + live/dead stain per kit SOP (primary decision at T+1 h).

**Stop criteria:** dish/media boil, smoke, uncontrolled beam, cell-culture contamination event, any protocol deviation that risks safety → abort session and document.

## Live/dead scoring

- Follow commercial live/dead kit instructions (calcein-AM / ethidium homodimer or equivalent).
- **Targeted cell:** centroid nearest measured focus peak.
- **Neighbors:** centroids between 1× and 2× FWHM from focus peak (see [docs/glossary.md](../docs/glossary.md)).
- Binary outcome per cell: live / dead / unscorable (exclude unscorable from primary analysis; report count).
- Prefer automated ROI masks; if manual, two raters or blinded single rater.

## Sample size

Use the pre-registered n in [preregistration.md](../preregistration.md). Do not peek at confirmatory analyses before lock.

## Data logging

Record each exposure as one row in `data/raw/exposures.csv` with columns compatible with `analysis/viability.py`:

```text
exposure_id,arm,session,cell_id,targeted_dead_t1h,neighbor_dead_frac_t1h,fluence_j_cm2,total_energy_j,fwhm_um,notes
```

Raw images under `data/raw/images/<exposure_id>/` (binaries gitignored).

## Pass into Stage 4

Dataset complete for pre-registered n (or documented stopping rule), arms labeled, blinding codes sealed until analysis lock.
