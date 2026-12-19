# V7 angular characterization (19 December 2026)

HFSS Mode 2 (TM00), phi = 0 degrees; theta = 0, 15, 30, 45 degrees. Raw exports span 4–8 GHz in 0.05 GHz increments (81 points each). All eight planned 10-mode simulations converged, based on the HFSS convergence screenshots. Raw CSV headers do not independently encode angle or mode count.

## Provenance and known limitation

- Raw/ retains all 18 original angular CSV uploads. The OFF 0-degree files with suffix (3) are historical TWO-mode exports; the new `Practical_OFF_V7_Theta00_10Modes_Magnitude.csv` and `Practical_OFF_V7_Theta00_10Modes_Phase.csv` are the verified ten-mode repeat.
- The updated 5.8 GHz consolidated dataset uses exact CSV values (-2.34967613844056 dB, 153.798250838777 degrees) from the repeat; the earlier screenshot and two-mode values are historical only.
- Two_Mode_Baseline/ preserves earlier V7 normal-incidence exports including duplicate uploads. The OFF (3) exports are retained in Raw/ for traceability. V6 data are preserved in the practical-results V6 folder.
- 45-degree OFF data are from the successful FreshMesh simulation.
- No previous project files have been changed.

## MATLAB datasets

See [Data](../../04_MATLAB_Simulation/Data/).
- V7_Angular_5p8GHz_MATLAB.csv: four angle rows, with both state coefficients. All eight state-angle inputs now come from CSV exports.
- V7_Angular_FullSweep.csv: 648 state/frequency/angle records. The floquet_modes and primary_10mode_data columns identify the ten-mode input (all 648 records now have primary_10mode_data=1). Raw source filenames are retained in the table.

Reference plane: assumed port at the air-box top z=16.524 mm, copper top z=1.559 mm, d=14.965 mm. With e^(-jkr), surface coefficient = port coefficient * exp(j*2*k0*d*cos(theta)); k0=2*pi*f/c, c=299792458 m/s. Surface phases are wrapped to [-180,180) degrees. Magnitude amplitude = 10^(dB/20). Same-mode power fraction = amplitude squared. The reference correction assumes the assigned port is the top air-box face throughout. This dataset characterizes TM at phi=0 only and is not experimental validation.

Completed: [OFF 0-degree verification](HFSS_OFF_Theta00_Verification.md). Both processed tables updated; original two-mode raw exports preserved. Rerun MATLAB with the new revision; historical MATLAB results are not updated automatically.
