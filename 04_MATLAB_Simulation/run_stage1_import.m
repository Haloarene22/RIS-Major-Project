% Stage 1: load and verify the V7 surface-referenced HFSS dataset.
% No propagation/optimization is executed here. Use base MATLAB.
dataDir = fullfile(fileparts(mfilename('fullpath')), 'Data');
T = readtable(fullfile(dataDir, 'V7_Angular_5p8GHz_MATLAB.csv'));
assert(height(T)==4, 'Expected four angle rows.');
T = sortrows(T,'theta_deg');
theta_deg = T.theta_deg;
assert(isequal(theta_deg(:), [0;15;30;45]), 'Unexpected angle grid.');
assert(all(abs(T.frequency_GHz-5.8)<1e-10) && all(T.phi_deg==0), ...
    'Unexpected frequency/azimuth.');
assert(all(T.floquet_modes==10), 'Expected 10-mode target dataset.');
assert(all(abs(T.reference_distance_mm-14.965)<1e-9), ...
    'Unexpected reference distance.');
Gamma_ON = complex(T.on_gamma_real,T.on_gamma_imag);
Gamma_OFF = complex(T.off_gamma_real,T.off_gamma_imag);
assert(all(isfinite(Gamma_ON)) && all(isfinite(Gamma_OFF)), ...
    'Non-finite coefficients.');
assert(all(abs(abs(Gamma_ON)-10.^(T.on_magnitude_dB/20))<1e-9), ...
    'ON magnitude inconsistency.');
assert(all(abs(abs(Gamma_OFF)-10.^(T.off_magnitude_dB/20))<1e-9), ...
    'OFF magnitude inconsistency.');
phaseShift = 720*(T.frequency_GHz*1e9).*(T.reference_distance_mm*1e-3) ...
    /299792458.*cosd(theta_deg);
onCheck = 10.^(T.on_magnitude_dB/20).*exp(1i*deg2rad(T.on_phase_port_deg+phaseShift));
offCheck = 10.^(T.off_magnitude_dB/20).*exp(1i*deg2rad(T.off_phase_port_deg+phaseShift));
assert(all(abs(Gamma_ON-onCheck)<1e-9) && all(abs(Gamma_OFF-offCheck)<1e-9), ...
    'Reference-plane coefficient inconsistency.');
sep = abs(mod(T.on_phase_port_deg-T.off_phase_port_deg+180,360)-180);
assert(all(abs(sep-T.phase_separation_deg)<1e-8), 'Phase separation inconsistency.');
disp(T(:,{'theta_deg','on_magnitude_dB','off_magnitude_dB','phase_separation_deg','off_source'}));
fprintf('Stage 1 import validated: %d angles, %g GHz.\n',height(T),T.frequency_GHz(1));
if ~strcmp(string(T.off_source(1)),"CSV")
    warning('V7:ProvisionalOFF0','0-degree OFF data are not exact CSV values; see provenance.');
else
    disp('0-degree OFF source: exact verified ten-mode CSV (see provenance).');
end
disp('Gamma_ON and Gamma_OFF are already surface-referenced. Do not correct twice.');
% Continue with geometry and state selection on your own branch.
