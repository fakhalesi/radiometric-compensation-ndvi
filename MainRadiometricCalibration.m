
close all


halfCameraBandwidth=10;

cameraWRed = 650;  % DJI p4 multispectral camera nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % DJI p4 multispectral camera nominal wavelenght Red Band is +-16

cameraWNIR = 840;  % DJI p4 multispectral camera nominal wavelenght Near Infrared is 840  
cameraWNIRVariation = 26;  % DJI p4 multispectral camera nominal wavelenght Near Infrared Band is +-26   

coverageFactor=3;
NumSamples=20;
NumTrial=100;
SNR=0;


[wSRed,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR]= ReadSolarRadiationData();
[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR] = ReadAtmosphericTransmission();

%[eyDR, eyDN, eyFR, eyFN, curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR] = MDPI_ReadData(0); % Read Data 



%solarAtLeaf = curveSolarRed(wSRed).*curveAtmospherHumidRed(wSRed).*curveFreshLeafRed(wSRed);


[curveCallibration,curveCallibrationRed,curveCallibrationNIR ]=ErasmusRadiometricCalibration();
solarCallibrationCurveRed=curveSolarRed(wSRed).*curveCallibration(wSRed);
solarCallibrationCurveHumidRed =solarCallibrationCurveRed.*curveAtmospherHumidRed(wSRed);

[solarCalRed]= EnergyCurve(wSRed, solarCallibrationCurveRed);

[solarCalHumidRed]= EnergyCurve(wSRed, solarCallibrationCurveHumidRed);


