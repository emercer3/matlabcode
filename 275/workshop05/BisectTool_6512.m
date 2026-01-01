function [results] = BisectTool_6512(fh, guess, tol)

%===================================================================BEGIN-HEADER=====
% FILE:     BisectTool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:     Feb 6, 2024 
% 
% PURPOSE: To find the x and y values for the root of a random function
% since its to hard to do analytically and when you don't know the
% derivative of the function.
%
%
% INPUTS: fh, guess, tol; fh is a random function that will be given in and
% used, guess is two points that are opposite signs to start the bisection method for the
% iteration, and tol is the tolerance or how close you want to be in error.
% 
% 
% OUTPUT: xr, yr, n; xr is the estimated x value of the root, yr is the y
% value at the x value of the root, and n is how many iterations it took to
% be within the tolerance.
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

%x = 0:.1:10;
%p = fh(x);
%plot(x, p);            % used for debbuging and or seeing if what is right
%hold on
%plot(x, x*0,'k');

n = 1;                  % starts counter for how many times i did the method
if fh(guess(1)) < 0
    neg = guess(1);         % orders my guess so i have positive and negative one 
    pos = guess(2);
else
    pos = guess(1); % truncates the opposite of the if statement
    neg = guess(2);
end

root = (pos + neg)/2 ;   % starts method in order to calculate error for loop
if fh(root) > 0
    old = pos;          % gets rid of the odd guess out
    pos = root;
else
    old = neg;          % truncates the opposite of the if statement
    neg = root;
end
Ea = error(root, old);  %starts error caculation
    
while Ea > tol       % loops through method until in error tol range
    if n > 100
        break;
    end
    results(n,:) = [n, root, fh(root), Ea];
    root = (pos + neg)/2;            % does method
    if fh(root) > 0                  % gets rid of the correct guess for next iteration
        old = pos;
        pos = root;
    else
        old = neg; %truncates the opposite of the if statement
        neg = root;
    end
    Ea = error(root, old);
    n = n+1;
end

results(n,:) = [n, root, fh(root), Ea];
%disp(array2table(results,'VariableNames', {'Iteration', 'Est.Root','F(root','Rel.Change(%)'}));  % builds table of values
end

function [e] = error(new, old)      % function to caculate error
   e = abs(((new-old)/new)*100);
end