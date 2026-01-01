clear all;


% Animate the pendulum
% figure;
% for i = 1:int64(length(t))/500:length(t)
%     clf;
%     hold on;
%     % Draw cart
%     rectangle('Position', [cart_pos(i) - 0.1, -0.05, 0.2, 0.1], 'FaceColor', [0.2, 0.2, 0.8]);
%     % Draw pendulum
%     pend_x = cart_pos(i) - l * sin(pend_angle(i));
%     pend_y = l * cos(pend_angle(i));
%     plot([cart_pos(i), pend_x], [0, pend_y], 'k-', 'LineWidth', 2);
%     plot(pend_x, pend_y, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
%      xlim([-1.5, 1.5]);
%      ylim([-1.5, 1.5]);
%     xlabel('Position (m)');
%     ylabel('Height (m)');
%     title('Inverted Pendulum Upright Stabilization');
%     grid on;
%     pause(0.01);
% end

% Plot results
% figure;
% subplot(3, 1, 1);
% plot(t, cart_pos, 'b', 'LineWidth', 1.5);
% xlabel('Time (s)');
% ylabel('Cart Position (m)');
% title('Cart Position vs Time');
% grid on;
% 
% subplot(3, 1, 2);
% plot(t, pend_angle, 'r', 'LineWidth', 1.5);
% xlabel('Time (s)');
% ylabel('Pendulum Angle (rad)');
% title('Pendulum Angle vs Time');
% grid on;

% subplot(3,1,3);
for i = [1:2:6]
    [f, t] = graph(1, i);
    plot(t, f);
    hold on;
end

title('Force vs Time');
xlabel('Time (s)');
ylabel('Force (N)');
legend('l = 1', 'l = 3', 'l = 5');
grid on;

function [f, t] = graph(m, l)
    % m = 1; %mass of point mass (kg)
    M = 10; %mass of cart (kg)
    M1 = M+m; %combine mass of cart and point mass (kg)
    % l = 1; %length of the pendulum (m)
    g = 9.81; %gravetational constant (m/s^2)
    
    %Control Functions 
    k = 100; %unit
    b = 5; %unit
    
    
    
    % new [x xdot theta thetadot]
    % State vector [x theta xdot theta dot]
     X = [1 0 0 0;
         0 M1 0 m;
         0 0 1 0;
         0 -1 0 l];
     
     Y = [0 1 0 0;
         0 0 0 0;
         0 0 0 1;
         0 0 g 0];
    A = X\Y; %Maybe need to do this on every iteration 
    
    
    B= [0;
        1;
        0;
        0];
    
    C = [0 0 M1*(-k*l-g) -b*l*(M1)];
    %Z = [0 -k*M1 0 -b*M1];
    %B = Z + (m*l)*A(4, :);
    %Simulation params
    
    T = 2;                   % Simulation duration (s)           
    x0 = [0;-.1; .1; 0]; % Initial conditions [cart_pos; pend_angle; cart_vel; pend_ang_vel]
    f0 = 0;
    
    u = @(x) C*x;
    dxdt = @(t, x) (X\Y)*x + (X\(B * u(x)));
    tspan = [0 T];
    [t, x] = ode45(dxdt, tspan, x0);
    cart_pos = x(:, 1);
    pend_angle = x(:, 3);
    f = zeros(length(tspan), 1);
    for i=1:length(t)
        f(i)=u(x(i,:)');
    end
end