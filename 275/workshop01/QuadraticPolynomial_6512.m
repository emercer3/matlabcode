function [y] = QuadraticPolynomial_6512(a, b, c, x)

%===================================================================BEGIN-HEADER=====
% FILE:     QuadraticPolynomial_6512.m
% AUTHOR:   Ethan Mercer
% DATE:     01/08/2024
% 
% PURPOSE: To complete the value of a quadratic polynomial y = f[a, b, c, x] = a + bx + cx2
% 
%
% INPUTS: scalar constants: a, b, c, and x
% 
% 
% OUTPUT: y, the calue of the quadratic function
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


y = a + b*x + c*x^2;
