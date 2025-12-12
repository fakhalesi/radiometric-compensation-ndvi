
close all

mkdir '.\Results'
mkdir '.\Results\NDVI_vs_SNR\FreshLeaf'
mkdir '.\Results\NDVI_vs_SNR\DryLeaf'
mkdir '.\Results\NDVI_vs_SNR\MixAir'

%excelFileNameWave = './Results/NDVI_vs_SNR/MDPI_WaveLength_Sample_';

SexcelFileNameFL = './Results/NDVI_vs_SNR/FreshLeaf/UnSNR_FL_'; 
SexcelFileNameTraialAHFL = './Results/NDVI_vs_SNR/FreshLeaf/MDPI_NDVI_Details_AHFL_';
SexcelFileNameTraialADFL = './Results/NDVI_vs_SNR/FreshLeaf/MDPI_NDVI_Details_ADFL_';

SexcelFileNameDL = './Results/NDVI_vs_SNR/DryLeaf/UnSNR_DL_'; 
SexcelFileNameTraialAHDL = './Results/NDVI_vs_SNR/DryLeaf/MDPI_NDVI_Details_AHDL_';
SexcelFileNameTraialADDL = './Results/NDVI_vs_SNR/DryLeaf/MDPI_NDVI_Details_ADDL_';

SexcelFileNameAM = './Results/NDVI_vs_SNR/MixAir/UnSNR_AM_'; 
SexcelFileNameTraialAMFL = './Results/NDVI_vs_SNR/MixAir/MDPI_NDVI_Details_AMFL_';
SexcelFileNameTraialAMDL = './Results/NDVI_vs_SNR/MixAir/MDPI_NDVI_Details_AMDL_';


%Define the header of table Fresh leaf
 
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

%Define the header of table Fresh leaf
dataTableTotalDL= table();     
headerDL={'Name','SNR','meanNDVI','stdNDVI','UnCertanity','ChiTestNDVIList','dgMeanNDVI','dgStdNDVI','dgUnCertanity','dgChiTestNDVIList','dgCLMeanNDVI','dgCLStdNDVI','dgCLUnCertanity','dgCLChiTestNDVIList'}; 
dataTableTotalDL= [dataTableTotalDL; headerDL];

halfCameraBandwidth=10;

cameraWRed = 650;  % DJI p4 multispectral camera nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % DJI p4 multispectral camera nominal wavelenght Red Band is +-16

cameraWNIR = 840;  % DJI p4 multispectral camera nominal wavelenght Near Infrared is 840  
cameraWNIRVariation = 26;  % DJI p4 multispectral camera nominal wavelenght Near Infrared Band is +-26   

coverageFactor=3;
NumSamples=20;
NumTrial=100;
SNR=40;


[wSRed,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarStdRed,MaximumSolarStdNIR]= ReadSolarRadiationData();
[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR] = ReadAtmosphericTransmission();

close all

%%%% Find Max Energy

[maximumEnergyRed, maximumEnergyNIR]= FindMaxEnergyR_NIR(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);

%[xDataDR,xDataHR,xDataDNIR,xDataHNIR,curveReflectionDRed,curveReflectionHRed,curveReflectionDNIR,curveReflectionHNIR]= MainMultiplePointCollibration(maximumEnergyRed, maximumEnergyNIR,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);
[xDataR,xDataNIR,curveCallibratedReflectionDRed,curveCallibratedReflectionHRed, curveCallibratedReflectionDNIR, curveCallibratedReflectionHNIR]= MainOnePointCollibrationTargetSheet(maximumEnergyRed, maximumEnergyNIR,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);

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

%%% Select 10 sample leave from Dataset
for i= 0:0
    
[eyDR, eyDN, eyFR, eyFN, curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR] = MDPI_ReadData(i); % Read Data 

%excelfileInSample = strcat(excelFileNameWave, string(i+1),'.xlsx');

    %%%%%%  MontoCarlo Analysis  %%%%%%%%%
    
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

    for counter = 1:NumTrial
        %%%%%%%%%%%% Wavelength Rang    
        
        [xR,xNIR,centerWRList,centerWNIRList] = FixedNominalWavelength(cameraWRed,cameraWNIR,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList);
           
        %header3={'xWR','xWNIR'};
        %dataTable3 = table(xR',xNIR','VariableNames', header3);
        %writetable(dataTable3,excelfileInSample,'Sheet', counter); % Save table into the excel file  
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
              %{
        if rem(counter, 2)==0
        %%%%%%%%%%%%  Energy MixAir 
        [xMR,xMNIR,centerMWRList,centerMWNIRList] = FixedNominalWavelength(cameraWRed,cameraWNIR,halfCameraBandwidth,NumSamples,centerMWRList,centerMWNIRList); 
        centerMWRList(length(centerMWRList)+1)=centerMWRList(end);
        centerMWNIRList(length(centerMWNIRList)+1)=centerMWNIRList(end);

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
       end
%} 
    end

%%%%%%%%%%%% Quantization and Uncertanity Start Fresh Leaf
% Humid Atmosphere
dataTableTotalAHFL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,energyAHFLRList, ...
    energyAHFLNIRList,excelFileNameTraialAHFL,(i+1),strcat('ATH_SampleFreshLeaf_',string(i+1)),dataTableTotalAHFL,xDataR,xDataNIR,curveCallibratedReflectionHRed,curveCallibratedReflectionHNIR);

% Dry Atmosphere
dataTableTotalADFL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,energyADFLRList, ...
    energyADFLNIRList,excelFileNameTraialADFL,(i+1),strcat('ATD_SampleFreshLeaf_',string(i+1)),dataTableTotalADFL,xDataR,xDataNIR,curveCallibratedReflectionDRed,curveCallibratedReflectionDNIR);
%%%%%%%%%%%%  Start Dry Leaf
% Humid Atmosphere
dataTableTotalAHDL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,energyAHDLRList, ...
    energyAHDLNIRList,excelFileNameTraialAHDL,(i+1),strcat('ATH_SampleDryLeaf_',string(i+1)),dataTableTotalAHDL,xDataR,xDataNIR,curveCallibratedReflectionHRed,curveCallibratedReflectionHNIR);

% Dry Atmosphere
dataTableTotalADDL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
   maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,energyADDLRList, ...
   energyADDLNIRList,excelFileNameTraialADDL,(i+1),strcat('ATD_SampleDryLeaf_',string(i+1)),dataTableTotalADDL,xDataR,xDataNIR,curveCallibratedReflectionDRed,curveCallibratedReflectionDNIR);
%%%%%%%%%%%%  Mixed Air
%{
% Humid Atmosphere
dataTableTotalAMFL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerMWRList,centerMWNIRList,energyAMFLRList, ...
    energyAMFLNIRList,excelFileNameTraialAMFL,(i+1),strcat('ATM_SampleFreshLeaf_',string(i+1)),dataTableTotalAMFL);

% Dry Atmosphere
dataTableTotalAMDL=Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
   maximumEnergyRed,maximumEnergyNIR,centerMWRList,centerMWNIRList,energyAMDLRList, ...
   energyAMDLNIRList,excelFileNameTraialAMDL,(i+1),strcat('ATM_SampleDryLeaf_',string(i+1)),dataTableTotalAMDL);
%}
end
% Save table into the excel file
%writetable([dataTableTotalAHFL;dataTableTotalADFL],excelFileNameFL); 
%writetable([dataTableTotalAHDL;dataTableTotalADDL],excelFileNameDL); 
%writetable([dataTableTotalAMFL;dataTableTotalAMDL],excelFileNameAM); 
titlebar=strcat('Uncertanity NDVI vs Camera SNR ',num2str(SNR));
%drawBarChartFromTables(titlebar,dataTableTotalADFL,dataTableTotalAHFL,dataTableTotalADDL,dataTableTotalAHDL,dataTableTotalAMFL,dataTableTotalAMDL)
SNR=SNR+10;
end
%
%drawBarChartFromTables('Uncertanity NDVI vs Camera SNR',dataTableTotalADFL,dataTableTotalAHFL,dataTableTotalADDL,dataTableTotalAHDL,dataTableTotalAMFL,dataTableTotalAMDL)
% Save table into the excel file
writetable([dataTableTotalAHFL;dataTableTotalADFL],excelFileNameFL); 
writetable([dataTableTotalAHDL;dataTableTotalADDL],excelFileNameDL); 
%writetable([dataTableTotalAMFL;dataTableTotalAMDL],excelFileNameAM); 
