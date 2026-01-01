%===================================================================BEGIN-HEADER=====
% FILE:    ODE_plotter_Script.m
% AUTHOR:  D.Cook  
% 
% PURPOSE: To plot the vector field of slopes of an ODE as well as a numeric solution
%
%
% VARIABLES: 
%       fh - a function handle
%       IC - the initial condition
%       Xrange, Yrange - vectors specifying the beginning and ending of the
%                        range for x and y directions: [beginning, end]
%       Nsamples - a vector containing the number of samples in:
%                  [xdirection, ydirection, ODE solution]
%       pausemode - a scalar that indicates 0 - no pausing, 1 - pause
%       between plot points, 2 - pause at each solution point
%       
% 
% OUTPUT: plots of the ODE field and two particular solution
%
%
% NOTES: 
%
%
% VERSION HISTORY
% V1 - DC: 10/23/20 - Script version converted from function
%
%
% EXAMPLE:
%     fh = @(x,y) (x-1.53).*(x+1.73).*(x+0.13);        % Define the ODE
%     Nsamples = [40 40, 20];
%     Xrange = [-1, 4];
%     Yrange = [-1, 4];
%     IC = 0;    
%     fh = @(x,y) x.^2 - y.^2;                          % Define the ODE
%     ODE_plotter_V2(fh, IC, Xrange, Yrange, Nsamples, pausemode)
%==========================================================================



%========== ODE THAT IS VERY SENSITIVE TO INITIAL CONDITIONS ==============
% NOTE: change the initial condition just a tiny bit and watch the solution
% change drastically!
% clear
% fh_ODE = @(x,y) x + y;                                      % REQUIRED: y' = fh_ODE(x,y)
% IC = 3.01;                                                     % REQUIRED: y(x0) = IC
% Xrange = [-4 4];                                            % REQUIRED: Xrange for plotting [xmin, xmax]
% Yrange = [-5 5];                                            % REQUIRED: Yrange for plotting [ymin, ymax]
% NsamplesXY = [20 20];                                       % REQUIRED: Number of sample points to use in the x and y directions
% NsamplesSOL = 40;                                           % REQUIRED: the number of sample points to use in the solution (need not be the same as the number of slope points
% StepPlotting = 1;                                           % REQUIRED: Set to 1 for animated plotting (useful for debugging), 0 for direct plotting 
% SlopeBar = 0.3;                                            % REQUIRED: Adjust this to change the length of slope bars
%==========================================================================



% %========== ODE FROM EXAMPLE 25.1 in the TEXTBOOK =========================
clear
fh_ODE = @(x,y) -2*x.^3 + 12*x.^2 -20*x+8.5;                % REQUIRED: y' = fh_ODE(x,y)
fh_ASOL = @(x) -0.5*x.^4 + 4*x.^3 -10*x.^2 + 8.5*x + 1;     % OPTIONAL ANALYTIC SOLUTION: y = fh_ASOL(x) - COMMENT OUT THIS LINE TO PREVENT ANALYTIC SOLUTION PLOT
IC = 1;                                                     % REQUIRED: y(x0) = IC
Xrange = [0 4];                                             % REQUIRED: Xrange for plotting [xmin, xmax]
Yrange = [0 6];                                             % REQUIRED: Yrange for plotting [ymin, ymax]
NsamplesXY = [20 20];                                       % REQUIRED: Number of sample points to use in the x and y directions
NsamplesSOL = 40;                                           % REQUIRED: the number of sample points to use in the solution (need not be the same as the number of slope points
StepPlotting = 1;                                           % REQUIRED: Set to 1 for animated plotting (useful for debugging), 0 for direct plotting 
SlopeBar = 0.25;                                            % REQUIRED: Adjust this to change the length of slope bars
% %==========================================================================
% 


%========== PART 1: CREATE THE ARROW PLOT =================================
Xpts = linspace(Xrange(1), Xrange(2), NsamplesXY(1));       % X points for mesh generation
Ypts = linspace(Yrange(1), Yrange(2), NsamplesXY(2));       % Y points for mesh generation

[X,Y] = meshgrid(Xpts,Ypts);                                % Create an X/Y mesh
U = fh_ODE(X,Y).*cos(atan2(fh_ODE(X,Y),1));                 % obtain unscaled x-components
V = fh_ODE(X,Y).*sin(atan2(fh_ODE(X,Y),1));                 % unscaled y-components

scale = sqrt(U.^2 + V.^2);                                  % scale factor for normalization
U = U./scale;                                               % normalization
V = V./scale;                                               % ditto
blue = [    0    0.4470    0.7410];                         % blue color
red = [ 0.8500    0.3250    0.0980];                        % red color
orange = [ 0.9290    0.6940    0.1250];                     % orange color
quiver(X,Y,U,V,SlopeBar,'color', blue,'ShowArrowHead','off')     % quiver plot
hold on                                                     % allow additional plotting
yline(0), xline(0)                                          % plot x and y axes
%==========================================================================


%==== PART 2: PLOT ANALYTIC SOLUTION (ONLY IF fh_ASOL is defined above)====
if exist('fh_ASOL')                                     % check if fh_ASOL exists as a MATLAB variable
   x = linspace(Xrange(1), Xrange(2), NsamplesSOL);     % if so, create x sample points
   plot(x, fh_ASOL(x),'k','LineWidth',3)                % plot the solution in black
end
%==========================================================================    


%==== PART 3: SOLVE NUMERICALLY AND PLOT THE SOLUTION IN BLUE ============= 
% NOTE: You will need to provide the solver function!
 
[x, y]   = RK4Tool_6512(fh_ODE, Xrange, IC, NsamplesSOL);     % Numerical ODE Solver

if StepPlotting == 1                                        % if StepPlotting is set to 1, then:
   for i = 1:length(x)                                      % loop through all values of x
       plot(x(1:i),y(1:i),'-or','LineWidth', 2)             % plot the cumulative solution 
       pause(0.1)                                           % remove the parentheses for interactive stepping
   end
else                                                        % otherwise,
    plot(x,y,'-or','LineWidth', 2)                          % just plot it all at once
end
%==========================================================================

  




