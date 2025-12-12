function []= ShowBoxPlotList(filename,outputFileName,type,textboxPlot,xLabel, yLabel)

%type: 1=Irradiance ; 2=SensorGain ; 3= SensorGainAdjustment;

close all

fontSet= 12;


sheetName02='Sheet_02';
sheetName04='Sheet_04';
sheetName06='Sheet_06';
sheetName09='Sheet_09';

data02 = readtable(filename, 'Sheet', sheetName02);
data04 = readtable(filename, 'Sheet', sheetName04);
data06 = readtable(filename, 'Sheet', sheetName06);
data09 = readtable(filename, 'Sheet', sheetName09);

if type==1
    data02_Vales = data02.Irradiance;
    data04_Vales = data04.Irradiance;
    data06_Vales = data06.Irradiance;
    data09_Vales = data09.Irradiance;
elseif type ==2
    data02_Vales = data02.SensorGain;
    data04_Vales = data04.SensorGain;
    data06_Vales = data06.SensorGain;
    data09_Vales = data09.SensorGain;
else
    data02_Vales = data02.SensorGainAdjustment;
    data04_Vales = data04.SensorGainAdjustment;
    data06_Vales = data06.SensorGainAdjustment;
    data09_Vales = data09.SensorGainAdjustment;
end

[numRows02, numCols02] = size(data02_Vales);
[numRows04, numCols04] = size(data04_Vales);
[numRows06, numCols06] = size(data06_Vales);
[numRows09, numCols09] = size(data09_Vales);
Whisker=20;

figureName=textboxPlot;
figure('Name', figureName);
minimum= min([numRows02,numRows04,numRows06,numRows09]);
boxplot([data02_Vales(1:minimum),data04_Vales(1:minimum),data06_Vales(1:minimum),data09_Vales(1:minimum)],'Labels',{'D02','D04','D06','D09'},'Whisker', Whisker)
%xlim([0,Inf]);
%ylim([-1 1]);

%yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));

xlabel(xLabel);      % Label for the X-axis
ylabel(yLabel);      % Label for the Y-axis

set(findobj(gca,'type','line'),'linew',1.7)
set(gca,'FontName','Times','LineWidth',1,'FontWeight','bold','FontSize',fontSet) 

grid on;


print(string(strcat(outputFileName,'\',figureName,'.png')),'-dpng', '-r600')
savefig(string(strcat(outputFileName,'\',figureName,'.fig')));