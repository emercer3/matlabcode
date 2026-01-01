function [xr, yr, n] = SpeedySolver2_6512(fh, tol)

%===================================================================BEGIN-HEADER=====
% FILE:     SpeedySolver2_6512.m
% AUTHOR:   Ethan Mercr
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

guess = fh(5:10);
stop = 0;
lower = 5;
upper = 10;

while stop < 2
    x = lower:((upper-lower)/5):upper;
    for i = 1:5
        if guess(i) < 0
            neg = x(i);
            if guess(i+1) > 0
                pos = x(i+1);
                break;
            end
        elseif guess(i) > 0
            pos = x(i);
            if guess(i+1) < 0
                neg = x(i+1);
                break;
            end
        end
        i = i+1;
    end
    
    root = (pos+neg)/2;
    
    if fh(root) > 0
        lower = neg;
        upper = root;
        old = pos;
        pos = root;
        guess = fh(neg:(root-neg)/5:root);
    else
        upper = pos;
        lower = root;
        old = neg;
        neg = root;
        guess = fh(root:(pos-root)/5:pos);
    end
    stop = stop +1;
end
n = 3;
Ea = error(old, root);

while Ea > (tol/1)
    if n > 30
        break;
    end
    [y, yp] = fh(root, root);
    last = root;
    root = last - (y/yp);
    n = n + 1;
    Ea = error(last, root);
    n = n + 1;
end

xr = root;
nohelp = 0;
yr = fh(xr);

if RacingFunction2024b(xr+tol) < 0 && RacingFunction2024b(xr-tol) > 0 && abs(yr) < tol && xr < 10 && xr > 5
     nohelp = 1;
elseif RacingFunction2024b(xr-tol) < 0 && RacingFunction2024b(xr+tol) > 0 && abs(yr) < tol && xr < 10 && xr > 5
     nohelp = 1;
% else
%     problem = 1;
%     hold off
%     x = 5:.1:10;
%     y = RacingFunction2024b(x);
%     plot(x, y);
%     hold on
%     plot(x, x*0,'k');
end



while nohelp == 0

    %root = root - fh(pos)*((pos-neg)/(fh(pos)-fh(neg)));
    root = (pos + neg)/2;
    if fh(root) > 0
        pos = root;
    else
        neg = root;
    end
    n = n + 1;
    xr = root;
    yr = fh(xr);

    if RacingFunction2024b(xr+tol) < 0 && RacingFunction2024b(xr-tol) > 0 && abs(yr) < tol && xr < 10 && xr > 5
         nohelp = 1;
    elseif RacingFunction2024b(xr-tol) < 0 && RacingFunction2024b(xr+tol) > 0 && abs(yr) < tol && xr < 10 && xr > 5
         nohelp = 1;
    end

end
end



function [e] = error(old, new)      % function to calculate error
   e = abs(((new-old)/new)*100);         % returns a percent
end
