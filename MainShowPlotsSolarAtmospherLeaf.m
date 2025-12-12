
close all   

fontSize_axis= 10;
title_axis= 12;

mkdir 'Results'
mkdir '.\Results\IMG\AllAffected'

outputImage ='./Results/IMG/AllAffected/';


xRTotal=500:800;
xNIRTotal=700:1000;

[wSRed,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR]= ReadSolarRadiationData();

[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR ] = ReadAtmosphericTransmission();

[eyDR, eyDN, eyFR, eyFN, curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR] = MDPI_ReadData(0); % Read Leaf Data 


%%%%%%%% Plot Solar Irradiation Affected by Atmospher Conditions

SHumidARed = curveSolarRed(xRTotal).*curveAtmospherHumidRed(xRTotal);
SDrydARed= curveSolarRed(xRTotal).*curveAtmospherDryRed(xRTotal);

SHumidANIR=curveSolarNIR(xNIRTotal).*curveAtmospherHumidNIR(xNIRTotal);
SDryANIR=curveSolarNIR(xNIRTotal).*curveAtmospherDryNIR(xNIRTotal);

ShowPlotSolarAtmospher_R_NIR(outputImage,xRTotal,xNIRTotal,SDrydARed,SHumidARed,SDryANIR,SHumidANIR);

%%%%%%%% Plot Vegetation Reflection by Solar Irradiation Affected by Atmospher Conditions

SHumidAFreshLRed = curveSolarRed(xRTotal).*curveAtmospherHumidRed(xRTotal).*curveFreshLeafRed(xRTotal);
SHumidADryLRed = curveSolarRed(xRTotal).*curveAtmospherHumidRed(xRTotal).*curveDryLeafRed(xRTotal);
SDrydAFreshLRed= curveSolarRed(xRTotal).*curveAtmospherDryRed(xRTotal).*curveFreshLeafRed(xRTotal);
SDrydADryLRed= curveSolarRed(xRTotal).*curveAtmospherDryRed(xRTotal).*curveDryLeafRed(xRTotal);

SHumidAFreshLNIR=curveSolarNIR(xNIRTotal).*curveAtmospherHumidNIR(xNIRTotal).*curveFreshLeafNIR(xNIRTotal);
SHumidADryLNIR=curveSolarNIR(xNIRTotal).*curveAtmospherHumidNIR(xNIRTotal).*curveDryLeafNIR(xNIRTotal);
SDryAFreshLNIR=curveSolarNIR(xNIRTotal).*curveAtmospherDryNIR(xNIRTotal).*curveFreshLeafNIR(xNIRTotal);
SDryADryLNIR=curveSolarNIR(xNIRTotal).*curveAtmospherDryNIR(xNIRTotal).*curveDryLeafNIR(xNIRTotal);


ShowPlotSolarAtmospherLeaf_R_NIR(outputImage,xRTotal,xNIRTotal,SDrydADryLRed,SDrydAFreshLRed,SHumidADryLRed,SHumidAFreshLRed,SDryADryLNIR,SDryAFreshLNIR,SHumidADryLNIR,SHumidAFreshLNIR)

