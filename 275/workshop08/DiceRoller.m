function [ ] = DiceRoller(numRolls, nTimes)


while nTimes >= 0 
    for i = 1:6
    x = randsample(6, numRolls(i), true);
    subplot(2,3,i);
    histogram(x, 6);
    xticks(1:6);
    title( append( 'Number of Rolls: ', num2str(numRolls(i)) ) );
    end
    waitforbuttonpress
    nTimes = nTimes-1;
end

end
