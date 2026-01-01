% Variable
R = 10000; % Komhs
L = .001; % H
C = 10 * 10^(-6); %uF
t = [0:.0005:.1]; % Time steps


% State Space matrixes
A = [-R/L -1/L ; 1/C 0];
B = [1/L ; 0];
C = [1 0];
D = [0];

sys = ss(A, B, C, D);
% sys = tf(num, den);
tf(sys);
roots = pole(sys)
% roots
