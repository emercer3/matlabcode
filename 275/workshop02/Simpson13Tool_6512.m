function [Integral] = Simpson13Tool_6512(x, y)

%===================================================================BEGIN-HEADER=====
% FILE:     Simpson13Tool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:   11/01/2024
% 
% PURPOSE: To calculate the area under the curve with the data provided using simpson's 1/3 rule.
%
%
% INPUTS: x, y: data values to be used in finding the area under. Cannot be
% an even number of items in arrays.
% 
% 
% OUTPUT: Integral: a summation of the input data given after using
% Simpson's 1/3 rule.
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
if mod(length(x), 2) == 0 || mod(length(y), 2) == 0 % checks if we have the right number of data entries
    error("incorrect number of values")
end
instances = 0;
Integral = 0;   % initalizes summation counter

for i = 1:2:length(x)-2 % loops through data and sums area using 1/3 rule
    Integral = Integral + ((x(i+2) - x(i)) * ((y(i) + (4*y(i+1)) + y(i+2))/6));
    instances = instances + 1;
end

