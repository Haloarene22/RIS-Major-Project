
function result = optimize_states(Tx, Rx, theta_deg, Gamma_ON, Gamma_OFF)
% OPTIMIZE_STATES
% Compare RIS state-selection methods using one practical evaluation channel.
%
% State convention: 1 = ON, 0 = OFF.
% Exhaustive search evaluates all 512 configurations.
% The 360-point alpha sweep is a reproducible heuristic, not a novelty claim.

    nElements = 9;
    nAlpha = 360;
    alphaGrid = linspace(0, 2*pi, nAlpha+1);
    alphaGrid(end) = [];  % Avoid duplicate 0 and 2*pi.

    theta_deg = theta_deg(:);
    Gamma_ON = Gamma_ON(:);
    Gamma_OFF = Gamma_OFF(:);

    if numel(theta_deg) ~= numel(Gamma_ON) || ...
       numel(theta_deg) ~= numel(Gamma_OFF)
        error('Angle and reflection arrays must have equal lengths.');
    end

    if any(theta_deg < 0 | theta_deg > 45) || ...
       any(diff(theta_deg) <= 0)
        error('Angle samples must be increasing and within [0,45].');
    end

    % Get geometry and angle-dependent practical coefficients.
    [~, ~, detail] = ris_channel(Tx, Rx, ones(nElements,1), ...
                                  theta_deg, Gamma_ON, Gamma_OFF);

    w = detail.w_n;
    theta_n = detail.theta_n_deg;

    % Interpolate practical coefficients at each element angle.
    Gon = interp1(theta_deg, real(Gamma_ON), theta_n, 'linear') + ...
          1i*interp1(theta_deg, imag(Gamma_ON), theta_n, 'linear');

    Goff = interp1(theta_deg, real(Gamma_OFF), theta_n, 'linear') + ...
           1i*interp1(theta_deg, imag(Gamma_OFF), theta_n, 'linear');

    % Normal-incidence coefficients for angle-independent methods.
    Gon0 = Gamma_ON(theta_deg == 0);
    Goff0 = Gamma_OFF(theta_deg == 0);

    if numel(Gon0) ~= 1 || numel(Goff0) ~= 1
        error('A unique 0-degree reflection sample is required.');
    end

    % Selection proxies:
    % 1. Conventional phase-only: unit amplitude, normal incidence.
    proxyON{1} = exp(1i*angle(Gon0))*ones(nElements,1);
    proxyOFF{1} = exp(1i*angle(Goff0))*ones(nElements,1);

    % 2. Angle-independent loss-aware: actual complex 0-degree states.
    proxyON{2} = Gon0*ones(nElements,1);
    proxyOFF{2} = Goff0*ones(nElements,1);

    % 3. Angle-aware phase-only: angle-dependent phases, unit amplitude.
    proxyON{3} = exp(1i*angle(Gon));
    proxyOFF{3} = exp(1i*angle(Goff));

    % 4. Proposed angle- and loss-aware: actual complex coefficients.
    proxyON{4} = Gon;
    proxyOFF{4} = Goff;

    methodNames = { ...
        'All ON', ...
        'All OFF', ...
        'Conventional phase-only', ...
        'Angle-independent loss-aware', ...
        'Angle-aware phase-only', ...
        'Angle-and-loss-aware', ...
        'Exhaustive optimum'};

    selectedStates = zeros(7,nElements);
    candidateCounts = zeros(7,1);
    runtimes = zeros(7,1);
    powers = zeros(7,1);

    % All ON baseline
    selectedStates(1,:) = ones(1,nElements);
    candidateCounts(1) = 1;
    tic;
    [~, powers(1)] = ris_channel(Tx,Rx,selectedStates(1,:).', ...
                                  theta_deg,Gamma_ON,Gamma_OFF);
    runtimes(1) = toc;

    % All OFF baseline
    selectedStates(2,:) = zeros(1,nElements);
    candidateCounts(2) = 1;
    tic;
    [~, powers(2)] = ris_channel(Tx,Rx,selectedStates(2,:).', ...
                                  theta_deg,Gamma_ON,Gamma_OFF);
    runtimes(2) = toc;

    % Four alpha-sweep selectors
    for method = 1:4
        tic;
        bestPower = -Inf;
        bestState = zeros(nElements,1);

        for ia = 1:nAlpha
            alpha = alphaGrid(ia);

            scoreON = real(exp(-1i*alpha).*w.*proxyON{method});
            scoreOFF = real(exp(-1i*alpha).*w.*proxyOFF{method});

            % Deterministic tie rule: choose OFF on an exact tie.
            candidate = double(scoreON > scoreOFF);

            [~, candidatePower] = ris_channel( ...
                Tx,Rx,candidate,theta_deg,Gamma_ON,Gamma_OFF);

            if candidatePower > bestPower
                bestPower = candidatePower;
                bestState = candidate;
            end
        end

        row = method + 2;
        selectedStates(row,:) = bestState.';
        powers(row) = bestPower;
        candidateCounts(row) = nAlpha;
        runtimes(row) = toc;
    end

    % Exhaustive benchmark: all 512 possible configurations.
    allStates = dec2bin(0:511,nElements) - '0';
    allPowers = zeros(512,1);

    tic;
    for q = 1:512
        [~, allPowers(q)] = ris_channel( ...
            Tx,Rx,allStates(q,:).',theta_deg,Gamma_ON,Gamma_OFF);
    end
    runtimes(7) = toc;

    [powers(7), bestIndex] = max(allPowers);
    selectedStates(7,:) = allStates(bestIndex,:);
    candidateCounts(7) = 512;

    % Calculate gaps against exhaustive optimum.
    Popt = powers(7);
    gap_dB = zeros(7,1);
    allON_gap_dB = zeros(7,1);

    if Popt <= 0
        error('Exhaustive reference power must be positive.');
    end

    for m = 1:7
        if powers(m) > 0
            gap_dB(m) = 10*log10(powers(m)/Popt);
        else
            gap_dB(m) = -Inf;
        end

        if powers(1) > 0 && powers(m) > 0
            allON_gap_dB(m) = 10*log10(powers(m)/powers(1));
        elseif powers(m) == 0
            allON_gap_dB(m) = -Inf;
        else
            allON_gap_dB(m) = NaN;
        end
    end

    % Check heuristic and baseline powers against exhaustive optimum.
    tolerance = 1e-10*max(1,Popt);
    if any(powers(1:6) > Popt + tolerance)
        error('A selected method exceeded exhaustive optimum.');
    end

    % Output results.
    bitStrings = strings(7,1);
    for m = 1:7
        bitStrings(m) = string(sprintf('%d',selectedStates(m,:)));
    end

    result.comparison = table( ...
        methodNames(:), bitStrings, powers./Popt, gap_dB, ...
        allON_gap_dB, runtimes, candidateCounts, ...
        'VariableNames', {'method','bit_vector','normalized_target_power', ...
        'gap_to_optimum_dB','difference_from_all_ON_dB', ...
        'runtime_seconds','candidate_count'});
    
    result.all_states = allStates;
    result.all_512_objective_values = allPowers;
    result.optimal_state = selectedStates(7,:).';
    result.optimal_power = Popt;
    result.alpha_samples = nAlpha;
    result.geometry = detail;
    result.evaluation_channel = ...
        'Practical angle-dependent complex reflection channel';

end
