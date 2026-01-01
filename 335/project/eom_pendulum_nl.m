% eom_nl.m
% 
% Nonlinear equations of motion for pendulum

function xdot=eom_nl(t,x)

xdot = zeros(length(x),1);
% define input parameters						
g = 9.81; % m/s^2
L = 1; % m

theta = x(1);
theta_dot = x(2);
% state equations
xdot(1) = theta_dot;	                	
xdot(2) = (-g/L) * sin(theta);