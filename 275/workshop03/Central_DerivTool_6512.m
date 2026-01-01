function [yprime] = Central_DerivTool_6512(x, y)

%===================================================================BEGIN-HEADER=====
% FILE:     Central_DerivTool_6512(x,y).m
% AUTHOR:   Ethan Mercer
% DATE:     16/01/2024
% 
% PURPOSE: To find the Numerical Derivative of a second degree polynomial
% to an exact value while using the Central derivation method.
%
%
% INPUTS: x, y; Evenly space arrays of data that are the same in length.
% 
% 
% OUTPUT: yprime; a same size vector that is the corresponding vales of the
% derivative at that specific point in the data vector.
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
yprime = 1:length(x);

for i = 1:length(x)
    if i == 1 || i == length(x)
        yprime(i) = NaN;
    else
        yprime(i) = (y(i+1)-y(i-1))/(x(i+1)-x(i-1));
    end
end


