function [results] = FPTool_6512(fh, guess, tol)

%===================================================================BEGIN-HEADER=====
% FILE:     FPTool_6512.m
% AUTHOR:   Ethan Mercer
% DATE:     Feb 6, 2024 
% 
% PURPOSE: To find the x and y values for the root of a random function
% since its to hard to do analytically and when you don't know the
% derivative of the function.
%
%
% INPUTS: fh, guess, tol; fh is a random function that will be given in and
% used, guess is two points that are opposite signs to start the false position method for the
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
%p = fh(x);             % used for debbuging and or seeing if what is right
%plot(x, p);
%hold on
%plot(x, x*0,'k');


n = 1;                  % starts counter for my iteratino
if fh(guess(1)) < 0
    neg = guess(1);
    pos = guess(2);         % orders my guesses for which one is negative and positive
else
    pos = guess(1);
    neg = guess(2);
end

root = pos - fh(pos) * ( (pos-neg)/(fh(pos) - fh(neg)) ) ; % starts off frist method in order to caculate error in loop
if fh(root) > 0
    old = pos;
    pos = root;          % checks to truncate the correct one
else
    old = neg;
    neg = root;            %truncates opposite of the if statement
end
Ea = error(root, old);

while Ea > tol                               % loops oer method until in tol for error
    if n > 100
        break;
    end
    results(n,:) = [n, root, fh(root), Ea];
    root = pos - fh(pos) * ((pos-neg)/(fh(pos) - fh(neg)));  % does method
    if fh(root) > 0          % truncates correct one for next iteration
        old = pos;
        pos = root;
    else
        old = neg;          %truncates opposite of the if statement
        neg = root;
    end
    Ea = error(root, old);
    n = n+1;  % adds how many times I did the method
end

results(n,:) = [n, root, fh(root), Ea];
%disp(array2table(results,'VariableNames', {'Iteration', 'Est.Root','F(root','Rel.Change(%)'}));  % builds table of values
end

function [e] = error(new, old)      % caculates the error
   e = abs(((new-old)/new)*100);
end


