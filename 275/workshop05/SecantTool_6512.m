function [results] = SecantTool_6512(fh, guess, tol)

%===================================================================BEGIN-HEADER=====
% FILE:     SecantTool_6512(fh, guess, tol).m
% AUTHOR:   Ethan Mercer
% DATE:     Feb 5, 2024
% 
% PURPOSE: To find the x and y values for the root of a random function
% since its to hard to do analytically and when you don't know the
% derivative of the function
%
%
% INPUTS: fh, guess, tol; fh is a random function that will be given in and
% used, guess is two points that starts the seecant method for the
% iteration, and tol is the tolerance or how close you want to be in error.
% 
% 
% OUTPUT: xr, yr, n; xr is the estimated x value of the root, yr is the y
% value at the x value of the root, and n is how many iterations it took to
% be within the tolerance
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
%plot(x, p);        % used for debuging and to see if what i got is right
%hold on
%plot(x, x*0,'k');

if guess(2) < guess(1)      %orders my guess so that i always get rid of the correct one
    x2 = guess(2);
    root = guess(1);
else
    x2 = guess(1);      %truncates opposite of the if statement
    root = guess(2);
end

n = 1;              % starts my counter for number of iterations
tmp = root;         
root = x2 - fh(x2)*((x2-root)/(fh(x2)-fh(root)));     %does first iteration of method for the error to be caculated in the while loop
x2 = tmp;
Ea = error(root, x2);       % startes error estamites for loop and out puts


while Ea > tol             % loops over method until im in tol for error
    if n > 100
        break;
    end
    results(n,:) = [n, root, fh(root), Ea];     % stores values 
    tmp = root;
    root = x2 - fh(x2)*((x2-root)/(fh(x2)-fh(root)));       % finds new roots
    Ea = error(root, x2);
    x2 = tmp;
    n = 1+n;            % adds up how many times I did the method
end

results(n,:) = [n, root, fh(root), Ea];
%disp(array2table(results,'VariableNames', {'Iteration', 'Est.Root','F(root','Rel.Change(%)'}));  % builds table of values
end

function [e] = error(new, old)          % function to caculate the error
   e = abs(((new-old)/new)*100);
end

