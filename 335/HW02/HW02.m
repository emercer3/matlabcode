x = [0:.1:1];

fh = @(x) (-.5*9.81)*x.^2 - (16.49*.866).*x + 3;

y = fh(x);

plot(x,y);
xlabel("time");
ylabel("height from ground");