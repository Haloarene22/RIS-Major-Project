# V7 intermediate-angle validation — 25 December 2026

> **Later update:** [Raw CSV and AEDT verification](HFSS_Intermediate_Angle_CSV_Verification.md) is now complete for the preferred four extra runs. This original screenshot-based report is retained for provenance.

## Purpose and provenance

Validate the original 0°, 15°, 30°, 45° complex-coefficient interpolation at independent 22.5° and 37.5° samples. All new magnitude/phase values are transcribed from the supplied HFSS `Setup1 : Sweep` markers at 5.8 GHz (rounded to four decimals), not raw CSV exports. The original four rows are full-precision CSV data. The new AEDT definitions, raw full sweep CSVs and solver results were not supplied; 10 modes, phi=0°, TM00 Mode 2, unchanged V7 geometry/diode, and 14.965 mm port-to-surface distance are assumed from the run plan and should be confirmed from those files. All runs shown are unit-cell simulations, not measured hardware.

- [Screenshot evidence](Screenshots/03_Screenshots/V7_Intermediate_Validation/)
- [All successful intermediate runs, including earlier 37.5° OFF](03_Simulation_Data/05_V7_Intermediate_Validation/V7_Intermediate_Run_Markers.csv)
- [Interpolation errors](03_Simulation_Data/05_V7_Intermediate_Validation/V7_Interpolation_Validation_5p8GHz.csv)
- [Six-angle provisional MATLAB input](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_6Angles_Preliminary.csv)
- [Original four-angle baseline](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_MATLAB.csv) — unchanged; use this for independent validation.

## Consolidated 5.8 GHz results

| Theta (deg) | ON dB | OFF dB | ON port phase (deg) | OFF port phase (deg) | Circular separation (deg) | Source |
|---:|---:|---:|---:|---:|---:|---|
| 0 | -0.0731 | -2.3497 | -56.2563 | 153.7983 | 149.9455 | CSV |
| 15 | -0.0729 | -2.4661 | -50.0316 | 160.1598 | 149.8086 | CSV |
| 22.5 | -0.0707 | -2.6393 | -42.3298 | 164.9218 | 152.7484 | Screenshot |
| 30 | -0.0705 | -2.8947 | -31.8474 | 178.7561 | 149.3964 | CSV |
| 37.5 | -0.0695 | -3.3977 | -18.8524 | 178.4897 | 162.6579 | Screenshot |
| 45 | -0.0700 | -3.8517 | -3.9579 | 147.5499 | 151.5078 | CSV |

The 37.5° OFF 0.015-target result is preferred over the original 0.02-target result. Both are retained. The 37.5° binary separation is 162.6579°, not the earlier 167.4961°. ON same-mode reflected power is about 98.3–98.4%; OFF declines to about 41.2% at 45°. Missing same-mode power cannot be assumed to be entirely absorbed.

## Convergence and mesh sensitivity

| Angle | State | Run | Target max Delta S | Final max Delta S | Passes | Elements |
|---:|---|---|---:|---:|---:|---:|
| 22.5 | ON | preferred | 0.02 | 0.0091113 | 55 | 45444 |
| 22.5 | OFF | preferred | 0.02 | 0.019984 | 42 | 24427 |
| 37.5 | ON | preferred | 0.02 | 0.0086872 | 55 | 45434 |
| 37.5 | OFF | historical | 0.02 | 0.018785 | 42 | 23794 |
| 37.5 | OFF | preferred | 0.015 | 0.010865 | 47 | 36505 |

All listed runs reported three consecutive converged passes. At 22.5° OFF the first run exceeded the Student license mesh limit (66,121 elements); fresh mesh passed. At 37.5° OFF the 0.01-target attempt exceeded the limit (64,338 elements). The 0.015-target verification converged at 36,505 elements: +53.4% versus 23,794, magnitude changed by 0.0006 dB, port phase by 4.8382°. The new result meets 0.015 (not 0.01); it remains numerically phase-sensitive. The screenshots show the same early adaptive history and a longer run, not proof of independent mesh convergence. No need to repeatedly retry 0.01 in Student.

## Interpolation test

Convert port to surface using Gamma_surface = 10^(dB/20) * exp(j*(phi_port_rad + 2*k0*d*cos(theta))), k0=2*pi*5.8e9/299792458, d=0.014965 m; wrap expressed phase to [-180,180). Interpolate real and imaginary parts separately at the midpoint using only original baseline coefficients. Compare in magnitude dB and circular phase; do not interpolate wrapped degrees.

| Theta | State | Run | Absolute magnitude error (dB) | Absolute circular phase error (deg) | Absolute complex coefficient error |
|---:|---|---|---:|---:|---:|
| 22.5 | ON | preferred | 0.0033 | 0.2576 | 0.00447 |
| 22.5 | OFF | preferred | 0.0401 | 2.9160 | 0.03762 |
| 37.5 | ON | preferred | 0.0098 | 0.4652 | 0.00813 |
| 37.5 | OFF | historical | 1.4052 | 9.9310 | 0.14787 |
| 37.5 | OFF | preferred | 1.4046 | 14.7692 | 0.18948 |

ON interpolation agrees closely. OFF at 37.5° has ~1.405 dB and 14.77° discrepancy even after the tighter convergence run. This shows a limitation of the current sparse angle grid under these assumptions; the cause is not yet established. Verify 45° OFF scan angles, mode ordering/polarization, reference plane, direct LastAdaptive and sweep value at 5.8 GHz; compare both 37.5° runs' adaptive values if available. Consider 40°/42.5° OFF samples if discrepancy persists. Do not call this hardware validation or assume the phase variation is entirely physical.

## MATLAB handover

1. Preserve the original four-angle baseline and full-sweep CSV. They remain the default and should not be changed or mixed with rounded values without explicit labeling.
2. Run the ideal lossless 1-bit vs realistic model and multi-receiver comparison on common conditions. Use the six-angle provisional dataset as a separate sensitivity case, not as an independent test of its own interpolation. Report normalization and input revision. Do not claim new MATLAB results yet.
3. Do not extrapolate beyond 0–45° or treat phi=0°, TM00 curves as full directional/polarization characterization. No hardware or full-wave finite array verification yet.
4. The two extra input rows already contain surface-referenced coefficients; don't apply the air correction twice.

## Pending files and next HFSS work

- Raw magnitude and phase CSVs for all four extra ON/OFF cases (8 exports), plus the tighter 37.5° OFF repeat (2 exports).
- AEDT definitions for 22.5° ON/OFF, 37.5° ON/OFF and preferred 37.5° OFF verification. Preserve failed attempts separately if provided.
- Confirm the assumed project settings and replace screenshot marker values with full-precision exports. Keep all historical results.
- After angular consistency checks, perform one-at-a-time V7 sensitivity analysis and select an actual available PIN diode for a separate V8 fabrication-oriented design. Current equivalent circuit is assumed, not datasheet-validated.
