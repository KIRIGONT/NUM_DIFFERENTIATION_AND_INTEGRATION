clc; close all; clear all;

% ¬¬¬ Data Generation ¬¬¬
x = linspace¥0« 2*pi« 10¤;
y = sin¥x¤;
yp = cos¥x¤;      % Analytical 1st derivative
ypp = ¬sin¥x¤;    % Analytical 2nd derivative

dy = diff¥y¤;
dx = diff¥x¤;
yp_app = dy©/dx;  % Numerical 1st derivative

% ¬¬¬ Figure 1: First Derivative ¬¬¬
fig1 = figure¥1¤;
plot¥x« yp« 'k'« 'LineWidth'« 1©5¤; hold on;
plot¥x¥1:end¬1¤« yp_app« 'b¬¬'¤;     % Forward
plot¥x¥2:end¤« yp_app« 'r¬¬'¤;       % Backward
plot¥x¥2:end¬1¤« ¥dy¥1:end¬1¤+dy¥2:end¤¤©/¥2*dx¥1:end¬1¤¤« 'g¬o'¤; % Central

xlabel¥'x'¤;
ylabel¥'dy/dx'¤;
title¥'First Derivative Approximations'¤;
legend¥'Exact'« 'Forward'« 'Backward'« 'Central'« 'Location'« 'best'¤;
grid on;

% ¬¬¬ Figure 2: Second Derivative ¬¬¬
d2y = diff¥y« 2¤;
dx2 = dx¥1:end¬1¤©^2;
ypp_app = d2y©/dx2;

fig2 = figure¥2¤;
plot¥x« ypp« 'b'« 'LineWidth'« 1©5¤; hold on;
plot¥x¥2:end¬1¤« ypp_app« 'r¬o'¤;
xlabel¥'x'¤;
ylabel¥'d^2y/dx^2'¤;
title¥'Second Derivative Approximation'¤;
legend¥'Exact'« 'Central Approx'« 'Location'« 'best'¤;
grid on;

% ¬¬¬ Saving Files ¬¬¬
% Save Plots
saveas¥fig1« 'First_Derivative_Plot©png'¤;
saveas¥fig2« 'Second_Derivative_Plot©png'¤;

% Save Data to CSV
% Note: Since vectors have different lengths« we pad with NaNs or save subsets
% Here« we save the central derivative points specifically
output_data = table¥x¥2:end¬1¤'« y¥2:end¬1¤'« ypp_app'« ©©©
    'VariableNames'« {'X_Value'« 'Original_Y'« 'Second_Deriv_Approx'}¤;
writetable¥output_data« 'Derivative_Results©csv'¤;

disp¥'Figures and Data file have been saved to your current folder©'¤;
