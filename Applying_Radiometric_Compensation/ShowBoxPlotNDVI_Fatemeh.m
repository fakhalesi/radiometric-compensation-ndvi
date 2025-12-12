%function []= ShowBoxPlotNDVI_Fatemeh(filename,textCalibratedState,treeId)
function []= ShowBoxPlotNDVI_Fatemeh(filename,treeId,figureName)
close all

fontSet= 12;
%filename='.\Results\_Calibrated_\Table_NDVI_Irradiance_TreeID_1.xlsx';
%textCalibratedState='_Calibrated_';
%treeId=1;


close all

disp('-------treeID-beffor------')
disp(string(treeId))

if treeId==0
   treeId=10;
end

disp('-------treeID-affter------')
disp(treeId)
%{
fontSet= 12;

%textCalibratedState='_Calibrated_';
CalibratedStateNoUnderscore = strrep(textCalibratedState, '_', '');

outputDir=string(strcat('.\Results\BoxPlot\',CalibratedStateNoUnderscore,'\NDVI'));
mkdir(outputDir)
%}

sheetName02='Sheet_02';
sheetName04='Sheet_04';
sheetName06='Sheet_06';
sheetName09='Sheet_09';


data02 = readtable(filename, 'Sheet', sheetName02);
data04 = readtable(filename, 'Sheet', sheetName04);
data06 = readtable(filename, 'Sheet', sheetName06);
data09 = readtable(filename, 'Sheet', sheetName09);

[numRows02, numCols02] = size(data02.CLNDVI);
[numRows04, numCols04] = size(data04.CLNDVI);
[numRows06, numCols06] = size(data06.CLNDVI);
[numRows09, numCols09] = size(data09.CLNDVI);

minimum= min([numRows02,numRows04,numRows06,numRows09]);


Whisker=20;
%figureName='FatemehCal-GroundTruth';
figure('Name', figureName);
boxplot([data02.CLNDVI(1:minimum),data04.CLNDVI(1:minimum),data06.CLNDVI(1:minimum),data09.CLNDVI(1:minimum)],'Labels',{'D02','D04','D06','D09'},'Whisker', Whisker)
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
outputDir=strcat('..\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh');
figureName=strcat(figureName);
print(string(strcat(outputDir,'\',figureName,'.png')),'-dpng', '-r600')
savefig(string(strcat(outputDir,'\',figureName,'.fig')));