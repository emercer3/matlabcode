function [y] = ASinOmegaPhi_6512(A, omega, phi, x)

%===================================================================BEGIN-HEADER=====
% FILE:     AsinOmegaPhi_6512.m
% AUTHOR:   Ethan Mercer
% DATE:   01/08/2024
% 
% PURPOSE: to calculate the valus of a sine funciton with frequency and
% phase shifts
%
%
% INPUTS: A, omega, phi, x; 
% 
% 
% OUTPUT: value of the sine functions with phase shift and frequency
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

y = A*sin(omega*x - phi); % function