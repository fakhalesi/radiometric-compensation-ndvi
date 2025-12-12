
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


%%%%%%%% Plot Solar Irradiation Affected by Atmospher Conditions

SHumidARed = curveSolarRed(xRTotal).*curveAtmospherHumidRed(xRTotal);
SDrydARed= curveSolarRed(xRTotal).*curveAtmospherDryRed(xRTotal);

SHumidANIR=curveSolarNIR(xNIRTotal).*curveAtmospherHumidNIR(xNIRTotal);
SDryANIR=curveSolarNIR(xNIRTotal).*curveAtmospherDryNIR(xNIRTotal);

ShowPlotSolarAtmospher_R_NIR(xRTotal,xNIRTotal,SDrydARed,SHumidARed,SDryANIR,SHumidANIR);

%%%%%%%% Plot Vegetation Reflection by Solar Irradiation Affected by Atmospher Conditions

SHumidAFreshLRed = curveSolarRed(xRTotal).*curveAtmospherHumidRed(xRTotal).*curveFreshLeafRed(xRTotal);
SHumidADryLRed = curveSolarRed(xRTotal).*curveAtmospherHumidRed(xRTotal).*curveDryLeafRed(xRTotal);
SDrydAFreshLRed= curveSolarRed(xRTotal).*curveAtmospherDryRed(xRTotal).*curveFreshLeafRed(xRTotal);
SDrydADryLRed= curveSolarRed(xRTotal).*curveAtmospherDryRed(xRTotal).*curveDryLeafRed(xRTotal);

SHumidAFreshLNIR=curveSolarNIR(xNIRTotal).*curveAtmospherHumidNIR(xNIRTotal).*curveFreshLeafNIR(xNIRTotal);
SHumidADryLNIR=curveSolarNIR(xNIRTotal).*curveAtmospherHumidNIR(xNIRTotal).*curveDryLeafNIR(xNIRTotal);
SDryAFreshLNIR=curveSolarNIR(xNIRTotal).*curveAtmospherDryNIR(xNIRTotal).*curveFreshLeafNIR(xNIRTotal);
SDryADryLNIR=curveSolarNIR(xNIRTotal).*curveAtmospherDryNIR(xNIRTotal).*curveDryLeafNIR(xNIRTotal);


ShowPlotSolarAtmospherLeaf_R_NIR(xRTotal,xNIRTotal,SDrydADryLRed,SDrydAFreshLRed,SHumidADryLRed,SHumidAFreshLRed,SDryADryLNIR,SDryAFreshLNIR,SHumidADryLNIR,SHumidAFreshLNIR)

close all
%%%%%%%% Define Methods

%EnergyRadiation=@(x,y)(polyarea(x,y));
EnergyRadiation = @(x,y)(trapz(x,y));

%%%%%%% Evaluate Maximum Energy

xSolarR=linspace((cameraWRed-RedBandwidth),(cameraWRed+RedBandwidth),NumSamples);
xSolarNIR=linspace((cameraWNIR-NIRBandwidth),(cameraWNIR+NIRBandwidth),NumSamples);

AreaEnergyRed = EnergyRadiation(xSolarR,curveSolarRed(xSolarR));
AreaEnergyNIR = EnergyRadiation(xSolarNIR,curveSolarNIR(xSolarNIR));
MaximumEnergy= max(AreaEnergyRed,AreaEnergyNIR);

%%%%%%% Evaluate NDVI And Its Uncertanity Type A By Monto Carlo Analaysis
    
[m1energySHumidAFLR,m1dgHumidAFreshLR,m1snrHumidAFreshLR,m1qHumidAFreshLR,m1energySHumidADLR,m1dgHumidADryLR,m1snrHumidADryLR,m1qHumidADryLR,m1energySDryAFLR,m1dgDryAFreshLR,m1snrDryAFreshLR,m1qDryAFreshLR,m1energySDryADLR,m1dgDryADryLR,m1snrDryADryLR,m1qDryADryLR,m1energySHumidAFLNIR,m1dgHumidAFreshLNIR,m1snrHumidAFreshLNIR,m1qHumidAFreshLNIR,m1energySHumidADLNIR,m1dgHumidADryLNIR,m1snrHumidADryLNIR,m1qHumidADryLNIR,m1energySDryAFLNIR,m1dgDryAFreshLNIR,m1snrDryAFreshLNIR,m1qDryAFreshLNIR,m1energySDryADLNIR,m1dgDryADryLNIR,m1snrDryADryLNIR,m1qDryADryLNIR]  = NDVI_vs_Atmospher(NumTrial,NumSamples,NumQuantizationBins,SNR,RedBandwidth,NIRBandwidth,MaximumEnergy,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR,curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR);
[m2energySHumidAFLR,m2dgHumidAFreshLR,m2energySHumidADLR,m2dgHumidADryLR,m2energySDryAFLR,m2dgDryAFreshLR,m2energySDryADLR,m2dgDryADryLR,m2energySHumidAFLNIR,m2dgHumidAFreshLNIR,m2energySHumidADLNIR,m2dgHumidADryLNIR,m2energySDryAFLNIR,m2dgDryAFreshLNIR,m2energySDryADLNIR,m2dgDryADryLNIR]=NDVI_vs_NominalWavelength(NumTrial,NumSamples,NumQuantizationBins,SNR,RedBandwidth,NIRBandwidth,MaximumEnergy,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR,curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR);
[m3energySMixedADLR,m3dgMixADryLR,m3energySMixedADLNIR,m3dgMixADryLNIR,m3energySMixedAFLR,m3dgMixAFreshLR,m3energySMixedAFLNIR,m3dgMixAFreshLNIR]=NDVI_vs_AtmospherNominalWavelengthModify(NumTrial,NumSamples,NumQuantizationBins,SNR,RedBandwidth,NIRBandwidth,MaximumEnergy,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR,curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR);




