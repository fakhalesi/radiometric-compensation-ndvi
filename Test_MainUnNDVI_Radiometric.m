    
close all

mkdir '.\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh'

excelFileNamePistachioTree = '.\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh\NDVI_Pistachio_Calibrated_Fatemeh';

irradiance_R=[9150.069,15154.883,13732.795,12047.631];%
irradiance_NIR=[7523.961,12235.9,11008.384,9645.379];%
irradiance_gain=64;

sensor_gain_R=[1.016,1.017,1.006,1.012];%
sensor_gain_NIR=[1.013,1.006,1.01,1.015]; % 


bitnumber=15;
black_level=3200;

Max_R=9534;
Min_R=black_level;%258;
Max_NIR=39180;
Min_NIR=black_level;%2501;

sensor_estimated=0.182000;
exponent_6=exp(6);
sensor_gain_adjustment_R=0.558774;
sensor_gain_adjustment_NIR=0.969294;


normalizeBaseBitNumber=2^bitnumber;

Iblack_level=black_level/normalizeBaseBitNumber;


%maximumEnergyRed=2.8;
%maximumEnergyNIR=2;

%Define the header of table Fresh leaf
 
headerAll={'Name','SNR','raw_meanNDVI','raw_stdNDVI','raw_UnCertanity','raw_ChiTestNDVIList','meanNDVI','stdNDVI','UnCertanity','ChiTestNDVIList','CLMeanNDVI','CLStdNDVI','CLUnCertanity','CLChiTestNDVIList'}; 

dataTableTotalAHFL= table();    
dataTableTotalAHFL= [dataTableTotalAHFL; headerAll];

dataTableTotalPistachio= table();
dataTableTotalPistachio= [dataTableTotalPistachio; headerAll];


SNR=0;
halfCameraBandwidth=10;

%https://ag.dji.com/es/mavic-3-m/specs
cameraWRed = 650;  % DJI Mavic 3M nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % variation DJI Mavic 3M camera nominal wavelenght Red Band is +-16

cameraWNIR = 860;  % DJI Mavic 3M camera nominal wavelenght Near Infrared is 860  
cameraWNIRVariation = 26;  % DJI Mavic 3M camera nominal wavelenght Near Infrared Band is +-26   

coverageFactor=3;

NumSamples=20;
centerWRList= [];
centerWNIRList= [];


[wSRed,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR]= ReadSolarRadiationData();

[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR] = ReadAtmosphericTransmission();


%%%% Find Max Energy

[maximumEnergyRed, maximumEnergyNIR]= FindMaxEnergyR_NIR(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);

[xR,xNIR,centerWRList,centerWNIRList] = FixedNominalWavelength(cameraWRed,cameraWNIR,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList);




figure('Name','Atmospher R')
plot(xR,curveAtmospherDryRed(xR))
figure('Name','Atmospher NIR')
plot(xNIR,curveAtmospherDryNIR(xNIR))

   

   
keyword = '_noCalibrated_';
folder_path = strcat('.\ReadDataset\Results\',keyword);

file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names


for i = 1:1 % length(file_names) For tree id

excelFileNamePistachioTree=strcat(excelFileNamePistachioTree,'_TreeID_',num2str(i),'.xlsx') ;   
for j = 1:4 % This loop is for different dates
    




[xDataDR,xDataHR,xDataDNIR,xDataHNIR,curveReflectionDRed,curveReflectionHRed,curveReflectionDNIR,curveReflectionHNIR]= Test_MainMultiplePointCollibration(j,xR,xNIR,maximumEnergyRed, maximumEnergyNIR,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);
%[xDataDR,xDataDNIR,curveReflectionDRed,curveCallibratedReflectionHRed, curveReflectionDNIR, curveCallibratedReflectionHNIR]= MainOnePointCollibrationTargetSheet(maximumEnergyRed, maximumEnergyNIR,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);

figure('Name','CL R')
plot(xDataDR,curveReflectionDRed(xDataDR))
figure('Name','CL NIR')
plot(xDataDNIR,curveReflectionDNIR(xDataDNIR))


    disp(file_names{i})
    filename = fullfile(folder_path,file_names{i});
    disp('----------- File name -----------')
    disp(filename)

    sheetName=strcat('Sheet_0',num2str(j*2));
    if(j==4)
     sheetName=strcat('Sheet_0',num2str(9));
    end
    data = readtable(filename,'Sheet', sheetName);

    % Display the first few rows of the table
    %disp('First few rows of the data:');
    %disp(head(statisticalDataTree));

    newTableNDVI=table2array(data(:,{'NDVI'}));
    meanNDVI=mean(newTableNDVI,1);
    Q1 = quantile(newTableNDVI, 0.25); % First quantile (25th percentile)
    Q3 = quantile(newTableNDVI, 0.75); % Third quantile (75th percentile)
    Min_NDVI_Rang=0.4;
    Max_NDVI_Rang=0.9;
    newTable=data(data.NIR_T>= black_level & data.RED_T>= black_level & data.NDVI>= Min_NDVI_Rang & data.NDVI<= Max_NDVI_Rang , {'RED_T', 'NIR_T','Irradiance','NDVI'});
   
    %ECamera_Red = (newTable.RED_T.*sensor_gain_adjustment_R);
    %ECamera_NIR= (newTable.NIR_T.*sensor_gain_adjustment_NIR);
    


%%% R
IR=newTable.RED_T./normalizeBaseBitNumber;

cameraR=(IR-Iblack_level)./(sensor_gain_R(j)*(sensor_estimated/exponent_6));

ECamera_Red=(cameraR.*sensor_gain_adjustment_R);


%%% NIR
INIR=newTable.NIR_T./normalizeBaseBitNumber;

cameraNIR=(INIR-Iblack_level)./(sensor_gain_R(j)*(sensor_estimated/exponent_6));

ECamera_NIR=(cameraNIR.*sensor_gain_adjustment_NIR);


%end

%%%%%%%%%%%% Quantization and Uncertanity Start Fresh Leaf
NumTrial=length(ECamera_Red);
centerWRList=cameraWRed*ones(1, length(ECamera_Red));

centerWNIRList=cameraWNIR*ones(1, length(ECamera_NIR));


% Dry Atmosphere
[dataTableTotalPistachio,enregyCalibR,energyCalibNIR]=Test_Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR, ...
    maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList,newTable.RED_T',newTable.NIR_T',ECamera_Red', ...
    ECamera_NIR',excelFileNamePistachioTree,sheetName,strcat('Pistachio_TreeID_',string(i),'_0',num2str(j)),dataTableTotalPistachio,xDataDR,xDataDNIR,curveReflectionDRed,curveReflectionDNIR);

% Save table into the excel file
end
writetable(dataTableTotalPistachio,excelFileNamePistachioTree,'Sheet','Main_All'); 
end