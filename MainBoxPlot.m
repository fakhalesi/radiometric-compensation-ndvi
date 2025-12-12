close all

mkdir '.\ResultsPaper'
mkdir '.\ResultsPaper\IMG\BoxPlot\'
excelFileName = './ResultsPaper/IMG/BoxPlot/MDPI_BoxPlot.xlsx';

uNDVITypeLeaves = 'NDVI_vs_Leaves'; 
uNDVITypeNominalWavelength = 'NDVI_vs_NominalWavelength';
uNDVITypeSNR = 'NDVI_vs_SNR';
uNDVITypeSolarSTD = 'NDVI_vs_SolarSTD';
uNDVITypeSumAll = 'NDVI_vs_SumAll';
uNDVITypeSumAll_AnotherSensor = 'NDVI_vs_SumAll_AnotherSensor';

header={'File-Name','BoxName','SNR','P-Value','H-Value','rankSum','zval','meadian','1Q','3Q','FileAddress'};

dataTableTotal= table();    
dataTableTotal= [dataTableTotal; header];


stepSize=0.02;
dataTableTotal=ShowBoxPlotSNRS(uNDVITypeSumAll,dataTableTotal,stepSize);

%%{
stepSize=0.015;
dataTableTotal=ShowBoxPlot(uNDVITypeSolarSTD,0,dataTableTotal,stepSize);

stepSize=0.01;
dataTableTotal=ShowBoxPlot(uNDVITypeSNR,40,dataTableTotal,stepSize);
dataTableTotal=ShowBoxPlot(uNDVITypeSNR,50,dataTableTotal,stepSize);
dataTableTotal=ShowBoxPlot(uNDVITypeSNR,60,dataTableTotal,stepSize);

stepSize=0.02;
dataTableTotal=ShowBoxPlot(uNDVITypeLeaves,0,dataTableTotal,stepSize);

dataTableTotal=ShowBoxPlot(uNDVITypeNominalWavelength,0,dataTableTotal,stepSize);
%}
%{
stepSize=0.02;
dataTableTotal=ShowBoxPlotSNRS_2(uNDVITypeSNR,dataTableTotal,stepSize);

dataTableTotal=ShowBoxPlot(uNDVITypeSumAll,40,dataTableTotal,stepSize);
dataTableTotal=ShowBoxPlot(uNDVITypeSumAll,50,dataTableTotal,stepSize);
dataTableTotal=ShowBoxPlot(uNDVITypeSumAll,60,dataTableTotal,stepSize);

dataTableTotal=ShowBoxPlot(uNDVITypeSumAll_AnotherSensor,40,dataTableTotal,stepSize);
dataTableTotal=ShowBoxPlot(uNDVITypeSumAll_AnotherSensor,50,dataTableTotal,stepSize);
dataTableTotal=ShowBoxPlot(uNDVITypeSumAll_AnotherSensor,60,dataTableTotal,stepSize);
%}
writetable(dataTableTotal,excelFileName); 

%https://it.mathworks.com/help/stats/boxplot.html