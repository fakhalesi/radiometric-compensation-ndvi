
%function [xDataDR,xDataHR,xDataDNIR,xDataHNIR,curveReflectionDRed,curveReflectionHRed,curveReflectionDNIR,curveReflectionHNIR]= MainMultiplePointCollibration(maximumEnergyRed, maximumEnergyNIR,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR)

realPanleR=0.212;
realPanleNIR=0.361;

close all

outputImage='.\Results\';

halfCameraBandwidth=10;

%https://ag.dji.com/es/mavic-3-m/specs
cameraWRed = 650;  % DJI Mavic 3M nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % variation DJI Mavic 3M camera nominal wavelenght Red Band is +-16

cameraWNIR = 860;  % DJI Mavic 3M camera nominal wavelenght Near Infrared is 860  
cameraWNIRVariation = 26;  % DJI Mavic 3M camera nominal wavelenght Near Infrared Band is +-26   

coverageFactor=3;
NumSamples=20;
NumTrial=100;
SNR=0;

irradiance_R=[9150.069,15154.883,13732.795,12047.631];%
irradiance_NIR=[7523.961,12235.9,11008.384,9645.379];%
irradiance_gain=64;
maxIrradiance_R=max(irradiance_R);
maxIrradiance_NIR=max(irradiance_NIR);

[wSR,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarStdRed,MaximumSolarStdNIR]= ReadSolarRadiationData();
[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR] = ReadAtmosphericTransmission();

[maximumEnergyRed, maximumEnergyNIR]= FindMaxEnergyR_NIR(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);

%[eyDR, eyDN, eyFR, eyFN, curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR] = MDPI_ReadData(0); % Read Data 



%solarAtLeaf = curveSolarRed(wSRed).*curveAtmospherHumidRed(wSRed).*curveFreshLeafRed(wSRed);

digitalHumidRedList=[];
digitalDryRedList=[];

digitalHumidNIRList=[];
digitalDryNIRList=[];

energySolarCalinRedList=[];
energySolarCalinNIRList=[];

centerWRList= [];
centerWNIRList= [];


uDigitalHumidRedList=[];
uDigitalDryRedList=[];

uDigitalHumidNIRList=[];
uDigitalDryNIRList=[];

uEnergySolarCalinRedList=[];
uEnergySolarCalinNIRList=[];

uCenterWRList= [];
uCenterWNIRList= [];

% C1: Wavelengh, C2:5%, C3:10%, C4:18%, C5:50%, C6:80%, C7:94%

%SNR=40;
numbers_SNR = [40, 50, 60];

for index = 2:7   

 [curveCLReflectionRed,curveCLReflectionNIR ]= Test_RadiometricCalibrationFromExcel(index);

 %while Sr<=60
    
 for j= 1:50     
 %%%%%%%%%%%% Wavelength Rang  
 SNR = randsample(numbers_SNR, 1);
 disp(SNR);
                                
 [xR,xNIR,centerWRList,centerWNIRList] = VariationNominalWavelength(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList);
 
 %[xR,xNIR,centerWRList,centerWNIRList] = FixedNominalWavelength(cameraWRed,cameraWNIR,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList);
 
 [curveSolarRed,curveSolarNIR] = ApplyStdToSolar(curveSolarRed,MaximumSolarStdRed,curveSolarNIR,MaximumSolarStdNIR);   


 %%%%%%%%%  RED
 solarCallibrationCurveRed=curveSolarRed(xR).*curveCLReflectionRed(xR);
 solarCallibrationCurveHumidRed =curveAtmospherHumidRed(xR).*solarCallibrationCurveRed;
 solarCallibrationCurveDryRed =curveAtmospherDryRed(xR).*solarCallibrationCurveRed;

 [EsolarCalRed]= EnergyCurve(xR, solarCallibrationCurveRed);
 uEnergySolarCalinRedList(length(uEnergySolarCalinRedList)+1)=EsolarCalRed;

 [EsolarCalHumidRed]= EnergyCurve(xR, solarCallibrationCurveHumidRed);
 [digitalHumidRed,quantized,error]= Quantization_Data_16B(EsolarCalHumidRed,maximumEnergyRed,SNR);
 uDigitalHumidRedList(length(uDigitalHumidRedList)+1)=digitalHumidRed;

 [EsolarCalDryRed]= EnergyCurve(xR, solarCallibrationCurveDryRed);
 [digitalDryRed,quantized,error]= Quantization_Data_16B(EsolarCalDryRed,maximumEnergyRed,SNR);
 uDigitalDryRedList(length(uDigitalDryRedList)+1)=digitalDryRed;

%%%%%%%%%  NIR

solarCallibrationCurveNIR=curveSolarNIR(xNIR).*curveCLReflectionNIR(xNIR);

solarCallibrationCurveHumidNIR =curveAtmospherHumidNIR(xNIR).*solarCallibrationCurveNIR;
solarCallibrationCurveDryNIR =curveAtmospherDryNIR(xNIR).*solarCallibrationCurveNIR;

[EsolarCalNIR]= EnergyCurve(xNIR, solarCallibrationCurveNIR);
uEnergySolarCalinNIRList(length(uEnergySolarCalinNIRList)+1)=EsolarCalNIR;

[EsolarCalHumidNIR]= EnergyCurve(xNIR, solarCallibrationCurveHumidNIR);
[digitalHumidNIR,quantized,error]= Quantization_Data_16B(EsolarCalHumidNIR,maximumEnergyNIR,SNR);
uDigitalHumidNIRList(length(uDigitalHumidNIRList)+1)=digitalHumidNIR;

[EsolarCalDryNIR]= EnergyCurve(xNIR, solarCallibrationCurveDryNIR);
[digitalDryNIR,quantized,error]= Quantization_Data_16B(EsolarCalDryNIR,maximumEnergyNIR,SNR);
uDigitalDryNIRList(length(uDigitalDryNIRList)+1)=digitalDryNIR;

  end      
 % Sr=Sr+10;
 %end
end



%%
% Show Red 

% C1: Wavelengh, C2:5%, C3:10%, C4:18%, C5:50%, C6:80%, C7:94%
%x = {'5%', '10%', '18%', '50%', '80%','94%'};

% Create numeric indices for the x-axis
%x_numeric = 1:length(x);

%%{
%% Create plot Humid Red
figure('Name','Humid Atmospher Red');
scatter(uEnergySolarCalinRedList, uDigitalHumidRedList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Humid Atmospher Red');
%}
%% Create plot Dry Red
figure('Name','Dry Atmospher Red');
scatter(uEnergySolarCalinRedList, uDigitalDryRedList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Dry Atmospher Red');

%%{
%% Create plot Humid NIR
figure('Name','Humid Atmospher NIR');
scatter(uEnergySolarCalinNIRList, uDigitalHumidNIRList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Humid Atmospher NIR');
%}
%% Create plot Dry NIR
figure('Name','Dry Atmospher NIR');
scatter(uEnergySolarCalinNIRList, uDigitalDryNIRList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Dry Atmospher NIR');

%%%%%% Fit the curve to the points


uDigitalHumidRedListTargetPanel=[];
uDigitalDryRedListTargetPanel=[];

uDigitalHumidNIRListTargetPanel=[];
uDigitalDryNIRListTargetPanel=[];

uEnergySolarCalinRedListTargetPanel=[];
uEnergySolarCalinNIRListTargetPanel=[];

filePathR = 'ReadDataset\Dataset\Calibration_Panel\blue_part_data_R.xlsx';
dataR = readtable(filePathR, 'ReadVariableNames', false); % Read without headers
firstColumnR = dataR(:, 1); % Extract the first column

filePathNIR = 'ReadDataset\Dataset\Calibration_Panel\blue_part_data_NIR.xlsx';
dataNIR = readtable(filePathNIR, 'ReadVariableNames', false); % Read without headers
firstColumnNIR = dataNIR(:, 1); % Extract the first column

bitnumber=15;
black_level=3200;

sensor_estimated=0.182000;
exponent_6=exp(6);
sensor_gain_adjustment_R=0.558774;
sensor_gain_adjustment_NIR=0.969294;


normalizeBaseBitNumber=2^bitnumber;

Iblack_level=black_level/normalizeBaseBitNumber;


sensor_gain_R=[1.016,1.017,1.006,1.012];%
sensor_gain_NIR=[1.013,1.006,1.01,1.015]; % 

%%% R
IR=firstColumnR./normalizeBaseBitNumber;

cameraR=(IR-Iblack_level)./(sensor_gain_R(1)*(sensor_estimated/exponent_6));

ECamera_Red=(cameraR.*sensor_gain_adjustment_R);

%ECamera_Red1 = (newTable.RED_T.*sensor_gain_R(j))./sensor_estimated; 
%ECamera_Red = medfilt2(ECamera_Red1, [3, 3]);

%%% NIR
INIR=firstColumnNIR./normalizeBaseBitNumber;

cameraNIR=(INIR-Iblack_level)./(sensor_gain_NIR(1)*(sensor_estimated/exponent_6));

ECamera_NIR=(cameraNIR.*sensor_gain_adjustment_NIR);

WRed=ones(size(ECamera_Red)) * realPanleR;
WNIR=ones(size(ECamera_NIR)) * realPanleNIR;

uEnergySolarCalinRedListTargetPanel=[uEnergySolarCalinRedListTargetPanel,WRed'];

ECamera_Red_Array = table2array(ECamera_Red);
uDigitalDryRedListTargetPanel=[uDigitalDryRedListTargetPanel, ECamera_Red_Array'];
uDigitalHumidRedListTargetPanel=[uDigitalHumidRedListTargetPanel, ECamera_Red_Array'];

uEnergySolarCalinNIRListTargetPanel=[uEnergySolarCalinNIRListTargetPanel,WNIR'];

ECamera_NIR_Array = table2array(ECamera_NIR);
uDigitalDryNIRListTargetPanel=[uDigitalDryNIRListTargetPanel,ECamera_NIR_Array'];
uDigitalHumidNIRListTargetPanel=[uDigitalHumidNIRListTargetPanel,ECamera_NIR_Array'];