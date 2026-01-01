
N = 5;
error = 2;
sumoferror = [];
median_of_error = 0;

for p = 1:1000
    
    for i = 1:5
        [A,B,x, Ap,Bp,xp,Cnp, RelError, LHS, RHS ] = TheConditionNumberator(N, p, error );
        sumoferror = [sumoferror,RelError];
    end

    median_of_error = [ median_of_error nanmedian(abs( sumoferror(:) ) ];

end
length(median_of_error)
length([1:1000])
plot([1:1000], median_of_error);