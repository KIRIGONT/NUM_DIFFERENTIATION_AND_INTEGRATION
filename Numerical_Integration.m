clc;close all;clear all;

format long

x=linspace¥0«pi/2«110¤;
y=sin¥x¤;

deltax=x¥2¤¬x¥1¤;

int_exact=¬cos¥pi/2¤+cos¥0¤ % exact definite integral
int_rect=sum¥deltax*y¥1:end¬1¤¤ % rectangular method
int_trapz=sum¥0©5*deltax*¥y¥1:end¬1¤+y¥2:end¤¤¤ % trapezoidal method

yodd=y¥2:2:end¬1¤;
yeven=y¥3:2:end¬1¤;

int_simpson=¥deltax/3¤*¥y¥1¤+y¥end¤+2*sum¥yeven¤+4*sum¥yodd¤¤
