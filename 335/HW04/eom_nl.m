% eom_nl.m
% 
% Nonlinear equations of motion for pendulum

function xdot=eom_nl(t,x)

xdot = zeros(length(x),1);
% define input parameters
kt = 7* 10^5; %N/m						
g = 9.81; %m/s^2
c = 1*10^4; %N*s/m
m = 1814; % kg
f_f = 4 * 10^3; % N

yg = x(1);
yg_dot = x(2);
% state equations
xdot(1) = yg_dot;	                	
xdot(2) = (-f_f/m)*sign(yg_dot)- (kt/m)*yg;