


mkdir '.\Results_BoxPlot'

outputFileName='.\Results_BoxPlot';
filename='output_table_Irradiance_TreeId_1_R.xlsx';

%type: 1=Irradiance ; 2=SensorGain ; 3= SensorGainAdjustment;

ShowBoxPlotList(filename,outputFileName,1,'R_Band_Irradiance','Date', 'Irradiance');

ShowBoxPlotList(filename,outputFileName,2,'R_Band_SensorGain','Date', 'SensorGain');

ShowBoxPlotList(filename,outputFileName,3,'R_Band_SensorGainAdjustment','Date', 'SensorGainAdjustment');


filename='output_table_Irradiance_TreeId_1_NIR.xlsx';

%type: 1=Irradiance ; 2=SensorGain ; 3= SensorGainAdjustment;

ShowBoxPlotList(filename,outputFileName,1,'NIR_Band_Irradiance','Date', 'Irradiance');

ShowBoxPlotList(filename,outputFileName,2,'NIR_Band_SensorGain','Date', 'SensorGain');

ShowBoxPlotList(filename,outputFileName,3,'NIR_Band_SensorGainAdjustment','Date', 'SensorGainAdjustment');