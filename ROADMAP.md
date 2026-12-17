# Remaining project roadmap

Target submission: **20 December 2026** (guide's requested deadline). This is a proposed short-term plan, not a guarantee that every simulation will finish by that date. Prioritize a reproducible and honest simulation report over claiming an unverified target.

## Status checklist

- [x] Create and iterate the HFSS unit cell.
- [x] Simulate diagnostic bridge/open-gap states and export both mode reports.
- [x] Create practical diode model variants and export an initial practical reflection dataset.
- [x] Upload models, CSVs and supporting screenshots.
- [x] Document CSV-derived baseline and handover.
- [ ] Establish a matched, converged practical ON/OFF pair and record model metadata.
- [ ] Optimize/validate 5.8 GHz response (or document the best attainable results and differences from the goal).
- [ ] Export angular response at 5.8 GHz.
- [ ] Implement the 3 × 3 spherical-wave MATLAB model.
- [ ] Compare conventional, loss-aware, angle-aware and exhaustive methods on the same channel.
- [ ] Complete report, citation checks and review material.

## Priority schedule

| Date / priority | Proposed responsibilities | Deliverable |
| --- | --- | --- |
| 18 Dec — P0 | HFSS teammate: audit and re-export matched practical states; Aareen/MATLAB teammate: implement CSV import and preliminary normal-incidence array baseline in parallel | New documented raw CSV pair; MATLAB script skeleton and phase/magnitude plot |
| 19 Dec — P1 | HFSS teammate: limited geometry tuning then angular sweep if time permits; MATLAB teammate: evaluate binary configurations and baseline comparisons | Confirmed 5.8 GHz table, angle-dependent dataset if completed, comparison figures |
| 20 Dec — P0 | Team: reproduce results, check assumptions, assemble report/PPT and record limitations | Submission-ready evidence and remaining-work list |

Suggested split is flexible; no teammate has been assigned without their agreement. Start with the existing [handover](HANDOVER.md), not a new unit cell from scratch. Confirm that HFSS can run on the participating computer.

## HFSS acceptance criteria

- Use identical model geometry, material and solver setup for both states except for the intentional switching impedance.
- Document convergence, diode units, polarization and reference plane.
- Prefer separation near 180° (screen ≥160°) with each co-polar magnitude ≥−1 dB at 5.8 GHz. If not reached, report actual values. Do not silently move the operating frequency.
- For angular study, collect 0°, 15°, 30°, 45° at one clearly documented azimuth initially; verify propagating Floquet orders and mode identity.

## MATLAB implementation plan

1. Read and align the raw frequency CSVs; verify units and calculate circular phase separation. At 5.8 GHz construct Gamma_ON and Gamma_OFF = 10^(dB/20) × exp(j × phase_rad). Use actual exports, not assumed unit reflection or ideal 180° separation, for the practical model.
2. Define a 3 × 3 planar RIS with the verified unit-cell pitch, transmitter and receiver positions, wavelength and a common phase convention. Form the per-element spherical-wave term using exact Tx→element and element→Rx distances. Document any direct path, pattern, path-loss normalization and assumptions, including neglected room multipath and element coupling.
3. Compute a conventional phase-only binary configuration, a magnitude-aware configuration (using actual amplitudes), and an angle-aware/loss-aware configuration if valid angle data are available. To isolate effects, use consistent geometry, polarization, input power and objective across methods. Include an angle-independent practical baseline.
4. Enumerate all 2^9 = 512 configurations as the exact reference for the chosen objective and model. Check that any heuristic's objective cannot exceed exhaustive search under identical assumptions; if it does, debug the definitions.
5. Plot normalized received power at a selected target and optionally over an indoor receiver grid. Keep fixed-state coverage (one configuration retained across the grid) separate from per-location optimized upper-bound maps. Do not report absolute dBm or coverage improvement in a real room without a calibrated model.
6. Save scripts, raw exports, figures and assumptions in a new organized MATLAB folder; record exact input versions. No MATLAB results exist in the repository at this audit.

## Submission fallback

If the practical optimization or angular simulations cannot be completed reliably by the deadline, report the verified diagnostic and preliminary practical values at 5.8 GHz, and demonstrate the small MATLAB model with those preliminary angle-independent coefficients. Label angle-aware analysis pending; a synthetic angle sensitivity example, if included, must be labelled synthetic rather than HFSS evidence. State the limitations in the abstract, figures and conclusions.

## Research extension and future work

The proposed angle- and loss-aware binary selection is a research direction, not yet demonstrated novelty. Review existing RIS unit-cell and near-field channel optimization literature, compare the precise objective and constraints, and document differences. A publishable claim requires verified data, fair baselines, reproducibility and a literature gap. Fabrication, bias-network design, SDR validation and larger arrays are future work.
