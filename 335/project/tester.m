% Parameters
g = 9.81; % acceleration due to gravity (m/s^2)
L = 1.0; % length of the pendulum (m)
m = 1.0; % mass of the pendulum (kg)
A = 5.0; % amplitude of the external force
omega = 2.0; % frequency of the external force

% Initial conditions
theta0 = 5*pi/4; % initial angle (45 degrees)
omega0 = 0; % initial angular velocity

% Time span
tspan = [0 3]; % time range for the simulation


% Solve the ODE
[t, y] = ode45(@pendulum, tspan, [theta0 omega0]);

% Extract the angle
theta = y(:,1);

% Calculate the position of the mass
x = L * sin(theta);
y = -L * cos(theta);

% Plot the pendulum motion
figure;
for i = 1:length(t)
    plot([0 x(i)], [0 y(i)], 'k-', 'LineWidth', 2); % rod
    hold on;
    plot(x(i), y(i), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r'); % mass
    hold off;
    axis equal;
    axis([-L L -L L]);
    xlabel('X Position (m)');
    ylabel('Y Position (m)');
    title('Pendulum Simulation');
    grid on;
    drawnow;
end

% Equations of motion
function dydt = pendulum(t, y)
    g = 9.81; % acceleration due to gravity (m/s^2)-
    L = 1.0; % length of the pendulum (m)
    m = 1.0; % mass of the pendulum (kg)
    k = 100.0; % amplitude of the external force
    b = 50;% damper
    theta = y(1);
    omega = y(2);
    % External force to make the pendulum oscillate upwards
    F_ext = k * sin(theta) + b * cos(omega);
    dydt = [omega; -g/L * sin(theta) + F_ext];
end