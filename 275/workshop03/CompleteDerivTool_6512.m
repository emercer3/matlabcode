function [yprime] = CompleteDerivTool_6512(x, y)

%===================================================================BEGIN-HEADER=====
% FILE:     CompleteDerivTool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:     16/01/2024
% 
% PURPOSE: To find the Numerical Derivative of a second degree polynomial
% to an exact value while using the Forward, Backward, and Central
% derivation method so there are no NaN values.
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
yprime(1) = Forward(x, y);                      % starts compelete derivative with a forward
yprime(2) = Central(x, y);                      % does a central derivative so that you can switch to a backward derivative
for i = length(x):-1:3
    yprime(i) = Backward(x, y, i);              % loops through doing backward until the end of data
end
end

function [F] = Forward(x, y)                        % local function for one computation for forward derivative
F = (-y(3)+(4*y(2))-(3*y(1)))/(2*(x(2)-x(1)));
end

function [B] = Backward(x, y, n)                        % local function that does one computation for backward derivative
    B = ((3*y(n))-(4*y(n-1))+(y(n-2)))/(2*(x(n)-x(n-1)));
end

function [C] = Central(x, y)                        % local function that does one computation for central derivative
C = (y(3)-y(1))/(x(3)-x(1));
end

