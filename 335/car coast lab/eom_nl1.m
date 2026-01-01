% eom_nl1.m
% traveling south

function xdot = eom_nl1(t,v)

xdot = zeros(length(v),1);
% define input parameters
ap = 1.8796 * 1.27; % m^2						
g = 9.81;           % m/s^2
pf = 1.06;          % kg/m^3
m = 1760 + 150;     % kg
cd = .35;           % drag coeficents
uk = .0171;         % friction coeficent
theta_deg1 = deg2rad(.9074); % degrees -> radians

x = v(1);
x_dot = v(2);
% state equations
xdot(1) = x_dot;	                	
xdot(2) =  (g * sin(theta_deg1)) - ((cd * ap * pf * x_dot^2) / (2*m)) - (uk * g * cos(theta_deg1));