%  run_sim.m
%
%  Sample simulation of EOMs using built-in equation solver
theta = .25; % m
theta_dot = 0; % cm/s Interesting cases: 1, 10, 15, 100
X0 = [theta theta_dot];		% set initial conditions
t0 = 0;				% set initial time
tf = 3;				% set time to end integration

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



% % Parameters
% g = 9.81; % acceleration due to gravity (m/s^2)
% L = 1.0;  % length of the pendulum (m)
% theta0 = pi/4; % initial angle (radians)
% omega0 = 0;    % initial angular velocity (rad/s)
% tspan = [0 10]; % time span for the simulation (s)
% 
% % Define the differential equation
% pendulumODE = @(t, y) [y(2); -g/L * sin(y(1))];
% 
% % Initial conditions
% y0 = [theta0; omega0];
% 
% % Solve the ODE
% [t, y] = ode45(pendulumODE, tspan, y0);
% 
% % Extract the angle
% theta = y(:,1);
% 
% % Calculate the position of the pendulum bob
% x = L * sin(theta);
% y = -L * cos(theta);
% 
% % Plot the pendulum motion
% figure;
% for i = 1:length(t)
%     plot([0 x(i)], [0 y(i)], 'k-', 'LineWidth', 2); % rod
%     hold on;
%     plot(x(i), y(i), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r'); % bob
%     hold off;
%     axis equal;
%     axis([-L L -L L]);
%     xlabel('X Position (m)');
%     ylabel('Y Position (m)');
%     title('Simple Pendulum Simulation');
%     grid on;
%     pause(0.05); % pause to create animation effect
% end