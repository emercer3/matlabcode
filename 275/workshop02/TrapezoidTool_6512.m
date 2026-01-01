function [Integral] = TrapezoidTool_6512(x, y)

%===================================================================BEGIN-HEADER=====
% FILE:     TrapezoidTool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:     11/01/2024
% 
% PURPOSE: To caculate the sum of the area under the curve using the
% trapezoidal method with the given data
%
%
% INPUTS: x, y: sets of data that can be evenly or unevenly spaced.
% 
% 
% OUTPUT: Integeral: the sum of the aproximated area under the set of data
% from the trapezoidal method.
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

Integral = 0;   % initalizes the sum of the area under the data

for i = 1:(length(x)-1) % calculates the area
    Integral = Integral + (base_calc(x(i), x(i+1)) * height_calc(y(i), y(i+1)));
end
end

function B = base_calc(b1,b2) % function to find the base of the trapezoid
    B = b2-b1;
end

function H = height_calc(h1, h2) % function to find the height of the trapeziod
    H = (h1 + h2)/2;
end
