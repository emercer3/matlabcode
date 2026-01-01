%  run_sim.m
%
%  Sample simulation of EOMs using built-in equation solver
yg = .25; % m
yg_dot = 0; % cm/s Interesting cases: 1, 10, 15, 100
X0 = [yg yg_dot];		% set initial conditions
t0 = 0;				% set initial time
tf = 5;				% set time to end integration

% Call simulation program
[t,X] = ode45(@eom_nl,[t0 tf],X0);

% Separate the state variables for convenience
y = X(:,1);
y_dot = X(:,2);

% Plot the results
figure(1)
subplot(211);
plot(t,y);
grid;
xlabel('time (sec)');
ylabel('y (m)');
title('car suspension simulation -- vertical Position(Non-linear)');

subplot(212);
plot(t,y_dot);
grid;
xlabel('time (sec)');
ylabel('velocity (m/s)');
title('car suspension Simulation -- Speed(Non-linear)')

% Analytical Response
% Parameters from the eom_nl file.  This script cannot see those values,
% so we have to copy them here.
kt = 7* 10^5; %N/m						
g = 9.81; %m/s^2
c = 1*10^4; %N*s/m
m = 1814; % kg
f_f = 4 * 10^3; % N
% wn=sqrt(g/L) % rad/s
% zt=b/(m*L^2)/(2*wn) % damping ratio
% wd=wn*sqrt(1-zt^2);

% Equation for analytical solution for zero initial displacement and
% nonzero initial velocity.
% th_an=(theta_0_dot/wd)*exp(-zt*wn*t).*sin(wd*t);

% Add to figure
figure(1); subplot(2,1,1); line(t,th_an,'Color','r','LineStyle','--')
    legend('Numerical','Analytical')
    % Add velocity, but because I'm lazy, just differentiate the time
    % series above rather than computing the analytical derivative.
    subplot(2,1,2); line(t(2:end),diff(th_an)./diff(t),'Color','r','LineStyle','--')
return
%% Create a movie to animate the response
for k=1:length(t)
    figure(2)
    plot([0,L*sin(theta(k))],[0,-L*cos(theta(k))],'LineWidth',3,'Color','b'); grid on; axis square
    hold on;
    plot(L*sin(theta(k)),-L*cos(theta(k)),'Marker','o','MarkerSize',15,'MarkerFaceColor','b');
    hold off;
    xlim([-1,1]); ylim([-1,1]);
    M(k)=getframe;
end

% movie(M)

%% Equations of Motion in State Space Form
% A=[0, 1;
%     -m*g*L/(m*L^2), -b/(m*L^2)]
% B=[0; L/(m*L^2)]
% C=[1, 0]
% D=0
% 
% % Create a Matlab system object
% sys=ss(A,B,C,D)
% 
% % Compute the poles
% disp('The poles of the pendulum are (in rad/s)');
% pole(sys)
% 
% % Compute the response to a step force (F on the end of the pendulum)
% figure(2)
% step(sys)
