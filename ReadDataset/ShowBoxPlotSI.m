function []= ShowBoxPlotSI(filename,textCalibratedState,treeId)

close all

fontSet= 12;

CalibratedStateNoUnderscore = strrep(textCalibratedState, '_', '');

outputDir=string(strcat('.\Results\BoxPlot\',CalibratedStateNoUnderscore,'\SI'));
mkdir(outputDir)



sheetName02='Sheet_02';
sheetName04='Sheet_04';
sheetName06='Sheet_06';
sheetName09='Sheet_09';

%filename = fullfile(folderName,strcat(fileName,num2str(treeId),'.xlsx'));
% Read data from the specific sheet
data02 = readtable(filename, 'Sheet', sheetName02);
data04 = readtable(filename, 'Sheet', sheetName04);
data06 = readtable(filename, 'Sheet', sheetName06);
data09 = readtable(filename, 'Sheet', sheetName09);


[numRows02, numCols02] = size(data02.Irradiance);
[numRows04, numCols04] = size(data04.Irradiance);
[numRows06, numCols06] = size(data06.Irradiance);
[numRows09, numCols09] = size(data09.Irradiance);
Whisker=20;
figureName=string(strcat(CalibratedStateNoUnderscore,'-','TreeId-',num2str(treeId)));
figure('Name', figureName);
minimum= min([numRows02,numRows04,numRows06,numRows09]);
boxplot([data02.Irradiance(1:minimum),data04.Irradiance(1:minimum),data06.Irradiance(1:minimum),data09.Irradiance(1:minimum)],'Labels',{'D02','D04','D06','D09'},'Whisker', Whisker)

xlabel('Date');      % Label for the X-axis
ylabel('Solar Irradiance');      % Label for the Y-axis
title(figureName);   % Title for the plot

set(findobj(gca,'type','line'),'linew',1.7)
set(gca,'FontName','Times','LineWidth',1,'FontWeight','bold','FontSize',fontSet) 

grid on;


print(string(strcat(outputDir,'\',figureName,'.png')),'-dpng', '-r600')
savefig(string(strcat(outputDir,'\',figureName,'.fig')));