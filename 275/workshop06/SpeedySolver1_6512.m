function [xr, yr, n] = SpeedySolver1_6512(fh, tol)

%===================================================================BEGIN-HEADER=====
% FILE:     SpeedySolver1_6512.m
% AUTHOR:   Ethan Mercer
% DATE:     Feb 12, 2024
% 
% PURPOSE: To find the roots of a function that are found between the
% interavl 5-10 as fast as possible.
%
%
% INPUTS: fh, tol; fh is a function handle that is a bunch of functions
% with roots between 5-10. tol is a tollerance that needs to be met before
% ending.
% 
% 
% OUTPUT: xr, yr, n; xr is the estimated root and yr is the coresponding y
% value at that root. n is how many itterations it took to be within
% tolerance.
%
% t = timeit(f)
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

n = 1;
[old, x, n] = Falsepostion(fh, [5, 10], n);
[root, n] = newton(fh, old, n, tol);
nohelp = 1;
yr = fh(root);

if (fh(root+tol) < 0) && (fh(root-tol) > 0) && (abs(yr) < tol) && (root < 10) && (root > 5)
        nohelp = 0;
elseif (fh(root+tol) > 0) && (fh(root-tol) < 0) && (abs(yr) < tol) && (root < 10) && (root > 5)
        nohelp = 0;
end


while nohelp == 1

    [root, tmp, n] = Falsepostion(fh, [x, old], n);
    yr = fh(root);
    old = root;
    x = tmp;

    if (fh(root+tol) < 0) && (fh(root-tol) > 0) && (abs(yr) < tol) && (root < 10) && (root > 5)
            nohelp = 0;
    elseif (fh(root+tol) > 0) && (fh(root-tol) < 0) && (abs(yr) < tol) && (root < 10) && (root > 5)
            nohelp = 0;
    end
end


xr = root;
yr = fh(xr);
end

function [xr, n] = newton(fh, old, n, tol)

[y, yp] = fh(old, old);         
root = old - (y/yp);                
Ea = error(old, root);
n = n+1;

while Ea > tol
    if n > 30
        break;
    end
    [y, yp] = fh(root, root);
    old = root;
    root = old - (y/yp);
    n = n + 1;
    Ea = error(old, root);
end
xr = root;
end


function [xr, x, n] = Falsepostion(fh, guess, n)

if fh(guess(1)) > 0
    pos = guess(1);
    neg = guess(2);
else
    pos = guess(2);
    neg = guess(1);
end
i = 0;

root = (pos+neg)/2;

if fh(root) > 0
    old = pos;
    pos = root;
else
    old = neg;
    neg = root;
end


while i < 5             % runs 5 loops of Falses position method to be close
    root = (pos+neg)/2;
    if fh(root) > 0
        old = pos;
        pos = root;
        x = neg;
    else
        old = neg;
        neg = root;
        x = pos;
    end

    n = n+1;
    i = i+1;
end
xr = root;
% disp('used');
end


function [e] = error(old, new)      % function to calculate error
   e = ((new-old)/new)*100;         % returns a percent
end

