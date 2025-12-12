

CoverageFactor = 3;
NumTrial=100;
NDVI_FreshL_DryAt= [];

Rtol = 16; % tollerance for the red wavelength [nm]
RBW = 20; % red wavelength bandwidth [nm]

IRtol = 26; % tollerance for the infrared wavelength [nm]
IRBW = 20; % infrared wavelength bandwidth [nm]

SNR = 30; % Signal To Noise Ratio 30db OR 40 db

UncertainityNDVITypeA = @(sd)(CoverageFactor*(sd/sqrt(NumTrial)));

excelFileName = './ResultsNDVI2.xlsx'; 

close all   

fontSize_axis= 10;
title_axis= 12;

mkdir 'Results'
mkdir '.\Results\IMG'

outputImage ='./Results/IMG/';


xRTotal=500:800;
xNIRTotal=700:1000;

cameraWRed = 650;  % DJI p4 multispectral camera nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % DJI p4 multispectral camera nominal wavelenght Red Band is +-16

cameraWNIR = 840;  % DJI p4 multispectral camera nominal wavelenght Near Infrared is 840  
cameraWNIRVariation = 26;  % DJI p4 multispectral camera nominal wavelenght Near Infrared Band is +-26   


RedBandwidth=10;
NIRBandwidth=10;

NumTrial=100;
NumSamples=51;


NumQuantizationBins=8; % Equal to number of bit used for quantization

SNR = 50; %30db OR 40 db

[wSRed,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR]= ReadSolarRadiationData();

[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR ] = AtmosphericTransmission();

[eyDR, eyDN, eyFR, eyFN, curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR] = ReadData(); % Read Leaf Data 

NDVI_model_Integerate(curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR,curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR)


 
%Define the header of table 1x3 cell
dataTable = table();    
header={'SNR','AverageNDVI','StandardDeviationNDVI','UncertanityNDVI'}; 
dataTable= [dataTable; header];

for SNN = 1:3 
NDVI_FreshL_DryAt= [];
    for montoNum = 1:NumTrial
          NDVI_FreshL_DryAt(length(NDVI_FreshL_DryAt)+1) = NDVI_model(SNR,Rtol,RBW,IRtol,IRBW);
    end
    row1 ={SNR,mean(NDVI_FreshL_DryAt),std(NDVI_FreshL_DryAt),UncertainityNDVITypeA(std(NDVI_FreshL_DryAt))} ;
    dataTable= [dataTable;row1];
    SNR= SNR-10;  % consider for SNR = 60, 50, 40, 30
end

writetable(dataTable,excelFileName); 
