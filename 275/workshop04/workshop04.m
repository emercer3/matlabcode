function [T] = workshop04(n)
T = 1:length(n);
for h = 1:length(n)
    T(h) = workshop(n(h));
end
plot(n,T)
xlabel('number of points in range');
ylabel("percent error")
end

function [percenterror] = workshop(n)

x = 0:(2/n):2;
y = 1:length(x);
for w = 1:length(x)
    y(w) = x(w).^7 + 4*x(w).^4 + .5*x(w)^2 + x(w);
end



I = 0;                  % initializes the sum

if length(x) == 2       % if only two data points, use trap method, most accurate
    I = trapezodial_calc(x, y);

elseif mod((length(x)-1), 3) == 0 || mod((length(y)-1), 3) == 0 % if data works perfect for 3/8 uses 3/8s method
     I = Simpson38calc(x, y);

else                            % otherwise use both 1/3 and 3/8
    n = length(x);              % keep track of how many data is left over so when its not compatable with the 1/3 we do 3/8
    for i = 1:2:length(x)-2     % loops through data by increments compatable with 1/3
        if n == 4               % checks to see if we need 3/8 rule
            I = I + Simpson38calc(x(i:i+3), y(i:i+3));
            n = n-3;
        else
            I = I + Simpson13calc(x(i:i+2), y(i:i+2));
            n = n-2;
        end
    end
end
real = (1/8)*2.^8 + (4/5)*2.^5 + (1/6)*2.^3 + (1/2)*2.^2;
percenterror = ((I-real)/real)*100;
end

function [T] = trapezodial_calc(x, y)

T = 0;   % initalizes the sum of the area under the data

for m = 1:(length(x)-1) % calculates the area
    T = T + (basecalc(x(m), x(m+1)) * heightcalc(y(m), y(m+1)));
end

function B = basecalc(b1,b2) % function to find the base of the trapezoid
    B = b2-b1;
end

function H = heightcalc(h1, h2) % function to find the height of the trapeziod
    H = (h1 + h2)/2;
end

end


function [S] = Simpson13calc(x, y)  % Function to find the accurate area under the curve using the 1/3 method

if mod(length(x), 2) == 0 || mod(length(y), 2) == 0 % checks if we have the right number of data entries
    error("incorrect number of values")
end

S = 0;   % initalizes summation counter

for k = 1:2:length(x)-2 % loops through data and sums area using 1/3 rule
    S = S + ((x(k+2) - x(k)) * ((y(k) + (4*y(k+1)) + y(k+2))/6));
end
end


function [C] = Simpson38calc(x, y)  % Function to find the accurate area under the curse using the 3/8s method

if mod((length(x)-1), 3) ~= 0 || mod((length(y)-1), 3) ~= 0 % checks if we have the right number of data entries
    error("incorrect number of values")
end

C = 0;           % initalizes summation counter

for q = 1:3:length(x)-3                     % loops through in incriments for 1/3 and sums it
    C = C+ ((x(q+3) - x(q)) * ((y(q) + (3*y(q+1)) + (3*y(q+2)) + y(q+3))/8));
end
end

