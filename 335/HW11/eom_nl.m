% eom_nl.m
% 
% Nonlinear equations of motion for pendulum

function xdot=eom_nl(t,x)

xdot = zeros(length(x),1);

% Variable
R1 = 10000;
Rm = .85;
Ja = 1;
Jm = 4*10^(-5);
n = 25;
L = .001;
b = .01;
Kt = .1;
Ke = .1;
ma = 10;
l = .3;
g = 9.81;
C = 5*10^(-6);
thetades = pi()/2;

theta = x(1);
w = x(2);
ea = x(3);
i = x(4);

% state equations
xdot(1) = w;	                	
xdot(2) = (1 / (Ja + (Jm*n^2))) * (Kt*i*n - b*w*n^2 - ma*g*l*sin(theta));
xdot(3) = (1 / (C*R1)) * (thetades - theta);
xdot(4) = (1/L) * (20*(thetades - theta) + ea - i*Rm - Ke*w*n);

