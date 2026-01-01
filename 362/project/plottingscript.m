% Convert y-coordinates to meters and smooth the data
yrough = newYCoordinates ./ 100; % Assuming newYCoordinates is in cm
ysmooth = smoothdata(yrough(2:end-7));
time = newTimeArray(2:end-7);

% Step 5: Plot y-coordinate versus time
figure;
subplot(3,1,1);
plot(time, ysmooth, '-o', 'Color', 'r', 'MarkerSize', 5);
xlabel('Time (s)');
ylabel('Position (m)');
title('Y Coordinate vs. Time');
grid on;

% Step 6: Calculate velocity
dy = diff(ysmooth); % Differences in y-coordinates
dt = diff(time); % Differences in time
velocity = dy ./ dt; % Velocity (dy/dt)

% Step 7: Calculate acceleration
d2y = diff(velocity); % Differences in velocity
dt2 = time(2:end) - time(1:end-1); % Time intervals for second derivative
acceleration = d2y ./ dt2(1:end-1); % Acceleration (d^2y/dt^2)

% Plot velocity
subplot(3,1,2);
plot(time(1:end-1), velocity, '-o', 'Color', 'g', 'MarkerSize', 5);
xlabel('Time (s)');
ylabel('Velocity (m/s)');
title('Velocity vs. Time');
grid on;

% Plot acceleration
subplot(3,1,3);
plot(time(1:end-2), acceleration, '-o', 'Color', 'b', 'MarkerSize', 5);
xlabel('Time (s)');
ylabel('Acceleration (m/s^2)');
title('Acceleration vs. Time');
grid on;
