% eom_nl.m
% 
% Nonlinear equations of motion for pendulum

function xdot=eom_nl_(t,x)

thetadot = zeros(length(x),1);
% define input parameters
Im = .1; % kg-m^2						
Ih = .01; % kg-m^2
b = .04; %N-m-sec/rad
k = 10; % N-m/rad
bm = .1; % N-m-sec/rad


theta_dotm = x(1);
theta_doth = x(2);
thetam = x(3);
thetah = x(4);

% state equations
thetadot(1) = (1/Ih) * ( -k*(thetam - thetah) - b*(theta_dotm - theta_doth) - (bm * theta_dotm));	                	
thetadot(2) = (1/Im) * ( k*(thetam - thetah) + b*(theta_dotm - theta_doth));
thetadot(3) = theta_dotm;
thetadot(4) = theta_doth;