clc; clear; close all; % Clear workspace and close any open figures

% Step 1: Load the video
[FileName, Path] = uigetfile('*.mp4; *.avi; *.mov', 'Select the Video File');
vidObj = VideoReader(strcat(Path,FileName));

% Display the first frame for calibration
firstFrame = readFrame(vidObj);
calibrationFig = figure;
imshow(firstFrame);
title('Click on two points a known distance apart (in cm) for calibration');

% Step 2: User clicks on the ruler endpoints
confirmed = false;
while ~confirmed
    [r1, r2] = ginput(2);
    rulerPoints = [r1, r2];
    pixelDistance = hypot(diff(rulerPoints(:,1)), diff(rulerPoints(:,2)));
    hold on;
    lineHandle = plot(rulerPoints(:,1), rulerPoints(:,2), 'g-', 'LineWidth', 2);
    hold off;
    choice = questdlg('Confirm points for calibration?', 'Point Selection', 'Confirm', 'Retry', 'Confirm');
    if strcmp(choice, 'Confirm')
        confirmed = true;
    else
        delete(lineHandle);
        disp('Retrying calibration. Please select points again.');
    end
end
close(calibrationFig);

% Step 3: Get calibration distance in centimeters from the user
prompt = {'Enter the real-world distance between points in centimeters:'};
dlgtitle = 'Calibration Distance';
dims = [1 35];
defaultinput = {'10'};
answer = inputdlg(prompt, dlgtitle, dims, defaultinput);
if isempty(answer)
    disp('Calibration canceled.');
    return;
end
realDistance = str2double(answer{1});
pixelsPerUnit = pixelDistance / realDistance;

% Create a figure to display video frames and initialize centroidPath array
figure;
centroidPath = [];
timeArray = [];
frameTime = 0;

% Process each frame in the video
while hasFrame(vidObj)
    frame = readFrame(vidObj);
    imshow(frame);
    title('Click on the target point');
    [x, y] = ginput(1); % Manually select the point
    hold on;
    plot(x, y, 'g*', 'MarkerSize', 10);
    hold off;
    realCentroidX = x / pixelsPerUnit;
    realCentroidY = y / pixelsPerUnit;
    centroidPath = [centroidPath; realCentroidX, realCentroidY];
    timeArray = [timeArray; frameTime];
    frameTime = frameTime + 1 / 240;
    pause(0.1);
end

% Step 4: Plot the path in real-world units (centimeters)
figure;
plot(centroidPath(:,1), centroidPath(:,2), '-o', 'Color', 'b', 'MarkerSize', 5);
set(gca, 'YDir', 'reverse');
title('Object Path in Real-World Units');
xlabel('X Coordinate (cm)');
ylabel('Y Coordinate (cm)');
axis equal;
grid on;

% Step 5: Resample y-coordinate versus time data
newTimeArray = linspace(timeArray(1), timeArray(end), numel(timeArray));
newYCoordinates = interp1(timeArray, centroidPath(:,2), newTimeArray, 'linear');

% Plot resampled y-coordinate versus time
figure;
plot(newTimeArray, newYCoordinates, '-o', 'Color', 'r', 'MarkerSize', 5);
title('Y Coordinate vs. Time (Resampled)');
xlabel('Time (s)');
ylabel('Y Coordinate (cm)');
grid on;
