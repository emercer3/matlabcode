function [I] = FlexibleIntegrationTool_6512(x, y)

%===================================================================BEGIN-HEADER=====
% FILE:     FlexibleIntegrationTool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:1    1/01/2024
% 
% PURPOSE: To calculate the area under the curve using the most efective method between trapezoidal, simpson;s 1/3, and simpson's 3/8 rule.
%
%
% INPUTS: x, y: data values to be used in finding the area under which can
% be even or unevenly space as well as any size length.
% 
% 
% OUTPUT: I: a summation of the input data given after using
% multiple methods to find the most accurate sum.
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

I = 0;                  % initializes the sum

if length(x) == 2       % if only two data points, use trap method, most accurate
    I = trapezodial_calc(x, y);

elseif mod((length(x)-1), 3) == 0 || mod((length(y)-1), 3) == 0 % if data works perfect for 3/8 uses 3/8s method
     I = Simpson38calc(x, y);

else                            % otherwise use both 1/3 and 3/8
    n = length(x);              % keep track of how many data is left over so when its not compatable with the 1/3 we do 3/8
    for i = 1:2:length(x)-2     % loops through data by increments compatable with 1/3
        if n == 4               % checks to see if we need 3/8 rule
            I = I + Simpson38calc(x(i:i+3), y(i:i+3));
            n = n-3;
        else
            I = I + Simpson13calc(x(i:i+2), y(i:i+2));
            n = n-2;
        end
    end
end


function [T] = trapezodial_calc(x, y)

T = 0;   % initalizes the sum of the area under the data

for m = 1:(length(x)-1) % calculates the area
    T = T + (basecalc(x(m), x(m+1)) * heightcalc(y(m), y(m+1)));
end

function B = basecalc(b1,b2) % function to find the base of the trapezoid
    B = b2-b1;
end

function H = heightcalc(h1, h2) % function to find the height of the trapeziod
    H = (h1 + h2)/2;
end

end


function [S] = Simpson13calc(x, y)  % Function to find the accurate area under the curve using the 1/3 method

if mod(length(x), 2) == 0 || mod(length(y), 2) == 0 % checks if we have the right number of data entries
    error("incorrect number of values")
end

S = 0;   % initalizes summation counter

for k = 1:2:length(x)-2 % loops through data and sums area using 1/3 rule
    S = S + ((x(k+2) - x(k)) * ((y(k) + (4*y(k+1)) + y(k+2))/6));
end
end


function [C] = Simpson38calc(x, y)  % Function to find the accurate area under the curse using the 3/8s method

if mod((length(x)-1), 3) ~= 0 || mod((length(y)-1), 3) ~= 0 % checks if we have the right number of data entries
    error("incorrect number of values")
end

C = 0;           % initalizes summation counter

for q = 1:3:length(x)-3                     % loops through in incriments for 1/3 and sums it
    C = C+ ((x(q+3) - x(q)) * ((y(q) + (3*y(q+1)) + (3*y(q+2)) + y(q+3))/8));
end
end

end