function [A,B,x, Ap,Bp,xp,Cnp, RelError, LHS, RHS ] = TheConditionNumberator(N, Cn, error )

%===================================================================BEGIN-HEADER=====
% FILE:  TheConditionNumberator.m !!!!
% AUTHOR: D.Cook  
% DATE:   11/23/2020  
% 
% PURPOSE: Creates an NxN system of equations Ax=B with a specified Condition
% Number, solves the original system, creates a new system Ap*xp = Bp where
% Ap and Bp are versions of A and B, but with random error. Computes the
% PercError between x and xp as well as the LHS and RHS of Eqn. 10.26b from
% the textbook.
%
%
% INPUTS:   N - the size of the linear system
%           error - the amount of error (%) to introduce
%           Cn - the condition number of the system
% 
% OUTPUT:   A - a random A matrix with the specified Condition Number
%           B - a random B vector
%           x - the solution of Ax=B
%   
%           Ap,Bp,xp - the matrix,vector, and solution, but modified by random error
%           Cnp - the condition number of the modified system
%
%           PercError - a vector of random errors of the solution: (xp - x)./x
%           LHS & RHS - the left and right hand sides of Eqn 10.26b
%
% NOTES: 
%
%
% VERSION HISTORY
% V1 - 
% V2 - 
% 
%===================================================================END-HEADER======



% FORM INITIAL RANDOM A AND B ARRAYS
A = unifrnd(-10,10,N,N);                    % Create an initial random matrix (condition number not yet applied)
B = unifrnd(-10,10,N,1);                    % Create a random B vector

% APPLY CONDITION NUMBER AND SCALING
[U,S,V]=svd(A);                             % perform SVD decomposition of A 
S(S~=0)=linspace(Cn,1,N);                   % Set the diagonal terms to match the condition number of this matrix
A = U*S*V';                                 % form A for this iteration
Scaling = max(abs(A(:)));                   % maximum value of A
A = A/Scaling;                              % normalize A 


% SOLVE THE ORIGINAL Ax = B SYSTEM
x = A\B;                                    % the reference solution is this A divided by the reference b vector

% INTRODUCE RANDOM ERROR INTO A and B
Ap = A.*normrnd(1,2*error/100,size(A));     % the actual pertubation occurs across the entire A
Bp = B.*normrnd(1,2*error/100,size(B));     % the perturbed b vector
xp = Ap\Bp;                                 % the perturbed solution
Cnp = cond(Ap);

% CALCULATE RESULTS
RelError = (xp-x)./x*100;                   % the % difference values between reference and perturbed solutions
LHS = norm(xp-x)/norm(x)*100;               % the RHS from Eqn. 10.26b: ||deltaX||/||xref||
RHS = Cn*norm(A-Ap)/norm(A)*100;            % the LHS - theoretical maximum - norm basis

% % PLOTTING
% clf                     % clear previous figure
% bar(RelError)          % Bar plot of Percent Error values
% hold on     
% yline(LHS,'k')          % Add a black line for the LHS
% yline(-1*LHS,'k')
% yline(RHS,'r')          % Add a red line for the RHS
% yline(-1*RHS,'r')
% ylabel('Percent Error')
% xlabel('Vector Solution Index')
% legend({'Individual Errors','LHS  -  ||Delta X||/||X||', ' ', 'RHS  -  Cn ||DeltaA||/||A||', ' '})