
function [h, P, detail] = ris_channel(Tx, Rx, b, ...
    theta_samples_deg, Gamma_ON, Gamma_OFF)
% RIS_CHANNEL Practical 9-element spherical-wave channel.
%
% State convention: 1 = ON, 0 = OFF.
% Reflection coefficients are already surface-referenced.
% No direct path, multipath, coupling, or element pattern included.

    % Physical constants and RIS geometry
    f = 5.8e9;
    c = 299792458;
    k = 2*pi*f/c;
    pitch = 0.028;
    N = 9;

    % Validate input dimensions
    if numel(Tx) ~= 3 || numel(Rx) ~= 3
        error('Tx and Rx must each contain 3 coordinates.');
    end

    if numel(b) ~= N
        error('State vector must contain exactly 9 elements.');
    end

    if any(~ismember(b(:), [0 1]))
        error('State vector must contain only 0 and 1.');
    end

    if any(~isfinite(Tx(:))) || any(~isfinite(Rx(:)))
        error('Tx and Rx coordinates must be finite.');
    end

    theta_samples_deg = theta_samples_deg(:);
    Gamma_ON = Gamma_ON(:);
    Gamma_OFF = Gamma_OFF(:);
    b = b(:);

    if numel(theta_samples_deg) ~= numel(Gamma_ON) || ...
       numel(theta_samples_deg) ~= numel(Gamma_OFF)
        error('Angle and Gamma arrays must have equal lengths.');
    end

    if numel(theta_samples_deg) < 2 || ...
       any(~isfinite(theta_samples_deg)) || ...
       any(diff(theta_samples_deg) <= 0)
        error('Angle samples must be finite, unique and increasing.');
    end

    if any(~isfinite(real(Gamma_ON))) || ...
       any(~isfinite(imag(Gamma_ON))) || ...
       any(~isfinite(real(Gamma_OFF))) || ...
       any(~isfinite(imag(Gamma_OFF)))
        error('Reflection coefficients must be finite.');
    end

    if any(theta_samples_deg < 0 | theta_samples_deg > 45)
        error('Measured angle samples must lie between 0 and 45 degrees.');
    end

    % Create centered 3 x 3 RIS coordinates.
    % meshgrid followed by (:) defines the element ordering.
    axis_pos = (-1:1)*pitch;
    [X, Y] = meshgrid(axis_pos, axis_pos);
    element_pos = [X(:), Y(:), zeros(N,1)];

    % Transmitter-to-element and element-to-receiver distances
    Tx = Tx(:).';
    Rx = Rx(:).';

    r_Tn = sqrt(sum((element_pos - Tx).^2, 2));
    r_nR = sqrt(sum((Rx - element_pos).^2, 2));

    if any(r_Tn == 0) || any(r_nR == 0)
        error('Tx or Rx cannot coincide with a RIS element.');
    end

    % Incidence polar angle and azimuth
    theta_n = acosd((Tx(3) - element_pos(:,3))./r_Tn);

    phi_n = atan2d(Tx(2) - element_pos(:,2), ...
                   Tx(1) - element_pos(:,1));

    % Reject unsupported angles. Never extrapolate.
    if any(theta_n < 0 | theta_n > 45)
        error('Geometry has incidence angles outside [0,45] degrees.');
    end

    if any(theta_n < min(theta_samples_deg) | ...
           theta_n > max(theta_samples_deg))
        error('Geometry exceeds the measured interpolation range.');
    end

    % Interpolate real and imaginary parts separately.
    Gamma_ON_n = interp1(theta_samples_deg, real(Gamma_ON), ...
                         theta_n, 'linear') + ...
                 1i*interp1(theta_samples_deg, imag(Gamma_ON), ...
                            theta_n, 'linear');

    Gamma_OFF_n = interp1(theta_samples_deg, real(Gamma_OFF), ...
                          theta_n, 'linear') + ...
                  1i*interp1(theta_samples_deg, imag(Gamma_OFF), ...
                             theta_n, 'linear');

    % Select the practical reflection coefficient for each element.
    Gamma_n = Gamma_OFF_n;
    Gamma_n(b == 1) = Gamma_ON_n(b == 1);

    % Relative spherical-wave propagation factor
    w_n = exp(-1i*k*(r_Tn + r_nR))./(r_Tn.*r_nR);

    % RIS channel and relative power
    h = sum(Gamma_n .* w_n);
    P = abs(h)^2;

    % Return useful diagnostics
    detail.frequency_Hz = f;
    detail.wavenumber = k;
    detail.element_pos_m = element_pos;
    detail.r_Tn_m = r_Tn;
    detail.r_nR_m = r_nR;
    detail.theta_n_deg = theta_n;
    detail.phi_n_deg = phi_n;
    detail.state = b;
    detail.Gamma_ON_n = Gamma_ON_n;
    detail.Gamma_OFF_n = Gamma_OFF_n;
    detail.Gamma_n = Gamma_n;
    detail.w_n = w_n;
    detail.azimuth_independent_approximation = true;
end

