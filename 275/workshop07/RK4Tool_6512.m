function [x, y] = RK4Tool_6512(fh, Xrange, y0, N)

%===================================================================BEGIN-HEADER=====
% FILE:     RK4Tool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:     Feb 20, 2024
% 
% PURPOSE: To solve ODEs using the the runge kutta's fourth order methos tool. 
%
%
% INPUTS:  fh, Xrange, y0, N; fh is a function handle which consist of the
% function to be evaluated. Xrange is the starting and ending points for
% the method. Y0 is the inital condition/ starting point. and N which is
% the number of points between Xstart and Xend.
% 
% 
% OUTPUT: x, y; are the x plot point and the value y at that points that
% is the answer to the ode. both of which are vectors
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

x = linspace(Xrange(1), Xrange(2), N);  %initates x vector
y = [];                                 % initates y vector
delta = x(2)-x(1);

y(1) = y0;

for i= 1:length(x)-1                                            % loops through doing ralston's tool
    k1 = fh( x(i), y(i) );                                      % k1 values used for k2 which is used for k3 and k4
    k2 = fh( (x(i)+(1/2)*delta), (y(i)+(1/2)*k1*delta) );
    k3 = fh( (x(i)+(1/2)*delta), (y(i)+(1/2)*k2*delta) );
    k4 = fh( (x(i)+ delta), (y(i)+ k3*delta) );
    y(i+1) = y(i) + (1/6)*(k1 + 2*k2 + 2*k3 + k4 )*delta;       % finally uses k1 k2 k3 k4 for y(i+1)
end


