# Remaining project roadmap

Target submission: **20 December 2026**. Prioritize reproducible evidence and honest limitations over claiming an ideal switching result or unverified novelty.

## Status (19 December)

- [x] Diagnostic and practical HFSS design iterations through V7.
- [x] Four planned incidence angles, ON/OFF: eight runs reported converged.
- [x] Upload raw CSVs, AEDT projects and angle-dependent consolidated tables.
- [x] Document the 0° OFF mismatch and provisional screenshot marker, reference correction and limits.
- [x] Supply MATLAB starter import/validation script (not yet run in MATLAB here).
- [ ] Teammate runs import locally and implements array geometry / channel.
- [ ] Compare conventional, loss-aware, angle-aware and exhaustive methods under same channel.
- [ ] Produce figures, reproducible result tables, report and presentation.
- [x] Recover exact ten-mode OFF 0° CSV pair and AEDT; regenerate consolidated tables.
- [ ] Main guide priority: separate ideal and realistic power/coverage comparison under matched geometry, reevaluated using the verified input.

## Suggested team split

| When | Aareen | MATLAB teammate |
| --- | --- | --- |
| 18 Dec / immediate | Share repo access if needed, verify source notes; prepare HFSS figures | Clone main, branch matlab-array, run import and build geometry/channel |
| 19 Dec / P0 | Prepare unit-cell results and report methods | Complete 512-state enumeration, baselines, proposed method, target power results |
| 19 Dec / P1 | OFF 0° verified; do not re-tune V7 | Generate fixed-state and per-location upper-bound maps if time permits, note limitations |
| 20 Dec / P0 | Joint review: verify figures and calculations, assemble submission | Rerun from clean checkout; commit scripts, config, results and figures |

## MATLAB acceptance criteria

See [MATLAB implementation guide](04_MATLAB_Simulation/README.md) for exact inputs, algorithm specifications, and tests.

- Import the 5.8 GHz table and validate coefficient magnitude, phase and angle metadata.
- Use exact spherical Tx–element and element–Rx distances and an explicit model convention; practical 10-mode target coefficients, no additional port phase correction.
- Use only the characterized theta range and document the phi=0 approximation for a 3D grid. Do not silently extrapolate.
- Use one common practical evaluation channel for each method and exhaustive search. Exact optimum >= any heuristic; compare all ON/OFF, angle-independent phase-only and magnitude-aware, angle-dependent phase-only (optional), angle-and-loss-aware.
- Save 512 objective values and winning state, state convention, geometry, normalization, runtime and plots. No unsupported real-room absolute power or SNR.
- Link any results to source input revision. Historical results using the rounded marker must be rerun using verified input.

## Deadline fallback

Complete one deterministic target-link comparison and exhaustive benchmark first. If room-grid coverage or the proposed heuristic is unfinished, report it as pending rather than claiming improvement. If the model does not show a benefit, report actual results. Larger arrays, full-wave finite-array validation, hardware fabrication and experimental measurements are future work.
