function [x, y] = EulerTool_6512(fh, Xrange, y0, N)

%===================================================================BEGIN-HEADER=====
% FILE:     EulerTool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:     Feb 20, 2024
% 
% PURPOSE: To solve ODEs using the Euler's methos tool. 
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

x = linspace(Xrange(1), Xrange(2), N);
y = [];
delta = x(2)-x(1);

y(1) = y0;

for i = 1:length(x)-1
    y(i+1) = y(i) + fh(x(i), y(i))*delta;
end





