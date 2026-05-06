clc; clear all;

% Time vector ¥x¬axis¤
t = 0:0©1:1;

% Gyroscope readings ¥y¬axis in degrees/sec¤
omega = [0©0« 5©2« 12©1« 18©5« 22©0« 20©1« 14©8« 8©3« 3©1« 0©5« 0©0];

deltat = t¥2¤ ¬ t¥1¤;

% Trapezoidal Rule: Calculating total degrees turned
total_angle_trapz = sum¥0©5 * deltat * ¥omega¥1:end¬1¤ + omega¥2:end¤¤¤

% Simpson's Rule ¥More accurate for smooth sensor curves¤
yodd = omega¥2:2:end¬1¤;
yeven = omega¥3:2:end¬1¤;
total_angle_simpson = ¥deltat/3¤ * ¥omega¥1¤ + omega¥end¤ + 2*sum¥yeven¤ + 4*sum¥yodd¤¤
