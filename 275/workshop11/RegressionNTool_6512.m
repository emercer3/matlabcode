function [b, r2, e] = RegressionNTool_6512(x,y,n)

%===================================================================BEGIN-HEADER=====
% FILE:     RegressionNTool_6512(x,y).m
% AUTHOR:   Ethan Mercer
% DATE:     march 18, 2024
% 
% PURPOSE: to produce the regression coeficents from a set of x and y data
%
%
% INPUTS: x, y, n; data that can be row or column vectors, n is the degree
% of polynomial to use for fitting
% 
% 
% OUTPUT: b, r2, e; vector or regresson coeficentx s (offset, slope),  r2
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
% fh = @(x) x.^n;s
% x = [1,2,3,4]
% n = 3;
% y = x;
o = x;



if iscolumn(x)              % checks to see if data is a row
    for i = 1:n-1
        x = [x (o.^(i+1))]; % caculates the funciton to the poly degree
    end
    z = ones(size(x(:, 1)));
    Z = [z x];              % adds on column of ones
else                        % makes column if its a row
    x = transpose(x);
    o = transpose(o);       % makes column for geting correct polynomial count
    for i = 1:n-1
        x = [x (o.^(i+1))];     % caculates the funciton to the poly degree
    end
    y = transpose(y);
    z = ones(size(x(:, 1)));
    Z = [z x];                  % adds on column of ones
end
Zsquare = transpose(Z) * Z;      % this and next line caculate y intersept and slopes.
b = Zsquare\(transpose(Z)*y);

e = y - ( Z * b);                % residual is caculated, already matrix

b = transpose(b);

Sr = 0;
St = 0;
ybar = sum(y)/length(y);        % caculates average
for i = 1:length(x)
    %e(i) = y(i) - ( b(1) + (b(2) * x(i)) );
    Sr = Sr + ( e(i)^2 );           % this and next line is for r2 caculating
    St = St + ( (y(i) - ybar)^2 );
end

r2 = (St - Sr) / St;


