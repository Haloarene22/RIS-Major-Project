# Design and Performance Analysis of Reconfigurable Intelligent Surfaces for Indoor Wireless Communication

B.Tech ECE major project | SRM Institute of Science and Technology

**Target:** 5.8 GHz · 1-bit PIN-diode RIS · Ansys HFSS + MATLAB · 3 × 3 array · Simulation only

## Project overview

This project investigates a reconfigurable intelligent surface for indoor wireless links. A copper-patch unit cell on Rogers RO4350B is switched between two reflection states. HFSS is used to characterize the magnitude and phase of the reflected field; MATLAB will use the resulting complex reflection coefficients in a small spherical-wave propagation model.

The design goal is approximately 180° reflection phase separation at 5.8 GHz with low loss in both states. The proposed research extension is angle-aware and loss-aware binary state selection, compared fairly with conventional phase selection and exhaustive search. Its novelty relative to published work and its performance remain to be established.

## Start here

| Resource | What it contains |
| --- | --- |
| [HANDOVER.md](HANDOVER.md) | Which HFSS files to open, validation checklist, and data export workflow |
| [RESULTS_SUMMARY.md](RESULTS_SUMMARY.md) | CSV-verified results, limitations, and duplicate-file review |
| [ROADMAP.md](ROADMAP.md) | Remaining tasks, priorities and acceptance criteria |
| [02_HFSS_Models](02_HFSS_Models/) | Diagnostic, ideal and practical design versions |
| [03_Simulation_Data](03_Simulation_Data/) | Preferred location for the 12 uploaded reflection CSV files |
| [Screenshots](Screenshots/03_Screenshots/) | 39 supporting images and batch notes |
| [Simulation_Results](Simulation_Results/) | Legacy copies of the eight diagnostic CSV files; preserved for history |

## Current status (18 December 2026)

- Diagnostic copper-bridge ON and open-gap OFF models have been simulated, with magnitude and phase exported for Floquet Modes 1 and 2.
- Ideal ON/OFF variants and practical PIN-diode variants V1–V4 are available. V4 is the latest numbered practical pair, not a validated final design.
- At 5.8 GHz, the uploaded diagnostic Mode 2 data gives 62.16° phase separation; practical Mode 2 data gives 73.31°. Both practical magnitudes are above −1 dB in those exports. The exact practical version behind the CSVs has not been established.
- The diagnostic Mode 2 sweep reaches 179.14° at 6.2 GHz, not at the specified 5.8 GHz.
- A validated practical ON/OFF pair, angular response dataset, MATLAB implementation and indoor performance comparison are still pending.
- Hardware fabrication, measurement and experimental validation are future work.

## Software

- Ansys Electronics Desktop Student 2025 R2.4 (as used in the original project README; use a compatible version).
- MATLAB for data processing and array modelling.
- Git, GitHub Desktop or GitHub's website for collaboration.

Download or clone the repository, copy the desired HFSS projects to a local working folder, and follow the [handover](HANDOVER.md). Saved solver results are not included in the current repository; re-solve as needed.

## Primary reference

*Design and SDR Validation of a 5.8 GHz 1-bit Reconfigurable Intelligent Surface With Optimized RF Choke.*

DOI: [10.1109/ACCESS.2025.3624689](https://doi.org/10.1109/ACCESS.2025.3624689)

Full literature review and final report will be added separately. Do not present the reference paper's measured performance as this project's results.

## Collaboration

Keep the original models, screenshots and raw CSVs. Make a new version or branch for every significant change, record the model version and simulation settings with each export, and use descriptive commit messages. Prefer the organized folders for new files. See [ROADMAP.md](ROADMAP.md) for the next work items.
