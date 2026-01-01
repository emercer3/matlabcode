% Load GPS data from Austin Martin DB9 coasting freely
%
% M.S. Allen, ME EN335
clear all; close all

load AustinMartinData.mat 
% Contains: t1 v1 dR1 elev1 p1 theta_deg1 t2 v2 dR2 elev2 p2 theta_deg2 note units_note
units_note

figure(1); % Plot speed versus time
plot(t1,v1,t2,v2); grid on;
legend('South','North')
ylabel('Speed (m/s)');
xlabel('Time (s)');

figure(2); % Plot position vs. elevation to see road profile.
plot(dR1,elev1, dR2,elev2); grid on;
ylabel('Elevation (m)'); legend('South','North')
xlabel('Distance (m)');
% Add line showing slope of each
line(dR1,min(elev1)+(dR1-min(dR1))*tan(theta_deg1*pi/180),'LineStyle','--');
line(dR2,min(elev2)+(dR2-min(dR2))*tan(theta_deg2*pi/180),'LineStyle','--');
legend('South','North',['Slope ',num2str(theta_deg1),' deg'],['Slope ',num2str(theta_deg2),' deg'])
