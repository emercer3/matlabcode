function [ys, e] = SmootherTool_6512(x,y,n,w)

%===================================================================BEGIN-HEADER=====
% FILE:     SmootherTool_6512(x,y).m
% AUTHOR:   Ethan Mercer
% DATE:     march 19, 2024
% 
% PURPOSE: a more advanced tool for smoothing data
%
%
% INPUTS: x, y, n, w; data that can be row or column vectors, n is the degree
% of polynomial to use for fitting, and w is the width of the sample region
% on each side of the sample
% 
% 
% OUTPUT: ys, e; vector containing the smoothed y values, e is a vector of residuals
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

% x = [1:10];
% y = 11:20;
% n = 2;
% w = 2;


p = length(x);


for i = 1:p
    if i > 0+w && i <= length(x)-w
        [y1, es] = RegressionN( x(i-w:i+w), y(i-w:i+w), n, w, i);      % tool for getting smoothed value and residual
        ys(i) = y1;     % adds to final vector
        e(i) = es;      % adds to fincal vector
    else
        ys(i) = NaN;    % puts NaN if with in 0-w range 
        e(i) = NaN;
    end


end
end



function [yc, es] = RegressionN(x, y, n, w, where)

    o = x;

    if iscolumn(x)              % checks to see if data is a row
        for i = 1:n-1
            x = [x (o.^(i+1))]; % gets degree poly made for x matrix
        end
        z = ones(size(x(:, 1)));
        Z = [z x];              % adds column of ones
    else                        % makes column if its a row
        x = transpose(x);
        o = transpose(o);
        for i = 1:n-1
            x = [x (o.^(i+1))]; % same as before
        end
        y = transpose(y);
        z = ones(size(x(:, 1)));
        Z = [z x];          % adds columns of ones
    end
    Zsquare = transpose(Z) * Z;     % this and next line caculate y intersept and slopes.
    b = Zsquare\(transpose(Z)*y)

    eb = y - ( Z * b);      % gets reisdual

    %yb = (Z * b) + eb;      % gets y value
    yc = evalfit( x(where), b )
    es = eb(w+1);       % gets the middle term
    %yc = yb(w+1);

end

function [y] = evalfit(x, b)

% INPUTS: 
% x - x sample point(s)
% b - a vector of polynomial coefficients: [b0, b1, b2, .... bn], where the
% polynomial is y = b0 + b1*x + b2*x^2 + ..... bn*x^n];
% 
% OUTPUT: y data point(s) 

y = zeros(1,length(x));     % initialize y with zeros of the appropriate length

for i = 1:length(b)         % loop through the polynomial
  y  
  y = y + b(i)*x.^(i-1);    % for each coefficient, calculate the vector of values and sum them to the previous y vector
  
end 
end
