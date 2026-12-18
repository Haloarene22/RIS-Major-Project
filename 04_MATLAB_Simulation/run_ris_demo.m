
%% run_ris_demo.m
% Main deterministic RIS simulation entry point.
% Run from any current folder.
% Requires run_stage1_import.m, ris_channel.m and optimize_states.m.

clc;

%% 1. Locate project directory and import V7 data

scriptDir = fileparts(mfilename('fullpath'));

if isempty(scriptDir)
    error('Save run_ris_demo.m inside 04_MATLAB_Simulation first.');
end

addpath(scriptDir);

importFile = fullfile(scriptDir,'run_stage1_import.m');

if ~isfile(importFile)
    error('Cannot find run_stage1_import.m');
end

fprintf('\n=== RIS V7 SIMULATION ===\n');
fprintf('Project folder: %s\n',scriptDir);

run(importFile);

%% 2. Define deterministic test geometry

Tx = [-1 0 2];
Rx = [0.7 0 2];

f = 5.8e9;
c = 299792458;
pitch = 0.028;
N = 9;
phaseGridSamples = 360;

%% 3. Check imported data

assert(numel(theta_deg) == 4);
assert(numel(Gamma_ON) == 4);
assert(numel(Gamma_OFF) == 4);
assert(all(diff(theta_deg) > 0));

%% 4. Run all-ON and all-OFF channel tests

[h_on,P_on,d_on] = ris_channel( ...
    Tx,Rx,ones(N,1),theta_deg,Gamma_ON,Gamma_OFF);

[h_off,P_off,d_off] = ris_channel( ...
    Tx,Rx,zeros(N,1),theta_deg,Gamma_ON,Gamma_OFF);

%% 5. Run optimization comparisons

fprintf('\nRunning optimization...\n');

result = optimize_states( ...
    Tx,Rx,theta_deg,Gamma_ON,Gamma_OFF);

disp(result.comparison);

%% 6. Validate exhaustive search

assert(size(result.all_states,1) == 512);
assert(size(result.all_states,2) == 9);
assert(size(unique(result.all_states,'rows'),1) == 512);

assert(all(isfinite(result.all_512_objective_values)));
assert(abs(max(result.all_512_objective_values) ...
    - result.optimal_power) < 1e-10);

assert(abs(max(result.comparison.normalized_target_power)-1) < 1e-10);

assert(all(result.comparison.normalized_target_power <= 1+1e-10));

%% 7. Create Results directory

resultsDir = fullfile(scriptDir,'Results');

if ~exist(resultsDir,'dir')
    mkdir(resultsDir);
end

%% 8. Export required comparison CSV

C = result.comparison;

targetComparison = table( ...
    C.method, ...
    C.bit_vector, ...
    C.normalized_target_power, ...
    C.gap_to_optimum_dB, ...
    C.runtime_seconds, ...
    C.candidate_count, ...
    'VariableNames', { ...
    'method','bit_vector','normalized_target_power', ...
    'gap_to_optimum_dB','runtime_seconds','candidate_count'});

writetable(targetComparison, ...
    fullfile(resultsDir,'target_comparison.csv'));


%% Export all 512 normalized objective values

bitStrings = cell(512,1);

for q = 1:512
    bitStrings{q} = sprintf('%d',result.all_states(q,:));
end

normalizedObjectives = ...
    result.all_512_objective_values ./ result.optimal_power;

allObjectiveValues = table( ...
    bitStrings, ...
    normalizedObjectives, ...
    'VariableNames', ...
    {'bit_vector','normalized_target_power'});

writetable(allObjectiveValues, ...
    fullfile(resultsDir,'all_512_objective_values.csv'));

%% 10. Save configuration and numerical results

save(fullfile(resultsDir,'ris_demo_results.mat'), ...
    'result','targetComparison','allObjectiveValues', ...
    'Tx','Rx','f','c','pitch','N','phaseGridSamples', ...
    'h_on','P_on','h_off','P_off','d_on','d_off');

%% 11. Record modelling assumptions

fid = fopen(fullfile(resultsDir,'assumptions.txt'),'w');

if fid == -1
    error('Cannot create assumptions.txt');
end

fprintf(fid,'RIS SIMULATION ASSUMPTIONS\n\n');
fprintf(fid,'Frequency: %.0f Hz\n',f);
fprintf(fid,'Speed of light: %.0f m/s\n',c);
fprintf(fid,'Wavenumber: %.12f rad/m\n',2*pi*f/c);
fprintf(fid,'Element spacing: %.4f m\n',pitch);
fprintf(fid,'Number of elements: %d\n',N);
fprintf(fid,'Transmitter: [%.3f %.3f %.3f] m\n',Tx);
fprintf(fid,'Receiver: [%.3f %.3f %.3f] m\n',Rx);
fprintf(fid,'State convention: 1=ON, 0=OFF\n');
fprintf(fid,'Alpha grid samples: %d\n',phaseGridSamples);
fprintf(fid,'Exhaustive configurations: 512\n');
fprintf(fid,'Incidence support: 0 to 45 degrees\n');
fprintf(fid,'Reflection data: V7 angular 5.8 GHz\n');
fprintf(fid,'0 degree OFF marker: rounded/provisional screenshot value\n');
fprintf(fid,'Gamma coefficients: already surface-referenced\n');
fprintf(fid,'No second reference correction applied.\n');
fprintf(fid,'No direct path, multipath or mutual coupling.\n');
fprintf(fid,'Azimuth-independent TM response approximation.\n');
fprintf(fid,'Power is relative, not calibrated received power.\n');
fprintf(fid,'Geometry is a suggested test setup, not a measured room.\n');

fclose(fid);


%% Publication-style figures

% Optimization comparison
fig = figure('Color','w','Position',[100 100 1100 650]);

barh(C.normalized_target_power);

xlabel('Normalized target power');
title('RIS Optimization Method Comparison');
grid on;

set(gca,'Color','w', ...
    'XColor','k','YColor','k', ...
    'FontSize',11, ...
    'YTick',1:height(C), ...
    'YTickLabel',C.method);

xlim([0 max(C.normalized_target_power)*1.15]);

exportgraphics(fig, ...
    fullfile(resultsDir,'target_comparison.png'), ...
    'Resolution',300,'BackgroundColor','white');

% Incidence angles
fig2 = figure('Color','w','Position',[100 100 900 550]);

bar(1:N,d_on.theta_n_deg);

xlabel('RIS element index');
ylabel('Incidence angle (degrees)');
title('Incidence Angle Across Nine RIS Elements');

grid on;
ylim([0 45]);

set(gca,'Color','w', ...
    'XColor','k','YColor','k', ...
    'FontSize',11);

exportgraphics(fig2, ...
    fullfile(resultsDir,'element_incidence_angles.png'), ...
    'Resolution',300,'BackgroundColor','white');


%% 13. Plot element incidence angles

fig2 = figure('Color','w');

bar(1:N,d_on.theta_n_deg);

xlabel('RIS element index');
ylabel('Incidence angle (degrees)');
title('Incidence Angle Across Nine RIS Elements');
grid on;

saveas(fig2,fullfile(resultsDir,'element_incidence_angles.png'));

%% 14. Display final summary

fprintf('\n=== SIMULATION COMPLETED ===\n');
fprintf('All ON power: %.8f\n',P_on);
fprintf('All OFF power: %.8f\n',P_off);
fprintf('Exhaustive optimum: %.8f\n',result.optimal_power);
fprintf('Optimal state: %s\n',char(join(string(result.optimal_state.'),"")));
fprintf('Unique configurations: %d\n', ...
    size(unique(result.all_states,'rows'),1));

fprintf('\nResults saved in:\n%s\n',resultsDir);
