# Simulation results summary

**Audit date:** 18 December 2026. Values below are calculated from the uploaded CSVs, not newly solved HFSS results. The 12 CSV files in [03_Simulation_Data](03_Simulation_Data/) contain 81 frequency points each from 4 to 8 GHz at 0.05 GHz intervals. The reports use diagonal Floquet S-parameters for Modes 1/2 (practical files: Mode 2).

## 1. Results at 5.8 GHz

| Dataset | ON magnitude (dB) | OFF magnitude (dB) | ON phase (°) | OFF phase (°) | Circular phase separation (°) |
| --- | ---: | ---: | ---: | ---: | ---: |
| Diagnostic Mode 1 | −0.9698 | −0.9632 | 123.5955 | 120.1774 | 3.4181 |
| Diagnostic Mode 2 | −0.0114 | −0.2375 | −49.7770 | −111.9320 | 62.1551 |
| Practical Mode 2 (version unverified) | −0.1581 | −0.4230 | −61.0453 | 12.2609 | 73.3062 |

Source folders: [Diagnostic ON](03_Simulation_Data/01_Diagnostic_ON/), [Diagnostic OFF](03_Simulation_Data/02_Diagnostic_OFF/), [Practical results](03_Simulation_Data/03_Practical_Results/).

Circular phase separation is the shortest angular distance, in [0°, 180°]. Formula: abs(mod(phi_ON − phi_OFF + 180, 360) − 180) in MATLAB. Reflection amplitude is 10^(magnitude_dB/20). These are co-polar reflection magnitudes, not measured link insertion loss.

## 2. Frequency sweep findings

| Dataset / criterion | Frequency (GHz) | Phase difference (°) | ON mag (dB) | OFF mag (dB) |
| --- | ---: | ---: | ---: | ---: |
| Diagnostic Mode 1, largest phase difference | 5.75 | 3.4194 | −0.9627 | −0.9700 |
| Diagnostic Mode 2, largest phase difference | 6.20 | 179.1359 | −0.0176 | −0.7331 |
| Practical Mode 2, largest phase difference | 5.40 | 168.1103 | −0.0954 | −1.9237 |
| Practical Mode 2, largest difference with both magnitudes ≥ −1 dB | 5.60 | 99.4153 | −0.1197 | −0.9059 |

All rows are discrete sampled results, not interpolated extrema. Suggested screening targets for optimization are phase separation ≥160° and both co-polar magnitudes ≥−1 dB, ideally approaching 180° at **5.8 GHz**. These are proposed project targets rather than a pass/fail standard from the reference paper. Only the diagnostic Mode 2 sweep meets both screening thresholds at any sampled frequency (two samples), and not at 5.8 GHz. No point in the uploaded practical sweep satisfies both criteria.

**Interpretation:** Mode 2 is a promising starting polarization; ideal/diagnostic behavior near 6.2 GHz suggests the switching mechanism can provide strong phase contrast away from the target. The practical results are nonideal and must not be described as a final 180° RIS.

## 3. Historical models and screenshot evidence

- The original README records successful diagnostic convergence; convergence should be checked again on the exact file/solution used for final exports.
- Ideal V5 and practical V1–V4 are experimental iterations. V4 is latest by numbering but that alone does not establish best performance.
- Practical CSV headers identify the reported mode but do not identify a model version, scan angle, complete impedance settings or solver reference plane. Do not assign those CSVs to V4 (or any other version) on filename alone.
- Earlier screenshots include trial phase and magnitude markers, geometry and convergence evidence. The [Batch2](Screenshots/03_Screenshots/Batch2_Notes.txt) and [Batch3](Screenshots/03_Screenshots/Batch3_Notes.txt) notes explicitly warn that some plot versions/state labels are unverified. A title labelled OFF is not proof of an OFF-state impedance. An earlier interpretation mixing an OFF-labelled V3 plot with a V2 ON result must not be used as a matched V2 result.
- Before final reporting, re-solve and export matched ON/OFF files with settings and provenance. Check convergence, mode alignment, diode contact and topology, reference plane, cross-polarization and angular behavior.

## 4. Repository inventory and duplicate review

The organized model folder contains 17 AEDT files: 2 diagnostic, 7 ideal, 6 practical experimental (V1–V3) and 2 practical latest (V4). There are six additional historical AEDT files in the root. The organized data directory contains 12 CSVs and the legacy directory contains eight diagnostic CSVs. The screenshots directory contains 39 images and two batch notes.

Exact duplicates identified by matching Git blob hashes:

- Root `RIS_Unit_Cell_Ideal_ON_V4.aedt` and `RIS_Unit_Cell_Ideal_OFF_V4.aedt` match their corresponding organized ideal copies.
- All eight diagnostic CSVs under `Simulation_Results/` match their counterparts in `03_Simulation_Data/01_Diagnostic_ON/` and `02_Diagnostic_OFF/`; legacy `Diagnostic_OFF_Mode1_Magnitud.csv` matches the correctly spelled organized magnitude file.

The two root diagnostic AEDT models have **different hashes** from the similarly named organized versions, so they are not byte-identical duplicates. The root initial `RIS_Unit_Cell.aedt` and `RIS_Unit_Cell_v2.aedt` also remain historical files. No models, CSVs or screenshots were deleted or relocated. Prefer organized paths for future work.

## 5. What is not established

- Final practical 5.8 GHz switching performance and reliable ON/OFF version mapping.
- Angle-dependent reflection coefficients.
- 3 × 3 array-level beam focusing or indoor coverage improvement.
- Fabrication or experimental SDR/hardware verification.
- Novelty relative to all prior publications.

The MATLAB model can begin with the available practical CSV pair as a clearly labelled preliminary, angle-independent baseline, while validated data is collected separately.
