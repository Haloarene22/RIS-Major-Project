# V7 angular characterization (18 December 2026)

HFSS Mode 2 (TM00), phi = 0 degrees; theta = 0, 15, 30, 45 degrees. Raw exports span 4–8 GHz in 0.05 GHz increments (81 points each). All eight planned 10-mode simulations converged, based on the HFSS convergence screenshots. Raw CSV headers do not independently encode angle or mode count.

## Provenance and known limitation

- Raw/ retains the exact filenames and contents of the 16 uploaded angular exports. The 0-degree OFF magnitude and phase files with suffix (3) actually contain the original TWO-mode sweep, not the ten-mode cross-check. Do not treat the full-sweep OFF 0-degree records as ten-mode data.
- The 5.8 GHz consolidated dataset uses the ten-mode OFF 0-degree screenshot markers (-2.3567 dB, 150.4228 degrees; rounded and provisional), not the two-mode CSV values (-2.35360960037742 dB, 148.957476786875 degrees).
- Two_Mode_Baseline/ preserves earlier V7 normal-incidence exports including duplicate uploads. The OFF (3) exports are retained in Raw/ for traceability. V6 data are preserved in the practical-results V6 folder.
- 45-degree OFF data are from the successful FreshMesh simulation.
- No previous project files have been changed.

## MATLAB datasets

See [Data](../../04_MATLAB_Simulation/Data/).
- V7_Angular_5p8GHz_MATLAB.csv: four angle rows, with both state coefficients. OFF 0-degree source is explicitly marked as a rounded screenshot marker.
- V7_Angular_FullSweep.csv: 648 state/frequency/angle records. The floquet_modes and primary_10mode_data columns distinguish the two-mode OFF 0-degree sweep (81 records). Raw source filenames are retained in the table.

Reference plane: assumed port at the air-box top z=16.524 mm, copper top z=1.559 mm, d=14.965 mm. With e^(-jkr), surface coefficient = port coefficient * exp(j*2*k0*d*cos(theta)); k0=2*pi*f/c, c=299792458 m/s. Surface phases are wrapped to [-180,180) degrees. Magnitude amplitude = 10^(dB/20). Same-mode power fraction = amplitude squared. The reference correction assumes the assigned port is the top air-box face throughout. This dataset characterizes TM at phi=0 only and is not experimental validation.

Outstanding: recover the actual 10-mode OFF 0-degree CSV pair if possible, then regenerate both processed tables. The 5.8 GHz data can support preliminary MATLAB modelling meanwhile.
