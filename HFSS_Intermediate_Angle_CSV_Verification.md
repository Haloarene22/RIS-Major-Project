# V7 intermediate-angle raw export and AEDT verification — 25 December 2026

## Status

The supplied ZIP contains seven AEDT project definitions (five successful simulation cases and two failed mesh attempts) and eight raw CSV exports for the four preferred additional angle/state combinations. All eight exports contain exactly 81 frequency points from 4 to 8 GHz in 0.05 GHz increments, with matching magnitude and phase frequency grids. The 37.5° OFF original 0.02-target run has screenshots and an AEDT definition but no separate raw CSV in this ZIP. Use the 0.015-target verification CSV for the extended dataset.

- [Original raw CSVs](03_Simulation_Data/05_V7_Intermediate_Validation/Raw/)
- [Model settings audit](03_Simulation_Data/05_V7_Intermediate_Validation/V7_Intermediate_AEDT_Settings.csv)
- [Successful AEDT definitions](02_HFSS_Models/05_Practical_V7_Models/Angular_10Modes/)
- [Failed attempts](02_HFSS_Models/05_Practical_V7_Models/Unsuccessful_Run/)
- [Six-angle full-precision input](04_MATLAB_Simulation/Data/V7_Angular_5p8GHz_6Angles_MATLAB.csv)
- [Six-angle full sweep](04_MATLAB_Simulation/Data/V7_Angular_FullSweep_6Angles.csv)
- [Full-precision interpolation errors](03_Simulation_Data/05_V7_Intermediate_Validation/V7_Interpolation_Validation_5p8GHz_CSV.csv)
- [Screenshot-based historical validation](HFSS_Intermediate_Angle_Validation.md)

The original four-angle input and 648-row full sweep are unchanged, as is the preliminary screenshot-derived six-angle file (historical). The extended full sweep has 972 rows (6 angles × 2 states × 81 frequencies).

## Saved AEDT settings inspected

For all seven definitions, text inspection confirms the expected theta (22.5°/37.5°) and phi=0° on four periodic faces plus Floquet port, ten Floquet modes, Mode 2 = TM00 and Mode 1 = TE00 (both affect refinement), no internal de-embedding, 5.8 GHz adaptive solve, 60 maximum passes, six minimum passes, three consecutive passes, 10% refinement, 4–8 GHz interpolating sweep with 81 points. The geometry records show 28 mm pitch, 1.524 mm substrate, 0.035 mm copper, 11 × 12.36 mm patches separated by 1.5 mm, and 15 mm air region. Port at z=16.524 mm and copper top z=1.559 mm give 14.965 mm correction distance. ON series 2 ohm + 0.6 nH; OFF parallel 5 kOhm and 0.15 pF. The saved circuits are assumed models, not datasheet validated. Solver result folders were not included; saved settings and reported convergence are verified separately, not a new HFSS solve.

## Full-precision values (display rounded to six decimals)

| Theta (deg) | ON dB | OFF dB | ON port phase (deg) | OFF port phase (deg) | Circular separation (deg) |
|---:|---:|---:|---:|---:|---:|
| 0 | -0.073104 | -2.349676 | -56.256296 | 153.798251 | 149.945454 |
| 15 | -0.072884 | -2.466092 | -50.031644 | 160.159771 | 149.808584 |
| 22.5 | -0.070715 | -2.639328 | -42.329781 | 164.921841 | 152.748378 |
| 30 | -0.070465 | -2.894710 | -31.847447 | 178.756148 | 149.396405 |
| 37.5 | -0.069520 | -3.397698 | -18.852420 | 178.489730 | 162.657851 |
| 45 | -0.070042 | -3.851703 | -3.957885 | 147.549911 | 151.507796 |

## Interpolation verification

Compute Gamma_surface = 10^(dB/20) exp(j(phi_port_rad + 2*k0*d*cos(theta))), then interpolate the real and imaginary parts of the original four-angle baseline. Error is evaluated at the new independent samples. All four preferred screenshot markers agree with their CSVs at four-decimal rounding.

| Theta | State | Magnitude error (dB) | Circular phase error (deg) | Complex coefficient absolute error |
|---:|---|---:|---:|---:|
| 22.5 | ON | 0.003266 | 0.257576 | 0.004474 |
| 22.5 | OFF | 0.040071 | 2.915983 | 0.037621 |
| 37.5 | ON | 0.009811 | 0.465160 | 0.008127 |
| 37.5 | OFF | 1.404594 | 14.769217 | 0.189482 |

The OFF-state discrepancy at 37.5° remains after raw-export verification. Tighter mesh convergence improves the numerical basis but the phase changed ~4.84° between the 0.02 and 0.015 runs. Further 45° OFF consistency and LastAdaptive versus Sweep checks are still advisable before interpreting this as physical behavior. No additional HFSS solver run, MATLAB simulation, or experimental result is claimed. Use the original four angles for holdout validation, and the six-angle dataset for subsequent separately labeled system sensitivity comparisons. Do not extrapolate beyond tested angle range or claim arbitrary azimuth or polarization coverage.

## Remaining work

Report the four-angle and six-angle model sensitivity; use identical conditions for ideal and realistic RIS comparison. Preserve all versions. Additional raw exports for the historical original 37.5° OFF run are optional. Next HFSS focus: 45° OFF consistency check, targeted parametric analysis, and separate V8 datasheet-supported fabrication modeling.
