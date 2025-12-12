
close all

mkdir '.\Results'
mkdir '.\Results\NDVI_vs_SumAll\FreshLeaf'
mkdir '.\Results\NDVI_vs_SumAll\DryLeaf'
mkdir '.\Results\NDVI_vs_SumAll\MixAir'

excelFileNameWave = './Results/NDVI_vs_SumAll/MDPI_WaveLength_Sample_';

SexcelFileNameFL = './Results/NDVI_vs_SumAll/FreshLeaf/UnSumAll_FL_'; 
SexcelFileNameTraialAHFL = './Results/NDVI_vs_SumAll/FreshLeaf/MDPI_NDVI_Details_AHFL_';
SexcelFileNameTraialADFL = './Results/NDVI_vs_SumAll/FreshLeaf/MDPI_NDVI_Details_ADFL_';

SexcelFileNameDL = './Results/NDVI_vs_SumAll/DryLeaf/UnSumAll_DL_'; 
SexcelFileNameTraialAHDL = './Results/NDVI_vs_SumAll/DryLeaf/MDPI_NDVI_Details_AHDL_';
SexcelFileNameTraialADDL = './Results/NDVI_vs_SumAll/DryLeaf/MDPI_NDVI_Details_ADDL_';

SexcelFileNameAM = './Results/NDVI_vs_SumAll/MixAir/UnSumAll_AM_'; 
SexcelFileNameTraialAMFL = './Results/NDVI_vs_SumAll/MixAir/MDPI_NDVI_Details_AMFL_';
SexcelFileNameTraialAMDL = './Results/NDVI_vs_SumAll/MixAir/MDPI_NDVI_Details_AMDL_';


%%%%%%%%%%%%%%%%%%%

% Define the header of table Fresh leaf
headerAll={'Name','SNR','meanNDVI','stdNDVI','UnCertanity','ChiTestNDVIList','dgMeanNDVI','dgStdNDVI','dgUnCertanity','dgChiTestNDVIList','dgCLMeanNDVI','dgCLStdNDVI','dgCLUnCertanity','dgCLChiTestNDVIList'}; 
 

dataTableTotalAHFL= table();    
dataTableTotalAHFL= [dataTableTotalAHFL; headerAll];

dataTableTotalADFL= table();
dataTableTotalADFL= [dataTableTotalADFL; headerAll];

dataTableTotalAHDL= table();    
dataTableTotalAHDL= [dataTableTotalAHDL; headerAll];

dataTableTotalADDL= table();
dataTableTotalADDL= [dataTableTotalADDL; headerAll];

dataTableTotalAMFL= table();    
dataTableTotalAMFL= [dataTableTotalAMFL; headerAll];

dataTableTotalAMDL= table();
dataTableTotalAMDL= [dataTableTotalAMDL; headerAll];

% Define the header of table Fresh leaf
dataTableTotalDL= table();     
dataTableTotalDL= [dataTableTotalDL; headerAll];

halfCameraBandwidth=10;

%https://ag.dji.com/es/mavic-3-m/specs
cameraWRed = 650;  % DJI Mavic 3M nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % variation DJI Mavic 3M camera nominal wavelenght Red Band is +-16

cameraWNIR = 860;  % DJI Mavic 3M camera nominal wavelenght Near Infrared is 860  
cameraWNIRVariation = 26;  % DJI Mavic 3M camera nominal wavelenght Near Infrared Band is +-26   

coverageFactor=3;
NumSamples=20;
SNR=40;


[wSRed,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarStdRed,MaximumSolarStdNIR]= ReadSolarRadiationData();
[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR] = ReadAtmosphericTransmission();

close all

%%%% Find Max Energy
[maximumEnergyRed, maximumEnergyNIR]= FindMaxEnergyR_NIR(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);

[xDataR,xDataNIR,curveCallibratedReflectionDRed,curveCallibratedReflectionHRed, curveCallibratedReflectionDNIR, curveCallibratedReflectionHNIR]= MainOnePointCollibrationTargetSheet(maximumEnergyRed, maximumEnergyNIR,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);

%48
NumberOfLeaf=48;
i=1;
SNR=40;
while SNR<=60

excelFileNameFL = strcat(SexcelFileNameFL, string(SNR),'.xlsx'); 
excelFileNameTraialAHFL = strcat(SexcelFileNameTraialAHFL, string(SNR),'.xlsx');
excelFileNameTraialADFL = strcat(SexcelFileNameTraialADFL, string(SNR),'.xlsx');

excelFileNameDL = strcat(SexcelFileNameDL, string(SNR),'.xlsx');
excelFileNameTraialAHDL = strcat(SexcelFileNameTraialAHDL, string(SNR),'.xlsx');
excelFileNameTraialADDL = strcat(SexcelFileNameTraialADDL, string(SNR),'.xlsx');

excelFileNameAM = strcat(SexcelFileNameAM, string(SNR),'.xlsx');
excelFileNameTraialAMFL = strcat(SexcelFileNameTraialAMFL, string(SNR),'.xlsx');
excelFileNameTraialAMDL = strcat(SexcelFileNameTraialAMDL, string(SNR),'.xlsx');
  
centerWRList= [];
centerWNIRList= [];

centerMWRList= [];
centerMWNIRList= [];

energyAHFLRList= [];
energyAHFLNIRList= [];
energyADFLRList= [];
energyADFLNIRList= [];

energyAHDLRList= [];
energyAHDLNIRList= [];
energyADDLRList= [];
energyADDLNIRList= [];

energyAMFLRList= [];
energyAMFLNIRList= [];
energyAMDLRList= [];
energyAMDLNIRList= [];

   
    %%% Select 10 sample leave from Dataset
    for j= 0:NumberOfLeaf
    [eyDR, eyDN, eyFR, eyFN, curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR] = MDPI_ReadData(j); % Read Data 
       
       
        %%%%%%%%%%%% Wavelength Rang    
        [xR,xNIR,centerWRList,centerWNIRList] = VariationNominalWavelength(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList);
        [curveSolarRed,curveSolarNIR] = ApplyStdToSolar(curveSolarRed,MaximumSolarStdRed,curveSolarNIR,MaximumSolarStdNIR);   
        
        header3={'xWR','xWNIR'};
        dataTable3 = table(xR',xNIR','VariableNames', header3);
        excelfileInSample = strcat(excelFileNameWave, string(i+1),'.xlsx');
        writetable(dataTable3,excelfileInSample,'Sheet', i); % Save table into the excel file  
        %%%%%%%%%%%% Energy Fresh Leaf
        % Humid Atmosphere
        energyAHFLRList (length(energyAHFLRList)+1)=EnergyMultiplyCurves(xR, curveSolarRed,curveAtmospherHumidRed,curveFreshLeafRed);
        energyAHFLNIRList(length(energyAHFLNIRList)+1)=EnergyMultiplyCurves(xNIR,curveSolarNIR,curveAtmospherHumidNIR,curveFreshLeafNIR);
        
        % Dry Atmosphere
        energyADFLRList (length(energyADFLRList)+1)=EnergyMultiplyCurves(xR,curveSolarRed,curveAtmospherDryRed,curveFreshLeafRed);
        energyADFLNIRList(length(energyADFLNIRList)+1)=EnergyMultiplyCurves(xNIR,curveSolarNIR,curveAtmospherDryNIR,curveFreshLeafNIR);
        %%%%%%%%%%%%  Energy Dry Leaf
        % Humid Atmosphere
        energyAHDLRList (length(energyAHDLRList)+1)=EnergyMultiplyCurves(xR,curveSolarRed,curveAtmospherHumidRed,curveDryLeafRed);
        energyAHDLNIRList(length(energyAHDLNIRList)+1)=EnergyMultiplyCurves(xNIR,curveSolarNIR,curveAtmospherHumidNIR,curveDryLeafNIR);
        
        % Dry Atmosphere
        energyADDLRList (length(energyADDLRList)+1)=EnergyMultiplyCurves(xR,curveSolarRed,curveAtmospherDryRed,curveDryLeafRed);
        energyADDLNIRList(length(energyADDLNIRList)+1)=EnergyMultiplyCurves(xNIR,curveSolarNIR,curveAtmospherDryNIR,curveDryLeafNIR);
       
        %if rem(i, 2)==0
        %%%%%%%%%%%%  Energy MixAir 
        %{
        [xMR,xMNIR,centerMWRList,centerMWNIRList] = VariationNominalWavelength(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,NumSamples,centerMWRList,centerMWNIRList); 
        centerMWRList(length(centerMWRList)+1)=centerMWRList(end);
        centerMWNIRList(length(centerMWNIRList)+1)=centerMWNIRList(end);
        %}


        xMR=xR;xMNIR=xNIR;
        %xMR(length(xMR)+1)=xR(end);
        %xMNIR(length(xMNIR)+1)=xNIR(end);
        for i = 1:size(centerWRList)
        centerMWRList(length(centerMWRList)+1)=centerWRList(end);
        centerMWRList(length(centerMWRList)+1)=centerWRList(end);
        centerMWNIRList(length(centerMWNIRList)+1)=centerWNIRList(end);
        centerMWNIRList(length(centerMWNIRList)+1)=centerWNIRList(end);
        end
       
         %{
       
        % Humid Atmosphere
        energyAMFLRList (length(energyAMFLRList)+1)=EnergyMultiplyCurves(xMR, curveSolarRed,curveAtmospherHumidRed,curveFreshLeafRed);
        energyAMFLRList (length(energyAMFLRList)+1)=EnergyMultiplyCurves(xMR,curveSolarRed,curveAtmospherDryRed,curveFreshLeafRed);
        
        energyAMFLNIRList(length(energyAMFLNIRList)+1)=EnergyMultiplyCurves(xMNIR,curveSolarNIR,curveAtmospherHumidNIR,curveFreshLeafNIR);
        energyAMFLNIRList(length(energyAMFLNIRList)+1)=EnergyMultiplyCurves(xMNIR,curveSolarNIR,curveAtmospherDryNIR,curveFreshLeafNIR);
        
        % Dry Atmosphere
        energyAMDLRList (length(energyAMDLRList)+1)=EnergyMultiplyCurves(xMR,curveSolarRed,curveAtmospherHumidRed,curveDryLeafRed);
        energyAMDLRList (length(energyAMDLRList)+1)=EnergyMultiplyCurves(xMR,curveSolarRed,curveAtmospherDryRed,curveDryLeafRed);

        energyAMDLNIRList(length(energyAMDLNIRList)+1)=EnergyMultiplyCurves(xMNIR,curveSolarNIR,curveAtmospherHumidNIR,curveDryLeafNIR);
        energyAMDLNIRList(length(energyAMDLNIRList)+1)=EnergyMultiplyCurves(xMNIR,curveSolarNIR,curveAtmospherDryNIR,curveDryLeafNIR); 
        %end
%}
        
    end
    

%%%%%%%%%%%% Quantization and Uncertanity Start Fresh Leaf
NumTrial=3*(NumberOfLeaf+1);
% Humid Atmosphere
dataTableTotalAHFL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,energyAHFLRList, ...
    energyAHFLNIRList,excelFileNameTraialAHFL,1,strcat('ATH_SampleFreshLeaf_',string(i+1)),dataTableTotalAHFL,xDataR,xDataNIR,curveCallibratedReflectionHRed,curveCallibratedReflectionHNIR);

% Dry Atmosphere
dataTableTotalADFL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,energyADFLRList, ...
    energyADFLNIRList,excelFileNameTraialADFL,1,strcat('ATD_SampleFreshLeaf_',string(i+1)),dataTableTotalADFL,xDataR,xDataNIR,curveCallibratedReflectionDRed,curveCallibratedReflectionDNIR);
%%%%%%%%%%%%  Start Dry Leaf
% Humid Atmosphere
dataTableTotalAHDL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,energyAHDLRList, ...
    energyAHDLNIRList,excelFileNameTraialAHDL,1,strcat('ATH_SampleDryLeaf_',string(i+1)),dataTableTotalAHDL,xDataR,xDataNIR,curveCallibratedReflectionHRed,curveCallibratedReflectionHNIR);

% Dry Atmosphere
dataTableTotalADDL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
   maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,energyADDLRList, ...
   energyADDLNIRList,excelFileNameTraialADDL,1,strcat('ATD_SampleDryLeaf_',string(i+1)),dataTableTotalADDL,xDataR,xDataNIR,curveCallibratedReflectionDRed,curveCallibratedReflectionDNIR);
%%%%%%%%%%%%  Mixed Air
  %{
% Humid Atmosphere
dataTableTotalAMFL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial*2,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerMWRList,centerMWNIRList,energyAMFLRList, ...
    energyAMFLNIRList,excelFileNameTraialAMFL,1,strcat('ATM_SampleFreshLeaf_',string(i+1)),dataTableTotalAMFL);

% Dry Atmosphere
dataTableTotalAMDL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial*2,SNR, ...
   maximumEnergyRed,maximumEnergyNIR,centerMWRList,centerMWNIRList,energyAMDLRList, ...
   energyAMDLNIRList,excelFileNameTraialAMDL,1,strcat('ATM_SampleDryLeaf_',string(i+1)),dataTableTotalAMDL);
%}
i=i+1;
titlebar=strcat('Uncertanity NDVI vs Sum of All SNR ',num2str(SNR));
%drawBarChartFromTables(titlebar,dataTableTotalADFL,dataTableTotalAHFL,dataTableTotalADDL,dataTableTotalAHDL,dataTableTotalAMFL,dataTableTotalAMDL)
SNR=SNR+10;
end

%drawBarChartFromTables('Uncertanity NDVI vs Sum of All',dataTableTotalADFL,dataTableTotalAHFL,dataTableTotalADDL,dataTableTotalAHDL,dataTableTotalAMFL,dataTableTotalAMDL)
% Save table into the excel file
writetable([dataTableTotalAHFL;dataTableTotalADFL],excelFileNameFL); 
writetable([dataTableTotalAHDL;dataTableTotalADDL],excelFileNameDL); 
%writetable([dataTableTotalAMFL;dataTableTotalAMDL],excelFileNameAM); 


