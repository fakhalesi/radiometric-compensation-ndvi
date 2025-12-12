
function [avir_ss,std_ss]=Test_MainNDVI_MultipleRadiometricCurves(typeCurve,R_p1,R_p2,NIR_p1,NIR_p2)
%close all
%addpath('Applying_Radiometric_Compensation');
%typeCurve="Test";R_p1=2.04E+03;R_p2=55.3612;NIR_p1=3.21E+03;NIR_p2=-10.0278;
mkdir '.\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh'

excelFileNamePistachioTreeOrigin = strcat('.\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh\NDVI_CLPoly1_Fatemeh_',typeCurve);
disp('-----------File name-----------')
disp(excelFileNamePistachioTreeOrigin)
avir_ss=[];%
std_ss=[];%
irradiance_R=[9150.069,15154.883,13732.795,12047.631];%
irradiance_NIR=[7523.961,12235.9,11008.384,9645.379];%
irradiance_gain=64;

sensor_gain_R=[1.016,1.017,1.006,1.012];%
sensor_gain_NIR=[1.013,1.006,1.01,1.015]; % 


cofficientsR=2.24605E-05;
cofficientsNIR=1.92446E-05;

% Statistics for each tree -  MULTISPECTRAL DATE TREE ID 1: 02-04-06-09
% Average of all STD Irradiance all tree for date,  [02,04,06,09] 39.23
stdIrrAll=[39.23,8.29,8.29,8.29];
stdIrrpr=[281.4010,24.5257,24.5237,24.5387];
%Based on Sergio dataset
%avgmultsR=[3891.559,3918.941,4590.583,5629.691];
%stdMultsR=[2089.797,2945.853,3435.000,7089.291];
%avgmultsNIR=[18108.639,16938.760,17432.152,21054.931];
%stdMultsNIR=[3274.531,4765.741,5034.334,6904.739];

%Based on Fateme NDVI 0.4 - 0.9
%avgmultsR = [4022.7719, 3928.469, 4272.6015, 4838.1847];
%stdMultsR = [2147.1452, 3036.0138, 3406.0765, 3703.3169];
%avgmultsNIR = [18432.197, 16732.3074, 16974.8961, 19347.9765];
%stdMultsNIR = [3542.962, 4850.914, 5129.8534, 5686.3174];


% work better
%avgmultsR = [4022.7719, 3928.469, 4272.6015, 4838.1847];
%stdMultsR = [2980.5385, 3036.0138, 3406.0765, 3703.3169];
%avgmultsNIR = [18432.197, 16732.3074, 16974.8961, 19347.9765];
%stdMultsNIR = [4600.1812, 4850.914, 5129.8534, 5686.3174];

avgmultsR = [4022.7719, 3928.469, 4272.6015, 4838.1847];
stdMultsR = [2147.1452, 3036.0138, 3406.0765, 3703.3169];
avgmultsNIR = [18432.197, 16732.3074, 16974.8961, 19347.9765];
stdMultsNIR = [3542.962, 4850.914, 5129.8534, 5686.3174];

stdMultsR=stdMultsR+stdIrrpr;
stdMultsNIR=stdMultsNIR+stdIrrpr;
%WRQ1=2500; %900
%WRQ3=6500; %7600
%WNIRQ1=16500;  %11500
%WNIRQ3=24500;  %30000


WRQ1=2700; %900
WRQ3=5700; %7600
WNIRQ1=15500;  %11500
WNIRQ3=21500;  %30000



%WRQ1=2800; %900
%WRQ3=5600; %7600
%WNIRQ1=16500;  %11500
%WNIRQ3=23100;  %30000


%RQ1=3353;
%RQ3=5044;
%NIRQ1=17963;
%NIRQ3=22878;

minR=3;
maxR=17488;
avgR=4340.11;
sdtR=1385.25;
minNIR=4742;
maxNIR=31978;
avgNIR=20468.06;
sdtNIR=3597.35;

%avgR=4022.7719;
%sdtR=2147.1452;
%avgNIR=18432.197;
%sdtNIR=3542.962;

R02=[WRQ1,WRQ3];
NIR02=[WNIRQ1,WNIRQ3];

NOR=(R02-avgR)/sdtR;
NONIR=(NIR02-avgNIR)/sdtNIR;

bitnumber=15;
black_level=3200;

%RQ1=black_level;
%RQ3=8044;
%NIRQ1=11250;
%NIRQ3=27878;
sensor_estimated=0.182000;
exponent_6=exp(6);
sensor_gain_adjustment_R=0.558774;
sensor_gain_adjustment_NIR=0.969294;


normalizeBaseBitNumber=2^bitnumber;

Iblack_level=black_level/normalizeBaseBitNumber;

numPoints = 1000;

halfCameraBandwidth=10;

%https://ag.dji.com/es/mavic-3-m/specs
cameraWRed = 650;  % DJI Mavic 3M nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % variation DJI Mavic 3M camera nominal wavelenght Red Band is +-16

cameraWNIR = 860;  % DJI Mavic 3M camera nominal wavelenght Near Infrared is 860  
cameraWNIRVariation = 26;  % DJI Mavic 3M camera nominal wavelenght Near Infrared Band is +-26   

coverageFactor=3;

NumSamples=20;
%Define the header of table Fresh leaf
 
headerAll={'Name','SNR','raw_meanNDVI','raw_stdNDVI','raw_UnCertanity','raw_ChiTestNDVIList','EvD_meanNDVI','EvD_stdNDVI','EvD_UnCertanity','EvD_ChiTestNDVIList','CLMeanNDVI','CLStdNDVI','CLUnCertanity','CLChiTestNDVIList'}; 

SNR=0;

centerWRList= [];
centerWNIRList= [];
dataTableTotalAHFL= table();    
dataTableTotalAHFL= [dataTableTotalAHFL; headerAll];

dataTableTotalPistachio= table();
dataTableTotalPistachio= [dataTableTotalPistachio; headerAll];

%minX=@(p1,p2)((p2*-1)/p1);
%xr = @(p1,p2)(linspace(minX(p1,p2), 1000, numPoints));
%callibrationCurve = @(p1,p2,sdr)((p1.*xr(p1,p2))+p2+sdr);
x =linspace(0, 1, 2);
callibrationCurve = @(p1,p2,sdr)((p1.*x)+p2+sdr);

[wSRed,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR]= ReadSolarRadiationData();

[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR] = ReadAtmosphericTransmission();


%%%% Find Max Energy

[maximumEnergyRed, maximumEnergyNIR]= FindMaxEnergyR_NIR(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);

[xR,xNIR,centerWRList,centerWNIRList] = FixedNominalWavelength(cameraWRed,cameraWNIR,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList);

disp('Maximum Energy Red:');
disp(maximumEnergyRed);

disp('Maximum Energy NIR:');
disp(maximumEnergyNIR);

keyword = '_noCalibrated_';
folder_path = strcat('.\ReadDataset\Results\',keyword);

file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names

for i = 1:10 % length(file_names) For tree id

%listSergioNDVI = {};  % Creates a 1xN empty cell array

excelFileNamePistachioTree=strcat(excelFileNamePistachioTreeOrigin,'_TreeID_',num2str(i),'.xlsx') ;   
for j = 1:4 % This loop is for different dates
    

   
    disp(file_names{i})
    filename = fullfile(folder_path,file_names{i});
    disp('----------- File name -----------')
    disp(filename)

    sheetName=strcat('Sheet_0',num2str(j*2));
    if(j==4)
     sheetName=strcat('Sheet_0',num2str(9));
    end
    data = readtable(filename,'Sheet', sheetName);

    
  
   rangR=(NOR*stdMultsR(j))+avgmultsR(j);
   rangNIR=(NONIR*stdMultsNIR(j)+avgmultsNIR(j));
   newTable=data(data.RED_T>black_level & data.NIR_T>black_level &data.NIR_T>=rangNIR(1) & data.NIR_T<=rangNIR(2) & data.RED_T>=rangR(1) & data.RED_T<=rangR(2) , {'RED_T', 'NIR_T','Irradiance','NDVI'});
%   listSergioNDVI{end+1}=newTable.NDVI;
   aveIrradiance=mean(data.Irradiance);
   stdIrradiance = std(data.Irradiance);
   avir_ss(length(avir_ss)+1)=aveIrradiance;
   std_ss(length(std_ss)+1)=stdIrradiance;
 
   
   sdr=0;
   %xred=xr(R_p1,R_p2);
   %xnir=xr(NIR_p1,NIR_p2);
   xred=x;
   xnir=x;
   callibrationCurveR=callibrationCurve(R_p1,R_p2,sdr); 
   callibrationCurveNIR=callibrationCurve(NIR_p1,NIR_p2,sdr); 
   
 


%%% R
IR=newTable.RED_T./normalizeBaseBitNumber;

cameraR=(IR-Iblack_level)./(sensor_gain_R(j)*(sensor_estimated/exponent_6));

ECamera_Red=(cameraR.*sensor_gain_adjustment_R);


%%% NIR
INIR=newTable.NIR_T./normalizeBaseBitNumber;

cameraNIR=(INIR-Iblack_level)./(sensor_gain_NIR(j)*(sensor_estimated/exponent_6));

ECamera_NIR=(cameraNIR.*sensor_gain_adjustment_NIR);


%%%%%%%%%%%% Quantization and Uncertanity Start Fresh Leaf
NumTrial=length(ECamera_Red);
centerWRList=cameraWRed*ones(1, length(ECamera_Red));

centerWNIRList=cameraWNIR*ones(1, length(ECamera_NIR));


% Dry Atmosphere
[dataTableTotalPistachio,enregyCalibR,energyCalibNIR]=Test_Table_NDVI_RadiometricCurves(coverageFactor,NumTrial,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,newTable.RED_T',newTable.NIR_T',ECamera_Red', ...
    ECamera_NIR',excelFileNamePistachioTree,sheetName,strcat('Pistachio_TreeID_',string(i),'_0',num2str(j)),dataTableTotalPistachio,xred,xnir,callibrationCurveR,callibrationCurveNIR,R_p1,R_p2,NIR_p1,NIR_p2);

% Save table into the excel file
end
writetable(dataTableTotalPistachio,excelFileNamePistachioTree,'Sheet','Main_All'); 
%figName = strcat("Sergi_InRange_Fatemeh_Tree_id", string(i));
%ShowBoxPlotNDVI_Sergi_InRange_Fatemeh(listSergioNDVI,i,figName)
end


