function [Integral] = Simpson38Tool_6512(x, y)

%===================================================================BEGIN-HEADER=====
% FILE:     Simpson38Tool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:   11/01/2024
% 
% PURPOSE: To calculate the area under the curve with the data given using Simpson's 3/8s rule.
%
%
% INPUTS: x, y: data values to be used in finding the area under that can
% be even or unevenly spaced.
% 
% 
% OUTPUT: Integral: a summation of the input data given after using Simpson's 3/8s rule.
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
if mod((length(x)-1), 3) ~= 0 || mod((length(y)-1), 3) ~= 0 % checks if we have the right number of data entries
    error("incorrect number of values")
end

Integral = 0;           % initalizes summation counter

for i = 1:3:length(x)-3                     % loops through in incriments for 1/3 and sums it
    Integral = Integral + ((x(i+3) - x(i)) * ((y(i) + (3*y(i+1)) + (3*y(i+2)) + y(i+3))/8));
end


