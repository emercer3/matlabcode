% eom_nl.m
% 
% Nonlinear equations of motion for pendulum

function thetadot=eom_nl(t,x)

thetadot = zeros(length(x),1);
% define input parameters
Im = .1; % kg-m^2						
Ih = .01; % kg-m^2
b = .04; %N-m-sec/rad
k = 10; % N-m/rad
bm = .1; % N-m-sec/rad
Tm = 10 * cos(20*t); % N-m 


theta_dotm = x(1);
theta_doth = x(2);
thetam = x(3);
thetah = x(4);

% state equations
thetadot(1) = (1/Im) * ( -theta_dotm*(b + bm) - k*thetam + b*theta_doth + k*thetah + Tm);	                	
thetadot(2) = (1/Ih) * ( b*theta_dotm + k*thetam -b*theta_doth - k*thetah);
thetadot(3) = theta_dotm;
thetadot(4) = theta_doth;