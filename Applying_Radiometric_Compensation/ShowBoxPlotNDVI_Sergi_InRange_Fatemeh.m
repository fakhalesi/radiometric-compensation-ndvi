
function []= ShowBoxPlotNDVI_Sergi_InRange_Fatemeh(listNDVI,treeId,figureName)
%close all

fontSet= 12;

NDVI_data = listNDVI;

max_rows = max([size(NDVI_data{1,1}, 1), size(NDVI_data{1,2}, 1), size(NDVI_data{1,3}, 1), size(NDVI_data{1,4}, 1)]);

% Pad each array
NDVI_data{1,1} = [NDVI_data{1,1}; nan(max_rows - size(NDVI_data{1,1}, 1), 1)];
NDVI_data{1,2} = [NDVI_data{1,2}; nan(max_rows - size(NDVI_data{1,2}, 1), 1)];
NDVI_data{1,3} = [NDVI_data{1,3}; nan(max_rows - size(NDVI_data{1,3}, 1), 1)];
NDVI_data{1,4} = [NDVI_data{1,4}; nan(max_rows - size(NDVI_data{1,4}, 1), 1)];

Whisker=20;
%figureName='FatemehCal-GroundTruth';
figure('Name', figureName);
boxplot([NDVI_data{1,1},NDVI_data{1,2},NDVI_data{1,3},NDVI_data{1,4}],'Labels',{'D02','D04','D06','D09'},'Whisker', Whisker)
%boxplot([data.CLNDVI],'Labels',{'D02'},'Whisker', Whisker)
%xlim([0,Inf]);
ylim([-1 1]);

%yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));

hold on

groundTruthNDVI=ReadGroundTruthPistachio(treeId);

% Convert the table column to an array
NDVI_SensorsArray = table2array(groundTruthNDVI);
NDVI_SensorsAccuracyRate=0.05;
xwidth=0.25;
for i = 1:4
    % Draw a line for each NDVI sensor value
    hLine(i) = line([i - xwidth, i + xwidth], ...
                     [NDVI_SensorsArray(i), NDVI_SensorsArray(i)], ...
                     'Color', 'm', 'LineWidth', 4, 'DisplayName', 'NDVI Ground Truth');  % Magenta line, thickness 4
    
    % Draw a rectangle using a patch for uncertainty
    rang = NDVI_SensorsArray(i) * NDVI_SensorsAccuracyRate;
    y1 = NDVI_SensorsArray(i) - rang;
    
    % Define the X and Y coordinates of the rectangle
    xCoords = [i - xwidth, i + xwidth, i + xwidth, i - xwidth];
    yCoords = [y1, y1, y1 + 2 * rang, y1 + 2 * rang];
    
    % Use patch to create the rectangle
    hPatch(i) = patch(xCoords, yCoords, [0.9290, 0.6940, 0.1250], 'FaceAlpha', 0.3, ...
                      'EdgeColor', [0.9290, 0.6940, 0.1250], 'LineWidth', 2, ...
                      'DisplayName', 'NDVI Sensor Uncertainty');
end

% Create the legend, combining both the line and the patch objects
legend([hLine(1), hPatch(1)], {'NDVI Ground Truth', 'NDVI Sensor Uncertainty'}, 'Location', 'southeast');



xlabel('Date');      % Label for the X-axis
ylabel('NDVI');      % Label for the Y-axis
title(figureName);   % Title for the plot

set(findobj(gca,'type','line'),'linew',1.7)
set(gca,'FontName','Times','LineWidth',1,'FontWeight','bold','FontSize',fontSet) 

grid on;

hold off
%outputDir=strcat('..\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh_sergioInrange');
%figureName=strcat(figureName, '_TreeID_',num2str(treeId));
%print(string(strcat(outputDir,'\',figureName,'.png')),'-dpng', '-r600')
%savefig(string(strcat(outputDir,'\',figureName,'.fig')));