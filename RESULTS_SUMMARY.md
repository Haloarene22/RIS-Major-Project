# Simulation results summary

**Updated:** 19 December 2026. Current V7 figures are derived from HFSS reports and exported CSVs, not hardware measurements or newly solved models.

## Raw CSV and AEDT verification — 25 December 2026 (later update)

The intermediate-angle raw exports and seven AEDT definitions are now archived. All preferred 22.5°/37.5° results agree with the screenshots. Use [V7_Angular_5p8GHz_6Angles_MATLAB.csv](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_6Angles_MATLAB.csv) and [V7_Angular_FullSweep_6Angles.csv](04_MATLAB_Simulation/Data/V7_Angular_FullSweep_6Angles.csv) for the full-precision six-angle extension (972 sweep rows). The [four-angle baseline](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_MATLAB.csv) remains unchanged for independent holdout testing and reproducibility. See [raw verification note](HFSS_Intermediate_Angle_CSV_Verification.md) for settings and errors. The earlier screenshot-derived six-angle CSV and report remain historical. No new MATLAB or hardware results are claimed.

### Full-precision six-angle table

| Theta (deg) | ON dB | OFF dB | ON port phase (deg) | OFF port phase (deg) | Circular separation (deg) |
|---:|---:|---:|---:|---:|---:|
| 0 | -0.073104 | -2.349676 | -56.256296 | 153.798251 | 149.945454 |
| 15 | -0.072884 | -2.466092 | -50.031644 | 160.159771 | 149.808584 |
| 22.5 | -0.070715 | -2.639328 | -42.329781 | 164.921841 | 152.748378 |
| 30 | -0.070465 | -2.894710 | -31.847447 | 178.756148 | 149.396405 |
| 37.5 | -0.069520 | -3.397698 | -18.852420 | 178.489730 | 162.657851 |
| 45 | -0.070042 | -3.851703 | -3.957885 | 147.549911 | 151.507796 |

## Earlier update — 25 December 2026: intermediate angles

The 22.5° and 37.5° ON/OFF simulations have converged, with an additional 37.5° OFF verification at target Delta S=0.015. New results are screenshot-derived pending raw exports and AEDT files. See [validation report](HFSS_Intermediate_Angle_Validation.md), [six-angle provisional CSV](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_6Angles_Preliminary.csv) and [screenshots](Screenshots/03_Screenshots/V7_Intermediate_Validation/). Original four-angle and full-sweep datasets remain unchanged for reproducibility. OFF interpolation at 37.5° differs by ~1.405 dB and 14.77°; further angular consistency checks are needed. No new MATLAB simulation or hardware validation claimed.

### Provisional six-angle table at 5.8 GHz

| Theta (deg) | ON dB | OFF dB | ON port phase (deg) | OFF port phase (deg) | Circular separation (deg) | Source |
|---:|---:|---:|---:|---:|---:|---|
| 0 | -0.0731 | -2.3497 | -56.2563 | 153.7983 | 149.9455 | CSV |
| 15 | -0.0729 | -2.4661 | -50.0316 | 160.1598 | 149.8086 | CSV |
| 22.5 | -0.0707 | -2.6393 | -42.3298 | 164.9218 | 152.7484 | Screenshot |
| 30 | -0.0705 | -2.8947 | -31.8474 | 178.7561 | 149.3964 | CSV |
| 37.5 | -0.0695 | -3.3977 | -18.8524 | 178.4897 | 162.6579 | Screenshot |
| 45 | -0.0700 | -3.8517 | -3.9579 | 147.5499 | 151.5078 | CSV |

## Original four-angle V7 at 5.8 GHz — 10-mode angular characterization

| Theta (phi = 0°) | ON magnitude (dB) | OFF magnitude (dB) | ON raw phase (°) | OFF raw phase (°) | Circular separation (°) |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 0° | −0.073104 | −2.349676 | −56.256296 | 153.798251 | 149.9455 |
| 15° | −0.072884 | −2.466092 | −50.031644 | 160.159771 | 149.8086 |
| 30° | −0.070465 | −2.894710 | −31.847447 | 178.756148 | 149.3964 |
| 45° | −0.070042 | −3.851703 | −3.957885 | 147.549911 | 151.5078 |

The exact 0° OFF ten-mode repeat CSVs and AEDT have now been received. The earlier two-mode CSVs and rounded ten-mode screenshot markers are historical and preserved separately from the current consolidated dataset.

| Theta | ON final max delta S | OFF final max delta S |
| ---: | ---: | ---: |
| 0° | 0.0083013 | 0.0086405 |
| 15° | 0.010158 | 0.011362 |
| 30° | 0.0093472 | 0.0094108 |
| 45° | 0.009666 | 0.015509 |

All eight runs reported convergence to max delta S <= 0.02 for three consecutive passes. The new 0° OFF repeat converged in 54 passes at 49,051 elements. The 45° OFF FreshMesh run used 30,079 elements after the prior mesh-limit failure. The repository contains AEDT project files and exported CSVs, not solved-result folders. These statements are based on the supplied screenshots.

## Surface coefficients for MATLAB

| Theta | Gamma ON (real + j imag) | Gamma OFF (real + j imag) |
| ---: | --- | --- |
| 0° | −0.877173 + j0.462467 | 0.762394 + j0.030025 |
| 15° | −0.870003 + j0.475871 | 0.752565 + j0.019888 |
| 30° | −0.847390 + j0.515593 | 0.716524 − j0.008939 |
| 45° | −0.796818 + j0.590832 | 0.270751 − j0.581919 |

Use full precision from [5.8 GHz data](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_MATLAB.csv). The de-embedding correction assumes the port is at the top of the air box and uses Gamma_surface = Gamma_port × exp(j × 2k0d cos(theta)), d = 14.965 mm, e^(-jkr) convention. The correction does not affect phase separation or amplitude at a given angle. Absolute cross-angle phases require consistent reference plane. See [provenance](03_Simulation_Data/04_V7_Angular_Characterization/README.md).

**Interpretation:** 149.40–151.51° separation over the sampled angles, with roughly 98.3–98.4% ON same-mode power; OFF same-mode power falls from about 58.2% to 41.2%. This motivates angle/loss modeling but does not establish an optimization benefit. Same-mode power deficit is not necessarily absorption. The ideal 180°/low-loss target is not achieved. The V7 two-mode baseline sampled near 179.39° at 5.85 GHz, not the target 5.8 GHz.

## Historical audit (pre-V7; preserved for comparison)

**Earlier audit (before V6/V7 upload):** 18 December 2026. Values below are calculated from the uploaded CSVs, not newly solved HFSS results. The 12 CSV files in [03_Simulation_Data](03_Simulation_Data/) contain 81 frequency points each from 4 to 8 GHz at 0.05 GHz intervals. The reports use diagonal Floquet S-parameters for Modes 1/2 (practical files: Mode 2).

### Historical results at 5.8 GHz

| Dataset | ON magnitude (dB) | OFF magnitude (dB) | ON phase (°) | OFF phase (°) | Circular phase separation (°) |
| --- | ---: | ---: | ---: | ---: | ---: |
| Diagnostic Mode 1 | −0.9698 | −0.9632 | 123.5955 | 120.1774 | 3.4181 |
| Diagnostic Mode 2 | −0.0114 | −0.2375 | −49.7770 | −111.9320 | 62.1551 |
| Practical Mode 2 (version unverified) | −0.1581 | −0.4230 | −61.0453 | 12.2609 | 73.3062 |

Source folders: [Diagnostic ON](03_Simulation_Data/01_Diagnostic_ON/), [Diagnostic OFF](03_Simulation_Data/02_Diagnostic_OFF/), [Practical results](03_Simulation_Data/03_Practical_Results/).

Circular phase separation is the shortest angular distance, in [0°, 180°]. Formula: abs(mod(phi_ON − phi_OFF + 180, 360) − 180) in MATLAB. Reflection amplitude is 10^(magnitude_dB/20). These are co-polar reflection magnitudes, not measured link insertion loss.

### Historical frequency sweep findings

| Dataset / criterion | Frequency (GHz) | Phase difference (°) | ON mag (dB) | OFF mag (dB) |
| --- | ---: | ---: | ---: | ---: |
| Diagnostic Mode 1, largest phase difference | 5.75 | 3.4194 | −0.9627 | −0.9700 |
| Diagnostic Mode 2, largest phase difference | 6.20 | 179.1359 | −0.0176 | −0.7331 |
| Practical Mode 2, largest phase difference | 5.40 | 168.1103 | −0.0954 | −1.9237 |
| Practical Mode 2, largest difference with both magnitudes ≥ −1 dB | 5.60 | 99.4153 | −0.1197 | −0.9059 |

All rows are discrete sampled results, not interpolated extrema. Suggested screening targets for optimization are phase separation ≥160° and both co-polar magnitudes ≥−1 dB, ideally approaching 180° at **5.8 GHz**. These are proposed project targets rather than a pass/fail standard from the reference paper. Only the diagnostic Mode 2 sweep meets both screening thresholds at any sampled frequency (two samples), and not at 5.8 GHz. No point in the uploaded practical sweep satisfies both criteria.

**Interpretation:** Mode 2 is a promising starting polarization; ideal/diagnostic behavior near 6.2 GHz suggests the switching mechanism can provide strong phase contrast away from the target. The practical results are nonideal and must not be described as a final 180° RIS.

### Historical models and screenshot evidence

- The original README records successful diagnostic convergence; convergence should be checked again on the exact file/solution used for final exports.
- Ideal V5 and practical V1–V4 are experimental iterations. V4 is latest by numbering but that alone does not establish best performance.
- Practical CSV headers identify the reported mode but do not identify a model version, scan angle, complete impedance settings or solver reference plane. Do not assign those CSVs to V4 (or any other version) on filename alone.
- Earlier screenshots include trial phase and magnitude markers, geometry and convergence evidence. The [Batch2](Screenshots/03_Screenshots/Batch2_Notes.txt) and [Batch3](Screenshots/03_Screenshots/Batch3_Notes.txt) notes explicitly warn that some plot versions/state labels are unverified. A title labelled OFF is not proof of an OFF-state impedance. An earlier interpretation mixing an OFF-labelled V3 plot with a V2 ON result must not be used as a matched V2 result.
- Before final reporting, re-solve and export matched ON/OFF files with settings and provenance. Check convergence, mode alignment, diode contact and topology, reference plane, cross-polarization and angular behavior.

### Historical repository inventory and duplicate review

The organized model folder contains 17 AEDT files: 2 diagnostic, 7 ideal, 6 practical experimental (V1–V3) and 2 practical latest (V4). There are six additional historical AEDT files in the root. The organized data directory contains 12 CSVs and the legacy directory contains eight diagnostic CSVs. The screenshots directory contains 39 images and two batch notes.

Exact duplicates identified by matching Git blob hashes:

- Root `RIS_Unit_Cell_Ideal_ON_V4.aedt` and `RIS_Unit_Cell_Ideal_OFF_V4.aedt` match their corresponding organized ideal copies.
- All eight diagnostic CSVs under `Simulation_Results/` match their counterparts in `03_Simulation_Data/01_Diagnostic_ON/` and `02_Diagnostic_OFF/`; legacy `Diagnostic_OFF_Mode1_Magnitud.csv` matches the correctly spelled organized magnitude file.

The two root diagnostic AEDT models have **different hashes** from the similarly named organized versions, so they are not byte-identical duplicates. The root initial `RIS_Unit_Cell.aedt` and `RIS_Unit_Cell_v2.aedt` also remain historical files. No models, CSVs or screenshots were deleted or relocated. Prefer organized paths for future work.


## Remaining work

- MATLAB spherical-wave propagation, optimization results, finite-array/room assumptions and reproducibility.
- Completed: exact ten-mode 0° OFF CSVs and project; rerun MATLAB results using updated input revision. No new MATLAB results claimed.
- Comparison with relevant literature to support any novelty claim.
- Hardware fabrication, bias network, SDR/experimental validation are future work.
