% Variable
R = 100000; % Komhs
C = 2 * 10^(-9); %nF
t = [0:.0005:.1]; % Time steps
Vin1 = sin(100*t); 
Vin2 = sin(100000*t);

% State Space matrixes
A = [-1/(R*C) 0 ; 1/(R*C) -1/(R*C)];
B = [1/(R*C) ; 0];
C = [0 1];
D = [0];

sys = ss(A, B, C, D);
y = lsim(sys, Vin1, t);
plot(t, y);
title("input of sin(100t)")

figure;
sys = ss(A, B, C, D);
y = lsim(sys, Vin2, t);
plot(t, y);
title("input of sin(100000t)")

figure;
bode(sys);