function [error] = work04(n)
error = 1:length(n);
for h = 1:length(n)
    error(h) = percentcalc(n(h));
end
plot(n, error)
xlabel('number of points in range');
ylabel("percent error")
end

function [percenterror] = percentcalc(o)
x = 0:(2/o):2;
y = 1:length(x);
for w = 1:length(x)
    y(w) = x(w).^7 + 4*x(w).^4 + .5*x(w).^2 + x(w);
end


yprime = 1:length(x);
yprime(1) = Forward(x, y);                      % starts compelete derivative with a forward
yprime(2) = Central(x, y);                      % does a central derivative so that you can switch to a backward derivative
for i = length(x):-1:3
    yprime(i) = Backward(x, y, i);              % loops through doing backward until the end of data
end


percenterror = 0;
for p = 1:length(x)
    real = 7*x(p).^6 + 16*x(p).^3 + x(p) + 1;
    percenterror = percenterror + ((real-yprime(p))/real)*100;
end
percenterror = percenterror/o;

end


function [F] = Forward(x, y)                        % local function for one computation for forward derivative
F = (-y(3)+(4*y(2))-(3*y(1)))/(2*(x(2)-x(1)));
end

function [B] = Backward(x, y, n)                        % local function that does one computation for backward derivative
    B = ((3*y(n))-(4*y(n-1))+(y(n-2)))/(2*(x(n)-x(n-1)));
end

function [C] = Central(x, y)                        % local function that does one computation for central derivative
C = (y(3)-y(1))/(x(3)-x(1));
end

