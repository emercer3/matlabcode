% RacingFunction2024a('init');
% hold off
% x = 5:.1:10;
% y = RacingFunction2024a(x);
% plot(x, y);
% hold on
% plot(x, x*0,'k');
% 
% 
% [xr, yr, n] = SpeedySolver1_6512(@RacingFunction2024a, .0001);
% disp(xr);
% disp(yr);
% disp(n);

% SPEEDY SOLVER 1 TESTER

correct = 0;
d = 1;
tol = .01;
while correct ~= 1000
    RacingFunction2024a('init');
    tic;   
    [xr, yr, n] = SpeedySolver1_6512(@RacingFunction2024a, tol);
    t(d) = toc;
    if (RacingFunction2024a(xr+tol) < 0) && (RacingFunction2024a(xr-tol) > 0) && (abs(yr) < tol) && (xr < 10) && (xr > 5)
        correct = 1 + correct;
    elseif (RacingFunction2024a(xr+tol) > 0) && (RacingFunction2024a(xr-tol) < 0) && (abs(yr) < tol) && (xr < 10) && (xr > 5)
        correct = 1 + correct;
    end
    d = d+1;
end
% disp(d-1);
disp(correct);
disp(sum(t));

% 
% RacingFunction2024b('init');
% hold off
% x = 5:.1:10;
% y = RacingFunction2024b(x);
% plot(x, y);
% hold on
% plot(x, x*0,'k');
% 
% [xr, yr, n] = SpeedySolver2_6512(@RacingFunction2024b, .01);
% disp(xr);
% disp(yr);
% disp(n);



% SPEEDY SOLVER 2 TESTER

% correct = 0;
% d = 1;
% tol = .01;
% 
% while correct ~= 1000
%      RacingFunction2024b('init');
%      tic;
%      [xr, yr, n] = SpeedySolver2_6512(@RacingFunction2024b, tol);
%      t(d) = toc;
%      if RacingFunction2024b(xr+tol) < 0 && RacingFunction2024b(xr-tol) > 0 && abs(yr) < tol && xr < 10 && xr > 5
%          correct = 1 + correct;
%      elseif RacingFunction2024b(xr-tol) < 0 && RacingFunction2024b(xr+tol) > 0 && abs(yr) < tol && xr < 10 && xr > 5
%          correct = 1 + correct;
%      else
%          disp(xr);
%          disp(yr);
%      end
%      d = d+1;
%      % disp(d);
% end
% % disp(d-1);
% disp(correct);
% disp(sum(t));
