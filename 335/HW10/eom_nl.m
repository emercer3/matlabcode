% eom_nl.m
% 
% Nonlinear equations of motion for pendulum

function xdot=eom_nl(t,x)

xdot = zeros(length(x),1);

% Variable
Jm = 1 * 10^(-4);
Jf = .1;
R = 1.1; % Komhs
L = .001; % H
K = .02;
bm = 0;
bf = 0;
v = 1; % Time steps


i = x(1);
w = x(2);
% state equations
xdot(1) = (1/L) * (v - R*i - K*w);	                	
xdot(2) = (1/(Jm + Jf*(1/100))) * (-bm*w - bf*w*(1/100) + K*i);

