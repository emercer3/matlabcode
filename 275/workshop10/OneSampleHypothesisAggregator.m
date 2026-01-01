function [PercTrueNull, PercTypeOneErr, PercTrueAlt, PercTypeTwoErr] = OneSampleHypothesisAggregator(mu0, muA, sigma, alpha, SampleSize, NumberSamples)

PercTypeOneErr = 0;
PercTypeTwoErr = 0;
PercTrueAlt = 0;
PercTrueNull = 0;
n = NumberSamples;
while NumberSamples ~= 0

[x, TrueMean] = OneSampleDataGenerator(mu0, muA, sigma, SampleSize);            % gets data
%[Reject, xbar, lowerCI, upperCI] = OneSampleTest(x, TrueMean, (1-alpha));           % one sample test the data

if OneSampleTest(x, mu0, (1-alpha) )                 % reject null hypothesis
    if TrueMean == muA
        PercTrueAlt = PercTrueAlt + 1;
    else
        PercTypeOneErr = PercTypeOneErr + 1;
    end
else                                                % don't reject null hypothesis
    if TrueMean == mu0
        PercTrueNull = PercTrueNull + 1;
    else
        PercTypeTwoErr = PercTypeTwoErr + 1;
    end
end

NumberSamples = NumberSamples - 1;
end

PercTypeOneErr = (PercTypeOneErr/n)*100;
PercTypeTwoErr = (PercTypeTwoErr/n)*100;
PercTrueAlt = (PercTrueAlt/n)*100;
PercTrueNull = (PercTrueNull/n)*100;




% 
% if Reject == 1                                          % did reject
%     if (truelower < xbar || xbar < trueupper)                       % reject but not supposed to
%         PercTypeOneErr = PercTypeOneErr + 1;
%     else
%         PercTrueAlt = PercTrueAlt + 1;
%     end
% 
% elseif Reject == 0                                      % did not reject
%     if (xbar < truelower || xbar > trueupper)                       % noreject but supposed to
%         PercTypeTwoErr = PercTypeTwoErr + 1;
%     else
%         PercTrueNull = PercTrueNull + 1;
%     end

