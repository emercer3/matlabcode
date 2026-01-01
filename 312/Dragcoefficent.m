temp = 298; % K
Proom = 86000; % Pa
R = 287;
rho = Proom / (temp*R);
Uinf = 26; %m/s
D = .0381; % m

theta = 0:10:180; % degrees
Pchange = [337.7, 314, 231.2, 117.5, -68.7, -223.8, -358.3, -410, -389.3, -358.3, -358.3, -358.3, -358.3, -358.3, -358.3, -358.3, -358.3, -358.3, -358.3]; % Pa
Cp = zeros(size(theta)); % Pressure coefficent

Pdynamic = .5*rho*Uinf.^2;

Cp_measured = Pchange ./ Pdynamic;

% theoretical Cp for potential flow cylinder (theta in degrees)
Cp_theory = 1 - 4 * (sind(theta)).^2;

% Drag coefficent
theta_rad = deg2rad(theta);
C_D = trapz(theta_rad, Cp_measured .* cos(theta_rad))
Red = (D * Uinf) / ((1.8366*10^-5)/rho);
% plot
figure;
plot(theta, Cp_measured, 'o-', 'LineWidth',1.5);
hold on;
plot(theta, Cp_theory, 's--', 'LineWidth',1.2);
hold off;
xlabel('\theta (deg)');
ylabel('C_p');
legend('Measured C_p (from Pchange)','Theoretical C_p = 1 - 4 sin^2\theta','Location','Best');
% grid on;
% title(sprintf('Cp comparison (V_{inf} = %.1f m/s, q = %.1f Pa)', Uinf, Pdynamic));