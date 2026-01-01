function [ys, e] = MovingAverageTool_6512(x,y,w)

%===================================================================BEGIN-HEADER=====
% FILE:     MovingAverageTool_6512(x,y).m
% AUTHOR:   Ethan Mercer
% DATE:     march 18, 2024
% 
% PURPOSE: to produce a moving average smoothing function
%
%
% INPUTS: x, y, w; x and y are noisy input data, and w  is the number of
% data points to include in the average from each side.
% 
% 
% OUTPUT: ys, e; ys is a vector of smoothed data y same size as y with NaN
% values where we couldn't perform smoothing, and e is a vector of errors
% or residuals.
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

for i = 1:length(x)
    if i > 0+w && i <= length(x)-w
        ys(i) = ( sum(y(i-w:i+w)) / (2*w + 1) );
    else
        ys(i) = NaN;
    end
end



for p = 1:length(x)
    if isnan( ys(p) )
        e(p) = NaN;
    else
        e(p) = ( y(p) - ys(p) );
    end
end
