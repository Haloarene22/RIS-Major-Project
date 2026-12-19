# V7 HFSS — remaining normal-incidence OFF verification
Status: COMPLETE (19 December 2026). User's repeated simulation and supplied project/CSV files checked; no HFSS solver was executed here. The historical checklist below is retained for traceability.

## Evidence checked
The existing OFF 0° CSV files `Practical_OFF_V7_Magnitude(3).csv` and `Practical_OFF_V7_Phase(3).csv` are byte-identical to the original two-mode CSV pair (SHA-256 magnitude a5de957be53f690d65105d477e630d61c1c98b7a260ecdcce1f5381f55e9306b, phase b3ca5e3ac9d9233f5dbcb5ed6ab233f12ded9f04e58b535fdbe4bbeeb880daae). They cannot verify the ten-mode result.

| Source | Magnitude at 5.8 GHz (dB) | Port phase (deg) |
| --- | ---: | ---: |
| Two-mode CSV | -2.35360960037742 | 148.957476786875 |
| Ten-mode screenshot, rounded/provisional | -2.3567 | 150.4228 |

Difference: approximately 0.00309 dB and 1.46532°; relative complex-coefficient difference ~2.56% (common reference correction cancels). This suggests small differences between available values, not independent validation.

The saved AEDT projects were inspected: OFF normal-incidence baseline has two Floquet modes; ON normal incidence and ON/OFF at 15°, 30°, 45° have ten modes and correct saved scan angles (use OFF 45° FreshMesh). All use phi=0° in the periodic boundaries and Floquet port. The missing standalone ten-mode OFF 0° AEDT file and exact CSVs are still outstanding.

## First recover, then re-solve only if necessary
1. Open original successful OFF 0° ten-mode project on HFSS computer, if available with its solved results. Verify OFF state, four periodic secondary scan-angle assignments, Floquet port and convergence. Confirm reports reference current solution.
2. If missing, Save As a copy of successful OFF Theta15 project: RIS_Unit_Cell_Practical_OFF_V7_Theta00_10Modes_Verified.aedt. Change theta=0°, phi=0° in each of the four Secondary boundaries AND Floquet port scan settings. Keep lattice directions, mode order and all geometry/materials.
3. Preserve V7 OFF lumped parallel R=5000 ohm, C=0.15 pF, no L. These are assumed simulation parameters, not fabrication-validated. Do not change diode or geometry for this verification.
4. Verify 10 Floquet modes, Mode 1 TE00, Mode 2 TM00, refinement enabled for first two only, de-embedding disabled. Keep adaptive 5.8 GHz, max delta S 0.02, minimum passes 6, max passes 60, three consecutive converged passes, refinement 10%; 4–8 GHz interpolating sweep, linear count 81. If retained mesh triggers Student limit, use a fresh solution mesh in the copy instead of weakening convergence.
5. Analyze and record convergence screenshot; use Setup1:Sweep and export dB(S(FloquetPort1:2,FloquetPort1:2)) and ang_deg(S(FloquetPort1:2,FloquetPort1:2)). Verify both at 5.8 GHz; full precision CSVs required, not only marker screenshots. Optional: verify Setup1:LastAdaptive at 5.8 GHz and note any difference from interpolating sweep.
6. Deliver separate files named Practical_OFF_V7_Theta00_10Modes_Magnitude.csv and Practical_OFF_V7_Theta00_10Modes_Phase.csv; AEDT copy; screenshots of convergence, scan angles, port modes, diode settings and plots. Preserve the old files.

## Handover
Once actual exports arrive, check mode/angle/provenance, compare 5.8 GHz values and regenerate both consolidated datasets from exact CSVs without double de-embedding. Existing four-angle input remains provisional until then; do not silently substitute the two-mode CSV. No new optimization methods or MATLAB code changes are part of this HFSS task. MATLAB teammate owns separate ideal (+1/-1) and realistic channel comparisons and coverage. Fabrication-specific diode/bias redesign is a later separate model revision, not part of normal-incidence data verification.

## Completed repeat — 19 December 2026

- Project: `RIS_Unit_Cell_Practical_OFF_V7_Theta00_10Modes_Verified.aedt` (saved settings checked: four secondary pairs and Floquet port all theta/phi 0°, ten modes; TE00/TM00 refinement only; no de-embedding; parallel 5 kΩ and 0.15 pF; adaptive 5.8 GHz, max delta S 0.02; 81-point 4–8 GHz sweep).
- User supplied convergence screenshot: 54 passes, final ΔS 0.0086405, three consecutive converged passes, 49,051 solved elements.
- Both new CSVs have 81 matching frequency samples, Mode 2 diagonal reflection; 5.8 GHz exactly matches rounded plot markers.
- OFF: −2.34967613844056 dB, port phase 153.798250838777°; surface phase 2.2552627893578574°, Gamma=0.7623943505693264+j0.030024692182558772 assuming d=14.965 mm. ON/OFF circular phase separation=149.9454535486159°. Same-mode reflected power=58.21466279206823%.
- Consolidated target and full sweep replaced only normal-incidence OFF values/metadata. All 648 records now use ten modes. Prior raw data retained. New project and CSV byte hashes checked against original uploads before commit. No solver result directory supplied. Not fabrication validation.
- MATLAB teammate: merge latest main into working branch, rerun ideal versus realistic comparison and coverage, record input revision; previous plots/results used earlier dataset.
