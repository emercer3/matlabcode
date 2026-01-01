function [] = NormalDistSampler(mu,sigma,sampleSizes,nTimes)

    while nTimes > 0
        for i = 1:6
            subplot(2,3, i)
            x = normrnd(mu, sigma, 1, sampleSizes(i));
            avg = sum(x)/sampleSizes(i);
            hist(x);
            title( append( 'Sample Size: ', num2str(sampleSizes(i)) ) );
            hold on
            plot( normpdf(0:100, mu, sigma ).*max(x));
            xline(avg, 'r')
            hold off
        end
        waitforbuttonpress
        nTimes = nTimes-1;
    end
end