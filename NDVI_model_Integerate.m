
%function [NVDI]=NDVI_model_Integerate(SNR,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR,curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR)

clear all, close all, clc

SNR = 60; %30db OR 40 db

[wSRed,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR]= ReadSolarRadiationData();

[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR ] = AtmosphericTransmission();

[eyDR, eyDN, eyFR, eyFN, curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR] = ReadData(); % Read Leaf Data 

NumTrial=100;
CoverageFactor = 3;

UncertainityNDVITypeA = @(sd)(CoverageFactor*(sd/sqrt(NumTrial)));


%Define the header of table 1x3 cell
dataTable = table();    
header={'SNR','AverageNDVI','StandardDeviationNDVI','UncertanityNDVI'}; 
dataTable= [dataTable; header];

Rnomw = 650; % nominal wavelength in red [nm]
Rtol = 16; % tollerance for the red wavelength [nm]
RBW = 20; % red wavelength bandwidth [nm]

IRnomw = 840; % nominal wavelength in infrared [nm]
IRtol = 26; % tollerance for the infrared wavelength [nm]
IRBW = 20; % infrared wavelength bandwidth [nm]

nsamples = 200; % number of samples considered in the bandwidth of analysis

close all

excelFileName = './ResultsNDVI5.xlsx'; 

dataTable = table();    
header={'SNR','AverageNDVI','StandardDeviationNDVI','UncertanityNDVI'}; 
dataTable= [dataTable; header];
LoopSNR=4;
NDVI_FreshL_DryAt= zeros(NumTrial,LoopSNR);

for SNN = 1:LoopSNR 
    for montoNum = 1:NumTrial
Rnom=Rnomw+Rtol/sqrt(3)*3*randn(1); % red nominal wavelength with variability
IRnom=IRnomw+IRtol/sqrt(3)*3*randn(1); % infrared nominal wavelength with variability



xR=Rnom-RBW/2:RBW/nsamples:Rnom+RBW/2-RBW/nsamples;
xIR=IRnom-IRBW/2:IRBW/nsamples:IRnom+IRBW/2-IRBW/nsamples;

%% Solar spectral irradiance

Rval=curveSolarRed(xR);
IRval=curveSolarNIR(xIR);
%figure('name','Solar Irradiance'),plot(xR,Rval)
%hold on,plot(xIR,IRval)

%% Atmospheric conditions
RHumval=curveAtmospherHumidRed(xR);
IRHumval=curveAtmospherHumidNIR(xIR);

%figure, plot(xR,RHumval)
%hold on, plot(xIR,IRHumval)

RDryval=curveAtmospherDryRed(xR);
IRDryval=curveAtmospherDryNIR(xIR);

%figure('Name','Atmosphere'), plot(xR,RDryval)
%hold on, plot(xIR,IRDryval)

%% Spectral irradiance with atmosphere conditions
Ratm=RDryval.*Rval;
IRatm=IRDryval.*IRval;

%figure('Name','SpectralIrradiance&AtmosphereConditions'), plot(xR,Ratm)
%hold on, plot(xIR,IRatm)

%% Leaf Reflaction

RFveg=curveFreshLeafRed(xR);
IRFveg=curveFreshLeafNIR(xIR);
%figure('Name','Vegetation Fresh'), plot(xR,RFveg)
%hold on, plot(xIR,IRFveg)

RDveg=curveDryLeafRed(xR);
IRDveg=curveDryLeafNIR(xIR);
%figure('Name','Vegetation Dry'), plot(xR,RDveg)
%hold on, plot(xIR,IRDveg)

%% Spectral irradiance with leaf reflectance
Rleaf=Ratm.*RFveg;
IRleaf=IRatm.*IRFveg;

%figure('Name','Spectral irradiance leaf'), plot(xR,Rleaf)
%hold on, plot(xIR,IRleaf)

%% Irradiance estimation with leaf
Irr_Rleaf=trapz(xR,Rleaf)
Irr_IRleaf=trapz(xIR,IRleaf)

%% Spectral irradiance only with atmosphere, Maximum Energy, Best atmospher is dry that arrive on the ground
Irr_Ratm=trapz(xR,Ratm)
Irr_IRatm=trapz(xIR,IRatm)

%% Quantizzation
nbit=8; % number of bits
%SNR=50; % signal to noise ratio

% Analog with noiseAnalog with noise
aR=Irr_Rleaf+Irr_Ratm/(10^(SNR/10))*randn(1)
aIR=Irr_IRleaf+Irr_IRatm/(10^(SNR/10))*randn(1)

dR=round((2^nbit-1)*aR/Irr_Ratm)
dIR=round((2^nbit-1)*aIR/Irr_IRatm)

%% NVDI
NVDI=(dIR-dR)/(dIR+dR)
          NDVI_FreshL_DryAt(montoNum,SNN) = NVDI;
    end
    row1 ={SNR,mean(NDVI_FreshL_DryAt(:,SNN)),std(NDVI_FreshL_DryAt(:,SNN)),UncertainityNDVITypeA(std(NDVI_FreshL_DryAt(:,SNN)))} ;
    dataTable= [dataTable;row1];
    SNR= SNR-10;  % consider for SNR = 60, 50, 40, 30
end

writetable(dataTable,excelFileName); 

  
