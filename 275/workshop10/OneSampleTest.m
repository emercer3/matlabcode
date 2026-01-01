function [Reject, xbar, lowerCI, upperCI] = OneSampleTest(x,mu0,confidence)

xbar = sum(x)/length(x);
sumed = 0;
for i = 1:length(x)
    sumed = sumed + ( (x(i) - xbar).^2 );
end

sigma = sqrt( sumed/ (length(x)-1) );
t = (xbar - mu0) / ( sigma / sqrt(length(x)) );
SE = sigma/( sqrt(length(x)) );


high = 1 - (1 - confidence)/2;
CI = tinv(high, length(x)-1);

lowerCI = ( xbar - (SE * CI) );
upperCI = ( (SE * CI) + xbar );

if  CI > abs(t)
    Reject = 0; % fail to reject the nul hyp
else
    Reject = 1; % reject the null hyp
end

