fh = @(x) 6*x.^4 + 3*x.^3 - 8*x.^2 + x + 3;
x = 1:10;
y = fh(x);
n = 4;
w = 2;
plot(x, y)
% [b, r2, e] = Regression1Tool_6512(x,y);
% b
% r2
% e

% [b, r2, e] = RegressionNTool_6512(x,y,n);
% b
% r2
% e

[ys, e] = SmootherTool_6512(x,y,n,w);
ys
e