i = 0; % m
w = 0; % cm/s Interesting cases: 1, 10, 15, 100
X0 = [i w 0 0];		% set initial conditions
t0 = 0;				% set initial time
tf = 4;				% set time to end integration

% Call simulation program
[t,X] = ode45(@eom_nl,[t0 tf],X0);

% Separate the state variables for convenience
theta = X(:,1);
w = X(:,2);
ea = X(:,3);
i = X(:,4);

plot(t, theta);
xlabel("time (s)")
ylabel("position of arm (rad)")
