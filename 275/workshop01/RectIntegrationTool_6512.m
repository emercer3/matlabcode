function [I] = RectIntegrationTool_6512(x, y)

%===================================================================BEGIN-HEADER=====
% FILE:     RectIntegrationTool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:   01/09/2024
% 
% PURPOSE: To find the area under the vector using the rectangular method
%
%
% INPUTS: x, y: vectors of the same size
% 
% 
% OUTPUT: I, sum of the area under the curve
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

sum = 0;                % counter variables for loop
excess = 0;
deltax = x(2) - x(1);

for i = 1:length(x)
    if (i == 1 || i == length(x))           % adds up excess on ends of summation to subtract from sum
        excess = excess + (deltax/2) * y(i);
    end
    sum = sum + (deltax * y(i));            % adds up the sum of the rectangles
end

I = sum - excess;       % gets the correct sum under the line

