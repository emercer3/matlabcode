function [b, r2, e] = Regression1Tool_6512(x,y)

%===================================================================BEGIN-HEADER=====
% FILE:     Regression1Tool_6512(x,y).m
% AUTHOR:   Ethan Mercer
% DATE:     march 18, 2024
% 
% PURPOSE: to produce the regression coeficents from a set of x and y data
%
%
% INPUTS: x, y; data that can be row or column vectors
% 
% 
% OUTPUT: b, r2, e; vector or regresson coeficcetns (offset, slope),  r2
% value, and a vector of residuals
%
%
% NOTES: Your function MUST include the "BEGIN-HEADER" and "END-HEADER" lines (without these, the autograder doesn't know how to separate your header from your code)
%
%
% VERSION HISTORY
% V1 - 
% V2 - 
% V3 - 
% 
%===================================================================END-HEADER======
n = length(x);      
ybar = sum(y)/n;    % caculates the averages for finding latter stuff  
xbar = sum(x)/n;
sum1 = 0;           % intitalize counters
sum3 = 0;
St = 0;
Sr = 0;

for i = 1:n
    sum1 = sum1 + ( x(i) * y(i) );      % sum1 -4 are the sumations for caculates slope
    sum3 = sum3 + ( x(i)^2 );
end
sum1 = n * sum1;
sum2 = sum(x) * sum(y);
sum3 = n * sum3;
sum4 = sum(x)^2;

b(2) = (sum1 - sum2) / (sum3 - sum4);   % a1 slope
b(1) = ybar - ( b(2) * xbar );          % a0 offset

for i = 1:n
    e(i) = y(i) - ( b(1) + ( b(2) * x(i) ) );   % caculates residual
    Sr = Sr + ( e(i)^2 );                       % used for finding r2
    St = St + ( (y(i) - ybar)^2 );              % used for finding r2
end

r2 = (St - Sr) / St;        % final caculates for r2


