function [S] = Summation_6512(x)

%===================================================================BEGIN-HEADER=====
% FILE:     Sum_6512.m
% AUTHOR:   Ethan Mercer
% DATE:   01/08/2024
% 
% PURPOSE: To sum the numbers of in the given array of x and given a total
% as a return.
%
%
% INPUTS: x; can be array, set of data, or number to be added up and
% summed.
% 
% 
% OUTPUT: S, a summation of the input x when called that is a sum.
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


S = 0; %set start of sum to zero

 
for i = 1:length(x) % loop through length of set
    S = S + x(i);   % add the numbers of the set at the given index
end
