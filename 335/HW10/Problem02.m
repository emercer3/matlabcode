% Variable
clear
load HW9_ShakerTF.mat
R = .4; % omhs
L = .00013; % H
K = 2.4; % V/s
m = .09; % kg
k = 2630; % N/m
b = 0;% Variable

% State Space matrixes
A = [-R/L -K/L 0; K/m -b/m -k/m; 0 1 0];
B = [1/L; 0; 0];
C = [0 0 1];
D = [0];

% G = C\(I - A).*B + D;

ws = fs*2*pi;
G_an = zeros(1,length(ws));
% Get Transfer Function
for ii = 1:length(ws)
    G_an(ii) = (C*((1i*ws(ii)*eye(size(A,1),size(A,2))-A)\B)+D);
    % Derive 2X to get acceleration
    G_an(ii) = G_an(ii)*(1i*ws(ii))^2;
end

semilogy(fs,abs(G),'k','LineWidth',2)
hold on;
semilogy(ws./2/pi,abs(G_an),'r','LineWidth',2)
xlim([100 2000])
grid on

L = .00026; % H new inductance

A = [-R/L -K/L 0; K/m -b/m -k/m; 0 1 0];
B = [1/L; 0; 0];
C = [0 0 1];
D = [0];

% G = C\(I - A).*B + D;

ws = fs*2*pi;
G_an = zeros(1,length(ws));
% Get Transfer Function
for ii = 1:length(ws)
    G_an(ii) = (C*((1i*ws(ii)*eye(size(A,1),size(A,2))-A)\B)+D);
    % Derive 2X to get acceleration
    G_an(ii) = G_an(ii)*(1i*ws(ii))^2;
end

hold on;
semilogy(ws./2/pi,abs(G_an),'b','LineWidth',2)
legend("data", "L = .13 mH", "L= .26 mH")