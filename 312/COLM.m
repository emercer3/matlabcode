rho = 1000; % kg/m^3
D1 = .3215/39.37; % m
D = .3125 * .0254; % m
A = (3.1415*D*D) / 4; % m^2
mass = [.2, .4, .6]; % kg
g = 9.8; % m/s^2

dg90measured  = [20/66.63, 20/45.3, 20/36.31]; % L/s
dg120measured = [20/82.42, 20/62.3, 20/48.98]; % L/s
dg180measured = [20/87.33, 20/65.03, 20/53.03]; % L/s

Q90pred  = sqrt((-mass*A*g) ./ (rho*(cosd(90)-1)))  * 1000; % L/s
Q120pred = sqrt((-mass*A*g) ./ (rho*(cosd(120)-1))) * 1000; % L/s
Q180pred = sqrt((-mass*A*g) ./ (rho*(cosd(180)-1))) * 1000; % L/s

% Colors for consistency across measured and predicted
color90  = [0 0.4470 0.7410];  % blue
color120 = [0.8500 0.3250 0.0980]; % orange
color180 = [0.4660 0.6740 0.1880]; % green

% Plot measured (solid dots)
plot(mass, dg90measured,  'o', 'MarkerFaceColor', color90,  'Color', color90,  'MarkerSize', 5, 'DisplayName', 'Measured 90°'); hold on;
plot(mass, dg120measured, 'o', 'MarkerFaceColor', color120, 'Color', color120, 'MarkerSize', 5, 'DisplayName', 'Measured 120°');
plot(mass, dg180measured, 'o', 'MarkerFaceColor', color180, 'Color', color180, 'MarkerSize', 5, 'DisplayName', 'Measured 180°');

% Plot predicted (stars)
plot(mass, Q90pred,  '*', 'Color', color90,  'MarkerSize', 5, 'DisplayName', 'Predicted 90°');
plot(mass, Q120pred, '*', 'Color', color120, 'MarkerSize', 5, 'DisplayName', 'Predicted 120°');
plot(mass, Q180pred, '*', 'Color', color180, 'MarkerSize', 5, 'DisplayName', 'Predicted 180°');

xlabel('Mass (kg)');
ylabel('Volumetric Flow Rate (L/s)');
legend({'Measured 90°', 'Measured 120°', 'Measured 180°', ...
        'Predicted 90°', 'Predicted 120°', 'Predicted 180°'}, ...
        'Location', 'northwest');

xlim([0.1 0.7]);  % 👈 sets the x-axis from 0 to 0.8
grid off;
