function [results] = NewtonTool_6512(fh, guess, tol)

%===================================================================BEGIN-HEADER=====
% FILE:     NewtonTool_6512(fh, guess, tol).m
% AUTHOR:   Ethan Mercer
% DATE:   Feb 5, 2024
% 
% PURPOSE: To find the x and y values for the root of a random function
% since its to hard to do analytically.
%
%
% INPUTS: fh, guess, tol; fh is a random function that will be given in and
% used, guess is a number that starts the newton's method for the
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

%hold off
%x = 0:.1:10;
%p = fh(x);            % used for debbuging and or seeing if what is right
%plot(x, p);
%hold on
%plot(x, x*0,'k');


n = 1;                             % initalzes my iteration counter
[y, yp] = fh(guess, guess);        % gives me starting derivatives
old = guess;

root = old - (y/yp);                %starts method inorder to do error
Ea = error(old, root);

while Ea > tol       %loops through method until in tol error
    if n > 100
        break;
    end
    [y, yp] = fh(root, root);  % gets new values
    old = root;             %updates root
    root = old - (y/yp);        % gets new function values with new root
    results(n,:) = [n, root, fh(root), Ea];
    n = n + 1;                      % adds up how many times i did the method
    Ea = error(old, root);
end
results(n,:) = [n, root, fh(root), Ea];
%disp(array2table(results,'VariableNames', {'Iteration', 'Est.Root','F(root','Rel.Change(%)'}));  % builds table of values
end

function [e] = error(old, new)      % function to calculate error
   e = ((new-old)/new)*100;
end
