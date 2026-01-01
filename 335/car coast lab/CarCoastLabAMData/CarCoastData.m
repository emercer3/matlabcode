% Load GPS data from smartphone and convert to usable format
%
% M.S. Allen, ME EN 335 Lab.
clear all

latlong0=[40.33391726, -112.04007783]; % Zero position (bottom of the road)

%% Import First Set of Data (traveling South)
data=importdata('AustinMartin_South.csv');
latlong1=data.data(:,4:5);
elev1=data.data(:,6);
v1=data.data(:,7); t1=zeros(size(v1));
for k=2:size(data.textdata,1)
   t1(k-1)=str2num(data.textdata{k,1}(end-12:end-11))*60*60+...
       str2num(data.textdata{k,1}(end-9:end-8))*60+...
       str2num(data.textdata{k,1}(end-6:end)); % hours plus minutes plus seconds
end; t1=t1-t1(1);
% Convert lat/long to E-N-Up
    p1=latlong2ENUp(latlong0,latlong1);
    % p1 is the position in E-N-Up coordinates
    dR1=sqrt(p1(:,1).^2+p1(:,2).^2).*sign(p1(:,2));
    
% Import second set of data for North bound
data=importdata('AustinMartin_North.csv');
latlong2=data.data(:,4:5);
elev2=data.data(:,6);
v2=data.data(:,7); t2=zeros(size(v2));
for k=2:size(data.textdata,1)
   t2(k-1)=str2num(data.textdata{k,1}(end-12:end-11))*60*60+...
       str2num(data.textdata{k,1}(end-9:end-8))*60+...
       str2num(data.textdata{k,1}(end-6:end)); % hours plus minutes plus seconds
end; t2=t2-t2(1);
% Convert lat/long to N-E-Up
    p2=latlong2ENUp(latlong0,latlong2);
    dR2=sqrt(p2(:,1).^2+p2(:,2).^2).*sign(p2(:,2));

% Define time at which coast started, this is t=0.
tshift1=1782;
    tstartind1=find(t1>=tshift1,1);
    % trim off bad data
    lastind1=9980;%length(t1);
    indkeep1=[tstartind1:lastind1];
    t1=t1(indkeep1)-t1(indkeep1(1)); elev1=elev1(indkeep1); v1=v1(indkeep1);
    p1=p1(indkeep1,:); dR1=dR1(indkeep1); latlong1=latlong1(indkeep1,:);
tshift2=0; % sec
    tstartind2=find(t2>=tshift2,1);

% Plot
figure(1); clf(1);
subplot(2,1,1)
plot(t1,dR1,t2,dR2); grid on;
ylabel('Distance (m)'); legend('South','North')
subplot(2,1,2)
plot(t1,v1,t2,v2); grid on; legend('South','North')
ylabel('Speed (m/s)');
xlabel('Time (s)');

figure(2);
line(p1(:,1),p1(:,2),'DisplayName','South');
line(p2(:,1),p2(:,2),'DisplayName','North'); grid on;
xlabel('East (m)'); ylabel('North (m)');
text(p1(1,1),p1(1,2),'Start S'); text(p1(end,1),p1(end,2),'End S');
text(p2(1,1),p2(1,2),'Start N');
legend; title('Path of Car for N and S');

figure(3); clf(3);
plot(dR1,elev1, dR2,elev2); grid on;
ylabel('Elevation (m)'); legend('South','North')
xlabel('Distance (m)');
% Add line showing slope of each
theta_deg1 = atan((max(elev1)-min(elev1))/(max(dR1)-min(dR1)))*180/pi
line(dR1,min(elev1)+(dR1-min(dR1))*tan(theta_deg1*pi/180),'LineStyle','--');
theta_deg2 = atan((max(elev2)-min(elev2))/(max(dR2)-min(dR2)))*180/pi
line(dR2,min(elev2)+(dR2-min(dR2))*tan(theta_deg2*pi/180),'LineStyle','--');
legend('South','North',['Slope ',num2str(theta_deg1),' deg'],['Slope ',num2str(theta_deg2),' deg'])

% Save Data
note='Data from a ~2021 Austin Martin DB9, t1 traveling South, t2 traveling North';
units_note = 'time in seconds, v1 in m/s, dR1 and elev1 in meters';
save AustinMartinData_Junk.mat t1 v1 dR1 elev1 p1 theta_deg1 t2 v2 dR2 elev2 p2 theta_deg2 note units_note


%% Function to compute displacements in meters
%

function [dRxyz]=latlong2ENUp(latlong0,latlong);
% Convert latitude and longitude to change in distance (in meters) from the
% reference position.
% 
% [dRxyz]=latlong2ENUp(latlong0,latlong);
%
% latlong = [Lattitude(1), Longitude(1); % In DEGREES
%           [Lattitude(2), Longitude(2);
%           ...];
%
% dRxyz = [x(1), y(1), z(1)] or [E(1), N(1), Up(1)]
%   in meters
%

Re=6.371e6; % radius of the earth in meters

% Reference point
psi0=latlong0(2)*pi/180;
lam0=latlong0(1)*pi/180;
RXYZ0=Re*[cos(psi0)*cos(lam0), sin(psi0)*cos(lam0), sin(lam0)];

% Point(s) of interest
psi=latlong(:,2)*pi/180;
lam=latlong(:,1)*pi/180;
RXYZ=Re*[cos(psi).*cos(lam), sin(psi).*cos(lam), sin(lam)];

dRxyz=zeros(size(RXYZ)); % preallocate
% Rotate into E-N-Up coordinate system
for k=1:size(latlong,1)
    Rlam=[1, 0, 0;
        0, sin(lam(k)), cos(lam(k));
        0, -cos(lam(k)), sin(lam(k))];
    Rpsi=[cos(90+psi(k)), sin(90+psi(k)), 0;
        -sin(90+psi(k)), cos(90+psi(k)), 0;
        0, 0, 1];
    dRxyz(k,:)=(Rlam*Rpsi*(RXYZ(k,:).'-RXYZ0.')).';
end



end
