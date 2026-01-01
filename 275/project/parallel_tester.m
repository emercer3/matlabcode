n = 5;



while true

  Activate Newtons
  Activate bisection
  
  while(Function_I or Function_II are active)
    if (Function_I or Function_II produce a new best solution)
    kill Function_I and Function_II
    end if
  end while
  end




function [root] = Newtons(fh, fhp, start1, n)
    for i = 1:n
        y = fh(start1);                     % gives me starting derivatives
        yp = fhp(start1);
        start1 = start1 - (y/yp);             % performs newton's method
    end
    root = start1;
end

function [root] = bisection(fh, pos, neg, n)
    
    for i = 1:n
        root = (pos + neg)/2 ;      % performs bisection method
        if fh(root) > 0
            old = pos;              % gets rid of the odd guess out
            pos = root;
        else
            old = neg;              % truncates the opposite of the if statement
            neg = root;
        end
    end
        
end