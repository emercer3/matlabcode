% Changing varilbles

fh = @(x) x.^2 - 2.*x + 6;  % function to test
fhp = @(x) 2.*x - 2;        % derivative of function
numberofiterations = 5;     % how many times to perform method  
methodtouse = 5;            % see comments on line 10-16 for methods
start1 = 1.7;
start2 = 1;                 % starting points

% will simulate pressing button but for 
% 1 = newtons
% 2 = secant
% 3 = false postion
% 4 = bisecton
% 5 = steffensen
% 6 = another method not yet figured out



bad = true;
i = -10:.2:10;
y = fh(i);
for p = 1:length(i)
    if y(i) > 0
        if y(i+1) < 0
            bad = false;
            break;
        end
    else y(i) < 0
        if y(i+1) > 0
            bad = false;
            break;
        end
    end
end

% syms x
% f = x.^2 + 4.*x -10;
% n = polynomialDegree(f);
x = 0:.1:5;
y = fh(x);
yzero = x.*0;
d = 1;          % for timer
plot(x, y, 'k');            % plots function
hold on
plot(x, yzero, 'k');             % plots x-axis



% for false postion and bisection methods
if fh(start1) < 0
    neg = start1;         % orders my guess so i have positive and negative one 
    pos = start2;
else
    pos = start1;         % does the opposite of the if statement
    neg = start2;
end

% for secant method
if start2 < start1      % orders my guess so that i always get rid of the correct one
    x2 = start2;
    root = start1;
else
    x2 = start1;      %truncates opposite of the if statement
    root = start2;
end


while numberofiterations ~= 0           % loop that performs methods the number of itterations choosen
        
    if methodtouse == 1
        tic;
        root = Newtons(fh, fhp, start1);
        t(d) = toc;
        grapher(start1, root, fh(start1), fh(root));
        start1 = root;
    elseif methodtouse == 2
        tic;
        [new, x3] = secant(fh, root, x2);
        t(d) = toc;
        grapher(x2, root, fh(x2), fh(root));
        root = new;
        x2 = x3;
    elseif methodtouse == 3
        tic;
        [root, old, pos1, neg1] = falsepostion(fh, pos, neg);
        t(d) = toc;
        grapher(pos, neg, fh(pos), fh(neg));
        pos = pos1;
        neg = neg1;
    elseif methodtouse == 4
        tic;
        [root, old, pos1, neg1] = bisection(fh, pos, neg);
        t(d) = toc;
        grapher(pos, neg, fh(pos), fh(neg));
        pos = pos1;
        neg = neg1;
    elseif methodtouse == 5
        tic;
        root = steffensen(fh, start1);
        t(d) = toc;
        grapher(root, start1, fh(root), fh(start1));
        start1 = root;
    else
        tic;
         %= dekker()
        t(d) = toc;
        %grapher(fh, );
    end
 
    d = d+1;
    numberofiterations = numberofiterations - 1;
end


time = sum(t)       % time and root outputs
root


function grapher(x0, x1, y0, y1)            % graphs what method is doing
    hold on
    waitforbuttonpress
    plot([x0 x1], [y0 y1], 'r-');
end

function [root] = Newtons(fh, fhp, start1)
    y = fh(start1);                     % gives me starting derivatives
    if 
    yp = fhp(start1);

    root = start1 - (y/yp);              % performs newton's method
end

function [root, x2] = secant(fh, root, x2)

    tmp = root;         
    root = x2 - fh(x2)*((x2-root)/(fh(x2)-fh(root)));       % performs secant method
    x2 = tmp;

end

function [root, old, pos, neg] = falsepostion(fh, pos, neg)

    root = pos - fh(pos) * ( (pos-neg)/(fh(pos) - fh(neg)) ) ;      % performs false position method
    if fh(root) > 0
        old = pos;
        pos = root;         % checks to truncate the correct one
    else
        old = neg;
        neg = root;         %truncates opposite of the if statement
    end
end

function [root, old, pos, neg] = bisection(fh, pos, neg)

    root = (pos + neg)/2 ;      % performs bisection method
    if fh(root) > 0
        old = pos;              % gets rid of the odd guess out
        pos = root;
    else
        old = neg;              % truncates the opposite of the if statement
        neg = root;
    end
    
end

function [root] = steffensen(fh, p0)
    p1 = fh(p0);
    p2 = fh(p1);
    root = p0 - ( (p1-p0)^2 )/( p2 - (2*p1) + p0 );
end

function [a, root, c, m, s] = dekker(fh, a, b, c, m, s)
    
end

