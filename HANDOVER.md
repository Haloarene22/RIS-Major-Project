# Team handover — 18 December 2026

## 1. Get a working local copy

1. Obtain repository access from the owner if you do not already have it.
2. On the repository page, choose **Code → Download ZIP**, extract it, or clone using GitHub Desktop.
3. Install a compatible Ansys Electronics Desktop Student release (the project used 2025 R2.4) and MATLAB.
4. Copy the selected AEDT files to a local writable folder, such as `C:\RIS_Project\Working`. Do not work directly inside a downloaded ZIP.
5. Open AEDT and use **File → Open**. If a project is locked, check that no AEDT session is using it and work from a fresh local copy. Do not remove a lock belonging to an active solver session.

The repository has project definitions and exported CSVs, not complete solved-result folders. Existing report definitions may appear without plotted data until the model is solved again.

## 2. Which models to open

| Purpose | Preferred folder / starting files |
| --- | --- |
| Reproduce diagnostic baseline | [01_Diagnostic_Models](02_HFSS_Models/01_Diagnostic_Models/) — `RIS_Unit_Cell_Diagnostic_ON.aedt` and `RIS_Unit_Cell_Diagnostic_OFF.aedt` |
| Study ideal switching | [02_Ideal_Models](02_HFSS_Models/02_Ideal_Models/) — compare Ideal_ON_V5 with the candidate OFF V5 variants; do not assume the file labelled Final is validated |
| Continue practical debugging | [04_Practical_Latest_Models](02_HFSS_Models/04_Practical_Latest_Models/) — `RIS_Unit_Cell_Practical_ON_V4.aedt` and `RIS_Unit_Cell_Practical_OFF_V4.aedt` |
| Compare previous trials | [03_Practical_Experimental_Models](02_HFSS_Models/03_Practical_Experimental_Models/) — V1–V3 pairs |

Open V4 ON and OFF individually and save working copies with a new version (e.g. Practical_ON_V5 and Practical_OFF_V5). Keep the originals. If the pair is inconsistent, return to a matched ideal or earlier practical geometry and change only the diode impedance between states.

Root diagnostic files have different blob hashes from the organized files. Do not assume they are interchangeable. Root ideal V4 and legacy CSV duplicates are listed in [RESULTS_SUMMARY.md](RESULTS_SUMMARY.md).

## 3. HFSS model audit before new simulations

- Compare ON and OFF geometry and materials: cell period, both copper patches, gap, substrate and ground, diode sheet position and contact to both terminals. Verify actual dimensions from each AEDT model, not a screenshot from a different version.
- Historical geometry notes (starting reference, not confirmed for latest pair): 28 mm period, RO4350B substrate 1.524 mm thick, relative permittivity 3.48, loss tangent 0.0037, nominal copper thickness 0.035 mm. Earlier V2 patch dimensions include 11.2 mm and 12.36 mm with a 1 mm gap; check their axes and applicability in HFSS.
- Ensure the practical gap is not shorted by an unintended copper bridge. In the diagnostic pair, the bridge/open gap is intentional.
- Check the lumped RLC sheet actually spans the gap and that its current/integration line connects the two terminals; verify boundary assignment, circuit topology and units in each state.
- Earlier working assumptions included ON series resistance 2 ohms, inductance 0.6 nH (one historical setting used 0.06 nH — a factor-of-ten discrepancy), OFF parallel resistance 5 kΩ and capacitance 0.15 pF. These are provisional, not manufacturer-validated parameters. Reconcile the intended device, equivalent circuit and frequency-dependent datasheet/package parasitics with the reference paper before claiming a realistic diode model.
- Check periodic boundary pairings, orientation and phase/scan settings on the lateral faces; confirm grounded reflective structure and correct Floquet port face and lattice vectors.
- Confirm both model states use identical port location, de-embedding/reference plane, mode definitions, excitation polarization, frequency sweep and adaptive convergence settings.
- At normal incidence, historical field checks suggest Mode 2 is the useful polarization; verify its field direction in each model rather than relying on the mode number alone.
- Run validation and analysis. Review solver messages, mesh convergence and final delta S. If the last pass simply hits the maximum pass count, do not automatically call it converged.

## 4. Re-export comparable results

For each state, create or refresh modal solution reports for the same co-polar fundamental reflection coefficient, e.g. S(FloquetPort1:2,FloquetPort1:2) if Mode 2 is confirmed. Export frequency (GHz), dB magnitude and phase (degrees); export cross-polar terms as needed. Include 5.8 GHz explicitly. The previous CSV sweep is 4–8 GHz in 0.05 GHz steps.

Use **Results → report → right-click → Export** (menu wording may vary by AEDT version). Save the unmodified files and a metadata note containing the exact AEDT filename, solution/sweep, ON/OFF impedance values and units, date, scan angles, polarization, reference plane and convergence result. Use filenames such as `Practical_V5_ON_Theta00_Phi00_Mode2_Phase.csv` and the matching magnitude/complex CSV. Do not replace the historical CSVs in `03_Practical_Results` until the mapping is established; preserve them.

Calculate circular phase separation as abs(mod(phaseON - phaseOFF + 180, 360) - 180). Convert reflection magnitude from dB to linear amplitude as 10^(dB/20). Use a common reference plane across states and across angles before constructing complex coefficients for MATLAB.

## 5. Angular sweep and handoff to MATLAB

Once the normal-incidence pair is credible, use the same geometry and impedance values at a minimum of 0°, 15°, 30° and 45° incidence (initially one documented azimuth). Apply consistent scan-angle parameters to the periodic boundaries and Floquet setup. Confirm the fundamental polarization, propagation orders, reference plane and port modes at each angle, particularly if higher orders propagate. Do not treat a co-polar loss alone as proof of absorption. Record data even if phase separation degrades.

Export the complex ON/OFF coefficients at 5.8 GHz for every angle, with metadata. Verify normal-incidence results agree with the matched baseline. Interpolate real and imaginary parts, not wrapped angles; avoid unsupported extrapolation. One azimuth and a periodic unit-cell model are limited approximations for a finite 3 × 3 RIS.

## 6. Contribution rules

- Make a branch per task (for example, `hfss-practical-v5`, `matlab-array`), use descriptive commits, and let teammates review changes before merging.
- Do not commit temporary lock files, crash dumps or ordinary generated solver folders. For a reproducible solved snapshot, coordinate an explicitly named AEDT archive shared separately or in a suitable release/storage location.
- Keep new experimental models separate from the original uploaded files.
- See [RESULTS_SUMMARY.md](RESULTS_SUMMARY.md) for the verified baseline and [ROADMAP.md](ROADMAP.md) for what to do next.
