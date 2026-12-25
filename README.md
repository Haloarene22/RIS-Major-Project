# Design and Performance Analysis of Reconfigurable Intelligent Surfaces for Indoor Wireless Communication

B.Tech ECE major project | SRM Institute of Science and Technology

**5.8 GHz · 1-bit PIN-diode RIS · Ansys HFSS + MATLAB · 3 × 3 array · Simulation only**

## Raw CSV and AEDT verification — 25 December 2026 (later update)

The intermediate-angle raw exports and seven AEDT definitions are now archived. All preferred 22.5°/37.5° results agree with the screenshots. Use [V7_Angular_5p8GHz_6Angles_MATLAB.csv](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_6Angles_MATLAB.csv) and [V7_Angular_FullSweep_6Angles.csv](04_MATLAB_Simulation/Data/V7_Angular_FullSweep_6Angles.csv) for the full-precision six-angle extension (972 sweep rows). The [four-angle baseline](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_MATLAB.csv) remains unchanged for independent holdout testing and reproducibility. See [raw verification note](HFSS_Intermediate_Angle_CSV_Verification.md) for settings and errors. The earlier screenshot-derived six-angle CSV and report remain historical. No new MATLAB or hardware results are claimed.

## Earlier update — 25 December 2026: intermediate angles

The 22.5° and 37.5° ON/OFF simulations have converged, with an additional 37.5° OFF verification at target Delta S=0.015. New results are screenshot-derived pending raw exports and AEDT files. See [validation report](HFSS_Intermediate_Angle_Validation.md), [six-angle provisional CSV](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_6Angles_Preliminary.csv) and [screenshots](Screenshots/03_Screenshots/V7_Intermediate_Validation/). Original four-angle and full-sweep datasets remain unchanged for reproducibility. OFF interpolation at 37.5° differs by ~1.405 dB and 14.77°; further angular consistency checks are needed. No new MATLAB simulation or hardware validation claimed.

## Start here — MATLAB teammate

The V7 unit-cell characterization is complete for the planned four incidence angles (0°, 15°, 30°, 45°, phi = 0°). The next priority is the MATLAB spherical-wave model and binary-state optimization. **Do not restart from V4 or repeat the HFSS work just to begin MATLAB.**

1. Clone/download the latest `main` branch (repository access required).
2. Read [HANDOVER.md](HANDOVER.md) and [MATLAB start guide](04_MATLAB_Simulation/README.md).
3. Open MATLAB, change Current Folder to `04_MATLAB_Simulation`, and run `run_stage1_import`.
4. Continue on a `matlab-array` branch following [ROADMAP.md](ROADMAP.md).

| Resource | Purpose |
| --- | --- |
| [MATLAB-ready 5.8 GHz CSV](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_MATLAB.csv) | Four angle rows, surface-referenced complex ON/OFF coefficients |
| [Full sweep CSV](04_MATLAB_Simulation/Data/V7_Angular_FullSweep.csv) | 648 state/angle/frequency records, 4–8 GHz; check mode flag |
| [V7 raw exports and provenance](03_Simulation_Data/04_V7_Angular_Characterization/README.md) | Original CSVs and resolved 0° OFF discrepancy |
| [V7 HFSS models](02_HFSS_Models/05_Practical_V7_Models/) | Baseline, successful angular projects, separate unsuccessful run |
| [RESULTS_SUMMARY.md](RESULTS_SUMMARY.md) | Current V7 results and historical comparisons |
| [ROADMAP.md](ROADMAP.md) | Tasks, priorities, acceptance criteria |

## Four-angle baseline status (19 December 2026)

- V7 practical ON/OFF models: eight angular runs reported converged in HFSS with 10 modes, max delta S target 0.02, three consecutive passes.
- At 5.8 GHz phase separation is 149.40–151.51° over the tested angles, not the ideal 180°. ON reflection magnitude is approximately −0.07 dB; OFF decreases from approximately −2.35 to −3.85 dB as angle increases.
- The verified OFF 0° ten-mode repeat AEDT and full-precision CSVs are now archived; both datasets are updated. All 648 sweep records use ten modes. Solved-result folders were not supplied.
- The surface reference correction assumes a 14.965 mm port-to-copper-top distance. The input data are already corrected; do not correct them twice.
- MATLAB work is on the teammate's branch; rerun with the updated input. Prioritize separate ideal and realistic spherical-wave models under matched geometry and normalization, then coverage across receiver positions. No new MATLAB results claimed here.
- The proposed angle-aware, loss-aware binary optimization is a research direction; novelty and improvement versus baselines are not yet demonstrated. Hardware fabrication and experimental validation are future work.

## Software and collaboration

Ansys Electronics Desktop Student 2025 R2.4 was used for HFSS. MATLAB is required for the next stage; the provided import script uses base MATLAB. Git or GitHub Desktop can be used for collaboration. This repository contains project definitions and CSVs, not full solved-result folders.

Keep raw HFSS data unchanged. Work on a new branch, commit MATLAB source and reproducible result files, document assumptions, and review before merging. Earlier models/data remain in their original folders; see the results summary for historical evidence.

## Primary reference

*Design and SDR Validation of a 5.8 GHz 1-bit Reconfigurable Intelligent Surface With Optimized RF Choke.* DOI: [10.1109/ACCESS.2025.3624689](https://doi.org/10.1109/ACCESS.2025.3624689).

Do not present the reference paper's measured performance as this project's results.
