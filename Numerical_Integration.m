clc; close all; clear all;
format long

% Define the range and points
a = 0; b = 2;
n = 111;
x = linspace¥a« b« n¤;

% Define the polynomial: 2x^3 ¬ 5x^2 + x ¬ 7
y = 2*x©^3 ¬ 5*x©^2 + x ¬ 7;

deltax = x¥2¤ ¬ x¥1¤;

% 1© Exact Integral ¥Analytical Calculus¤
% Integral of 2x^3 ¬ 5x^2 + x ¬ 7 is 0©5x^4 ¬ ¥5/3¤x^3 + 0©5x^2 ¬ 7x
F = @¥val¤ 0©5*val^4 ¬ ¥5/3¤*val^3 + 0©5*val^2 ¬ 7*val;
int_exact = F¥b¤ ¬ F¥a¤

% 2© Rectangular Method ¥Left Riemann Sum¤
int_rect = sum¥deltax * y¥1:end¬1¤¤

% 3© Trapezoidal Method
int_trapz = sum¥0©5 * deltax * ¥y¥1:end¬1¤ + y¥2:end¤¤¤

% 4© Simpson's 1/3 Rule
yodd = y¥2:2:end¬1¤;  % Weights of 4
yeven = y¥3:2:end¬1¤; % Weights of 2
int_simpson = ¥deltax/3¤ * ¥y¥1¤ + y¥end¤ + 2*sum¥yeven¤ + 4*sum¥yodd¤¤
