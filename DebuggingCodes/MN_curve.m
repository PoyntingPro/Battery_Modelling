%% Motor torque-speed curve (idealised) - Energica Eva Ribelle PMASynRM
clear; clc; close all;

% Datasheet values
T_max   = 215;        % Nm, peak torque
P_peak  = 126e3;      % W, peak power
P_sust  = 110e3;      % W, sustained power
n_max   = 8500;       % rpm, speed at which rated power is given

% Base speeds (where the torque limit meets the power limit)
n_base_peak = (P_peak / T_max) * 60/(2*pi);   % rpm
n_base_sust = (P_sust / T_max) * 60/(2*pi);   % rpm

% Speed vector
n = linspace(0, n_max, 1000);        % rpm
w = n * 2*pi/60;                     % rad/s

% Torque limits: constant torque, then constant power
T_peak = min(T_max, P_peak ./ max(w, eps));
T_sust = min(T_max, P_sust ./ max(w, eps));

% Power curves
P_peak_curve = T_peak .* w / 1e3;    % kW
P_sust_curve = T_sust .* w / 1e3;    % kW

%% Plot
hfig1 = pub_figure;

c = colororder;

yyaxis left
plot(n, T_peak, '-',  'LineWidth', 2,"Color",c(1,:)); hold on
plot(n, T_sust, '--', 'LineWidth', 2,"Color",c(1,:));
ylabel('Torque in Nm');
ylim([0 250]);

yyaxis right
plot(n, P_peak_curve, 'r-',  'LineWidth', 1.5,"Color",c(2,:));
plot(n, P_sust_curve, 'r--', 'LineWidth', 1.5,"Color",c(2,:));
ylabel('Power in kW');
ylim([0 150]);

xlabel('Motor speed in RPM');
title('Torque-speed curve');
legend('Peak torque','Sustained torque','Peak power','Sustained power', ...
       'Location','northeast');
grid on; xlim([0 n_max]);


pub_format(hfig1);

fprintf('Base speed (peak):      %.0f rpm\n', n_base_peak);
fprintf('Base speed (sustained): %.0f rpm\n', n_base_sust);
fprintf('Torque at %d rpm (peak):      %.1f Nm\n', n_max, P_peak/(n_max*2*pi/60));
fprintf('Torque at %d rpm (sustained): %.1f Nm\n', n_max, P_sust/(n_max*2*pi/60));