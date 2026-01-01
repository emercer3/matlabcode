%  run_sim.m
%
%  Sample simulation of EOMs using built-in equation solver
theta = -3*pi/4; % m
theta_dot = 0; % rad
X0 = [theta theta_dot];		% set initial conditions
t0 = 0;				% set initial time
tf = 5;				% set time to end integration
L = 1;

% Call simulation program
[t,X] = ode45(@eom_pendulum_nl,[t0 tf],X0);

% Separate the state variables for convenience
angle = X(:,1);
angelspeed = X(:,2);

x = L * sin(angle);
y = -L * cos(angle);

for i = 1:length(t)
    plot([0 x(i)], [0 y(i)], 'k-', 'LineWidth', 2); % rod
    hold on;
    plot(x(i), y(i), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r'); % bob
    hold off;
    axis equal;
    axis([-L L -L L]);
    xlabel('X Position (m)');
    ylabel('Y Position (m)');
    title('Simple Pendulum Simulation');
    grid on;
    pause(0.05); % pause to create animation effect
end