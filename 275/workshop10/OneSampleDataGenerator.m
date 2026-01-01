function [x, TrueMean] = OneSampleDataGenerator(mu0,muA,sigma, SampleSize)

%===================================================================BEGIN-HEADER=====
% FILE:     OneSampleDataGenerator.m
% AUTHOR:   Ethan Mercer
% DATE:     March 11, 2024
% 
% PURPOSE: A function that generates releastics one sample data sets.
%
%
% INPUTS: MuO, MuA, Sigma, SampleSize; the reference mean value, the
% alternative mean value, the standard deviation, and the sample size.
% 
% 
% OUTPUT: x, TrueMean; the resulting Nx1 data set and the true mean of the
% data set.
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

rand = randi(2, 1, 1); 
if rand == 1
    TrueMean = mu0;
else
    TrueMean = muA;
end 
x = normrnd(TrueMean , sigma, [1,SampleSize]);


