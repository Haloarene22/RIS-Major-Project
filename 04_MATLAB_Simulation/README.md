# MATLAB teammate — start here

## Full-precision six-angle update — 25 December 2026

Use [Data/V7_Angular_5p8GHz_6Angles_MATLAB.csv](Data/V7_Angular_5p8GHz_6Angles_MATLAB.csv) for the extended input and [Data/V7_Angular_FullSweep_6Angles.csv](Data/V7_Angular_FullSweep_6Angles.csv) for the 972-point full sweep. Original four-angle input is unchanged and remains the default import/holdout baseline. The earlier preliminary file is historical. See [verification note](../HFSS_Intermediate_Angle_CSV_Verification.md).

## Earlier intermediate-angle update — 25 December 2026

Keep the original four-angle input for independent holdout validation. An optional [six-angle preliminary input](Data/V7_Angular_5p8GHz_6Angles_Preliminary.csv) incorporates the rounded screenshot markers, including the 37.5° OFF 0.015 convergence repeat. Use it as a separate sensitivity study only; `run_stage1_import` still uses and checks four angles. See the [validation report](../HFSS_Intermediate_Angle_Validation.md) for errors and provenance. Do not present provisional values as full-precision exports.

## Quick start

Clone/download the private repository from the latest main branch. Open MATLAB, set Current Folder to this directory, and run:

```matlab
run_stage1_import
```

The starter checks the four angle rows, units, magnitude, complex coefficients, reference correction and phase separation. It leaves the imported table T, theta_deg, Gamma_ON and Gamma_OFF in your workspace. It does not solve the propagation or optimization problem. Base MATLAB only; the author checked numerical identities independently but did not execute MATLAB on this machine.

Use [Data/V7_Angular_5p8GHz_MATLAB.csv](Data/V7_Angular_5p8GHz_MATLAB.csv). The 0° OFF exact ten-mode CSV is now verified (19 December); merge latest main and rerun results previously produced using the provisional input. Do not overwrite raw CSVs or reapply de-embedding. All 648 full sweep records now use ten modes. Guide priority: separate ideal lossless +1/−1 and realistic HFSS channel comparison with common geometry/normalization, across receiver locations, before further optimization methods.

## 1. Geometry and channel

Set f=5.8e9 Hz, c=299792458 m/s, k=2*pi*f/c, pitch=0.028 m, N=9. Place RIS in the xy-plane centered at origin, normal +z. A suggested test setup (not a measured room) is Tx=(-1,0,2) m and Rx=(0.7,0,2) m. Use a deterministic order for the 9 element coordinates (meshgrid followed by (:)). Store state 1=ON, 0=OFF and document reshape orientation.

For each element p_n, compute r_Tn=norm(Tx-p_n), r_nR=norm(Rx-p_n), theta_n=acosd((Tx_z-p_n,z)/r_Tn). Compute azimuth too; the measured response is TM at phi=0 only. Using only theta for every element is a local-polarization/azimuth-independent approximation, even if Tx/Rx lie in XZ plane (outer rows have nonzero local azimuth). Document this limitation and keep incidence near the measured plane where possible. Restrict theta to [0,45] degrees; explicitly reject out-of-range geometry or report unsupported points. No silent extrapolation.

Interpolate real and imaginary parts of the surface Gamma separately (linear interp1). Do not interpolate wrapped degrees. For angle-independent methods use 0° coefficients. Use a scalar normalized reflection channel:

h(b)=sum_n [Gamma_n(b_n)*exp(-j*k*(r_Tn+r_nR))/(r_Tn*r_nR)].

This is a relative spherical-wave model, not calibrated absolute received power; no direct path by default, no multipath, mutual coupling or detailed element/polarization pattern. Define normalized P=abs(h)^2 with a common reference (e.g. exhaustive target optimum), and power differences 10*log10(P_method/P_reference). Never divide by a zero reference; no-RIS blocked-path is zero in this model, so no finite gain over it. If adding a direct path, justify its complex coefficient and keep it identical across methods. Keep Tx/Rx distances and angles in results.

## 2. Optimization comparisons

Use the same underlying practical angle-aware evaluation channel for all choices. Do not compare ideal model power to practical model power as if they used identical channels.

- All ON and all OFF.
- Conventional phase-only: select state using unit-amplitude phases at normal incidence, ignoring amplitude and angles, with a shared phase reference (e.g. sweep common phase alpha and retain the phase-only objective winner).
- Angle-independent loss-aware: actual complex 0° states, use same selection scheme.
- Optional angle-aware phase-only: use angle-dependent phases with unit amplitudes, isolates amplitude effect.
- Proposed angle- and loss-aware: use angle-interpolated complex states. A reproducible candidate algorithm sweeps a common phase alpha over [0,2*pi) (e.g. 360 samples), selects each state maximizing real(exp(-j*alpha)*w_n*Gamma_n(state)), then evaluates each candidate's actual abs(h)^2 and retains best. Here w_n is the spherical path factor. Report phase-grid resolution, runtime and candidate count; this is a proposed comparison method, not a novelty claim. Apply consistent tie rules.
- Exhaustive: generate all 512 configurations using dec2bin(0:511,9)-'0' or bitget, evaluate same practical objective, retain maximum and state. Use exhaustive as exact benchmark for this model; heuristic must not beat it except roundoff. If heuristic matches exhaustive, report that, not a fictitious improvement.

Evaluate every selected state vector with identical practical channel, record power difference from exhaustive and all ON (when nonzero), number of candidates and timing; use deterministic inputs and method labels.

## 3. Files to create on your own branch

- `run_ris_demo.m`: deterministic main entry point; load input via script folder, no absolute machine paths.
- `ris_channel.m`: geometry, distances, angle interpolation and practical channel evaluation.
- `optimize_states.m`: baseline selectors, proposed method and exhaustive benchmark.
- `Results/target_comparison.csv`: method, bit vector, normalized target power, gap to optimum, runtime, candidate count; store all 512 objective values separately.
- `Results/`: figures and assumptions/config; optional receiver grid coverage.

Start with a target-link example first. For a coverage grid, distinguish a single target-optimized state held fixed across all receiver locations from a per-location optimized upper bound. A single-angle input does not establish arbitrary azimuth or real-room performance. Avoid claiming calibrated dBm or SNR unless a complete link/noise model is added and justified.

## 4. Tests before handing back

- Import asserts pass; 9 elements and 512 unique states.
- All supported angles and finite interpolation; no extrapolation.
- Repeated runs give identical deterministic configurations/powers (timing may vary).
- Independent exhaustive loop or vectorized cross-check agrees; proposed and baseline evaluated powers <= exhaustive plus numerical tolerance.
- For a one-element test, best no-direct-path power uses the larger amplitude; for identical ON/OFF coefficients, all configurations have equal objective.
- Fixed normalization, no fabricated values; record the input revision.
- Run from a clean checkout, commit scripts/results and send Aareen the branch/commit. Do not commit MATLAB autosave, temporary files or ordinary solver caches.

See [handover](../HANDOVER.md) and [roadmap](../ROADMAP.md).
