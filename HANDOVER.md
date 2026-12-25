# Team handover — 19 December 2026

## Raw CSV and AEDT verification — 25 December 2026 (later update)

The intermediate-angle raw exports and seven AEDT definitions are now archived. All preferred 22.5°/37.5° results agree with the screenshots. Use [V7_Angular_5p8GHz_6Angles_MATLAB.csv](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_6Angles_MATLAB.csv) and [V7_Angular_FullSweep_6Angles.csv](04_MATLAB_Simulation/Data/V7_Angular_FullSweep_6Angles.csv) for the full-precision six-angle extension (972 sweep rows). The [four-angle baseline](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_MATLAB.csv) remains unchanged for independent holdout testing and reproducibility. See [raw verification note](HFSS_Intermediate_Angle_CSV_Verification.md) for settings and errors. The earlier screenshot-derived six-angle CSV and report remain historical. No new MATLAB or hardware results are claimed.

## Earlier update — 25 December 2026: intermediate angles

The 22.5° and 37.5° ON/OFF simulations have converged, with an additional 37.5° OFF verification at target Delta S=0.015. New results are screenshot-derived pending raw exports and AEDT files. See [validation report](HFSS_Intermediate_Angle_Validation.md), [six-angle provisional CSV](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_6Angles_Preliminary.csv) and [screenshots](Screenshots/03_Screenshots/V7_Intermediate_Validation/). Original four-angle and full-sweep datasets remain unchanged for reproducibility. OFF interpolation at 37.5° differs by ~1.405 dB and 14.77°; further angular consistency checks are needed. No new MATLAB simulation or hardware validation claimed.

## Responsibilities and immediate next step

Aareen has completed the planned V7 HFSS runs and uploaded their models and exports. The next task is separate ideal and realistic MATLAB channel comparisons under matched geometry and multi-position coverage, not new HFSS geometry tuning. Merge the latest main into the working branch before rerunning. Confirm repository access with Aareen (private repository) before starting; no access permissions have been changed.

1. Clone or download latest `main`. If using ZIP, extract it to a writable folder. For collaboration, clone or use GitHub Desktop and create a branch called `matlab-array`.
2. Open MATLAB and set Current Folder to `04_MATLAB_Simulation`.
3. Run `run_stage1_import`. Read [MATLAB README](04_MATLAB_Simulation/README.md) for exact next tasks, equations, tests and deliverables.
4. Commit source, configuration and results to your own branch and let Aareen review before merging.

## Required input

- [V7_Angular_5p8GHz_MATLAB.csv](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_MATLAB.csv): primary input (four rows); columns `theta_deg`, `on_gamma_real`, `on_gamma_imag`, `off_gamma_real`, `off_gamma_imag` contain the surface coefficients.
- [V7_Angular_FullSweep.csv](04_MATLAB_Simulation/Data/V7_Angular_FullSweep.csv): use for frequency plots; all 648 records now use ten modes.
- [Raw export notes](03_Simulation_Data/04_V7_Angular_Characterization/README.md): exact file provenance. The exact verified 0° OFF ten-mode repeat (−2.34967613844056 dB, 153.798250838777° port phase) replaces the earlier provisional marker. Preserve old results as historical.
- [V7 models](02_HFSS_Models/05_Practical_V7_Models/): project files (no saved solver result folders). The failed OFF 45° run is clearly separated from FreshMesh.

## Fixed project parameters

- Frequency 5.8 GHz; 3 × 3 array, 28 mm pitch; substrate Rogers RO4350B, thickness 1.524 mm, nominal copper thickness 0.035 mm.
- V7 patch X length 11 mm each, width 12.36 mm, gap 1.5 mm. Diode sheet spans x = −1 to +0.5 mm, y = −0.5 to +0.5 mm, z = 1.559 mm. Use actual CAD geometry instead of stale variation parameters.
- ON: series 2 Ω + 0.6 nH; OFF: parallel 5 kΩ and 0.15 pF. Simplified assumed diode model, not a manufacturer-validated package model.
- TM00 (Mode 2), phi = 0°, theta sampled at 0°, 15°, 30°, 45°. 10 Floquet modes; fundamental TE00/TM00 selected for mesh refinement.
- Reference plane assumed at copper top, d = 14.965 mm below port. Use the already surface-corrected coefficients and e^(-jkr) propagation; don't double-count port air phase.
- This is a periodic unit-cell approximation for a finite nine-element array; mutual coupling, full azimuth/polarization dependence, element patterns and room multipath have not been characterized.

## What to deliver

1. Reproducible parameterized spherical-wave 3 × 3 channel and documented coordinates.
2. First compare separate ideal lossless 1-bit (+1/−1) and realistic complex-reflection models under identical geometry and common normalization. Only after that, fixed-state comparisons (all ON, all OFF), conventional phase-only, loss-aware angle-independent, angle-aware phase-only (optional ablation), angle-and-loss-aware method and exhaustive 512-state benchmark.
3. For practical algorithm comparisons only, evaluate every selected configuration under the SAME practical angle-dependent model; report the objective and normalize consistently. Report exhaustive optimality gap, computation time/number of evaluated states, and representative normalized power plots.
4. Distinguish fixed configuration coverage maps from per-receiver re-optimized upper bounds. No calibrated real-room dBm or SNR claims without the required link and noise model.
5. Save scripts, output tables, figures, a short results note and assumptions. Update [RESULTS_SUMMARY.md](RESULTS_SUMMARY.md) only after running reproducible MATLAB tests.

## HFSS maintenance only (if necessary)

Use the V7 angular models instead of older V4/V5 examples. Preserve models and CSVs; if rerunning, verify geometry/contact, RLC type and units, mode, angles, port plane, convergence and sweep. The failed 45° OFF run hit the Student Edition mesh cap; a fresh initial mesh converged at 30,079 elements. Don't relax convergence or silently change geometry. The existing V7 results are sufficient to begin MATLAB without HFSS installed. Historical designs remain available for comparisons, not the current baseline.
