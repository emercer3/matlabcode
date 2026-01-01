D = 13.3/ pi;
d = .535;
h1 = 5-.06;
h2 = 3.33;
h3 =1.66;

g = 32.174 *12;
A = (pi*D^2)/4;

V = [A*h1, A*h1, A*h1, A*h2, A*h2, A*h2, A*h3, A*h3, A*h3];
t = [16, 15.64, 16.05, 13.03, 12.11, 12.58, 9.16, 9.1, 8.4];

hfit = linspace(h1, h3, 100);  % 100 smooth height points
tpred = (2 * sqrt(hfit) * D^2) ./ (0.61 * d^2 * sqrt(2 * g));  % predicted time
Vp = A * hfit;  % corresponding volumes

% Plot
plot(V, t, 'o', 'LineStyle', 'none', 'DisplayName', 'Measured');
hold on;
plot(Vp, tpred, '-', 'LineWidth', 2, 'DisplayName', 'Predicted');

xlabel('Volume (in^3)');
ylabel('Time (s)');
legend('Location', 'northwest');
legend([V, Vp], {'Measured', 'Predicted'});
grid off;
