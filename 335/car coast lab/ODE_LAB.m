%  run_sim.m
%
%  Sample simulation of EOMs using built-in equation solver
x = 0; % m
x_dotn = 25.7681;       % m/s
x_dots = 25.6462;       % m/s
X0n = [x ; x_dotn];		% set initial conditions for traveling north
X0s = [x ; x_dots];     % set initial conditions for traveling south
t0 = 0;				    % set initial time
tfn = 36;				% set time to end integration for north
tfs = 93;               % set time to end integration for south

% Call simulation program
[tn,XN] = ode45(@eom_nl,[t0 tfn],X0n);
[ts,XS] = ode45(@eom_nl1,[t0 tfs],X0s);
% Separate the state variables for convenience
position_n = XN(:,1);
velocity_n = XN(:,2);

position_s = XS(:,1);
velocity_s = XS(:,2);

% Plot the results North data then anylitical

plot(t2, v2, 'k');
hold on;
plot(tn,velocity_n, 'r');

xlabel('time (sec)');
ylabel('velocity (m/s)');
title('car coast simulation -- velocity over time');


% Plots the results South data then anylitical

hold on;
plot(t1, v1, 'k');
hold on;
plot(ts,velocity_s, 'b');

% legend for data
legend("north", "south", "data");


