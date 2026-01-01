function [] = HistogramVisualizer(X, nBins, description)
    for i = 1:length(nBins)
        subplot(2,1, 1);
        hist(X, nBins(i));
        xlabel('Bin Values')
        ylabel(description)
        title( append( 'Number of bins: ', num2str(nBins(i)) ) )

        subplot(2,1,2);
        boxplot(X, 'Orientation', 'horizontal');
        waitforbuttonpress
    end
end