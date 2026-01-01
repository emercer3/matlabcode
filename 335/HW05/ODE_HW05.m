%  run_sim.m
%
%  Sample simulation of EOMs using built-in equation solver
theta_dotm = 0; % rad
theta_doth = 0; % rad
thetam = 0; % rad
thetah = .1; % rad
X0 = [theta_dotm theta_doth thetam thetah];		% set initial conditions
t0 = 0;				% set initial time
tf = 2;				% set time to end integration
% thetam = x(1);
% theta_dotm = x(2);
% thetah = x(1);
% theta_doth = x(2);

% Call simulation program
[t,X] = ode45(@eom_nl,[t0 tf],X0);

% Separate the state variables for convenience
y = X(:,4);
y_dot = X(:,1);

% Plot the results
figure(1)
subplot(211);
plot(t,y);
grid;
xlabel('time (sec)');
ylabel('theta_dot (rads/s)');
title('computer disk -- head motion(Non-linear)');

% subplot(212);
% plot(t,y_dot);
% grid;
% xlabel('time (sec)');
% ylabel('omega (rads/s)');
% title('computer disk Simulation -- Speed(Non-linear)')

% Analytical Response
% Parameters from the eom_nl file.  This script cannot see those values,
% so we have to copy them here.
Im = .1; % kg-m^2						
Ih = .01; % kg-m^2
b = .04; %N-m-sec/rad
k = 10; % N-m/rad
bm = .1; % N-m-sec/rad
Tm = 10*cos(20*t); % N-m 
% wn=sqrt(g/L) % rad/s
% zt=b/(m*L^2)/(2*wn) % damping ratio
% wd=wn*sqrt(1-zt^2);

% Equation for analytical solution for zero initial displacement and
% nonzero initial velocity.
% th_an=(theta_0_dot/wd)*exp(-zt*wn*t).*sin(wd*t);

% Add to figure
% figure(1); subplot(2,1,1); line(t,th_an,'Color','r','LineStyle','--')
%     legend('Numerical','Analytical')
%     % Add velocity, but because I'm lazy, just differentiate the time
%     % series above rather than computing the analytical derivative.
%     subplot(2,1,2); line(t(2:end),diff(th_an)./diff(t),'Color','r','LineStyle','--')
% return
