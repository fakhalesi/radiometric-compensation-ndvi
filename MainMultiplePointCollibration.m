
function [xDataDR,xDataHR,xDataDNIR,xDataHNIR,curveReflectionDRed,curveReflectionHRed,curveReflectionDNIR,curveReflectionHNIR]= MainMultiplePointCollibration(maximumEnergyRed, maximumEnergyNIR,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR)

close all

outputImage='.\Results\';

halfCameraBandwidth=10;

cameraWRed = 650;  % DJI p4 multispectral camera nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % DJI p4 multispectral camera nominal wavelenght Red Band is +-16

cameraWNIR = 840;  % DJI p4 multispectral camera nominal wavelenght Near Infrared is 840  
cameraWNIRVariation = 26;  % DJI p4 multispectral camera nominal wavelenght Near Infrared Band is +-26   

coverageFactor=3;
NumSamples=20;
NumTrial=100;
SNR=0;


%[wSR,wSNIR,yR,yNIR,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR]= ReadSolarRadiationData();
%[curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR] = ReadAtmosphericTransmission();

%[maximumEnergyRed, maximumEnergyNIR]= FindMaxEnergyR_NIR(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR);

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
% C1: Wavelengh, C2:5%, C3:10%, C4:18%, C5:50%, C6:80%, C7:94%

[xR,xNIR,centerWRList,centerWNIRList] = FixedNominalWavelength(cameraWRed,cameraWNIR,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList);
for index = 2:7

[curveCLReflectionRed,curveCLReflectionNIR ]= RadiometricCalibrationFromExcel(index);

%%%%%%%%%  RED
solarCallibrationCurveRed=curveSolarRed(xR).*curveCLReflectionRed(xR);

solarCallibrationCurveHumidRed =curveAtmospherHumidRed(xR).*solarCallibrationCurveRed;
solarCallibrationCurveDryRed =curveAtmospherDryRed(xR).*solarCallibrationCurveRed;

[EsolarCalRed]= EnergyCurve(xR, solarCallibrationCurveRed);
energySolarCalinRedList(length(energySolarCalinRedList)+1)=EsolarCalRed;

[EsolarCalHumidRed]= EnergyCurve(xR, solarCallibrationCurveHumidRed);
[digitalHumidRed,quantized,error]= Quantization_Data(EsolarCalHumidRed,maximumEnergyRed,0);
digitalHumidRedList(length(digitalHumidRedList)+1)=digitalHumidRed;

[EsolarCalDryRed]= EnergyCurve(xR, solarCallibrationCurveDryRed);
[digitalDryRed,quantized,error]= Quantization_Data(EsolarCalDryRed,maximumEnergyRed,0);
digitalDryRedList(length(digitalDryRedList)+1)=digitalDryRed;

%%%%%%%%%  NIR

solarCallibrationCurveNIR=curveSolarNIR(xNIR).*curveCLReflectionNIR(xNIR);

solarCallibrationCurveHumidNIR =curveAtmospherHumidNIR(xNIR).*solarCallibrationCurveNIR;
solarCallibrationCurveDryNIR =curveAtmospherDryNIR(xNIR).*solarCallibrationCurveNIR;

[EsolarCalNIR]= EnergyCurve(xNIR, solarCallibrationCurveNIR);
energySolarCalinNIRList(length(energySolarCalinNIRList)+1)=EsolarCalNIR;

[EsolarCalHumidNIR]= EnergyCurve(xNIR, solarCallibrationCurveHumidNIR);
[digitalHumidNIR,quantized,error]= Quantization_Data(EsolarCalHumidNIR,maximumEnergyNIR,0);
digitalHumidNIRList(length(digitalHumidNIRList)+1)=digitalHumidNIR;

[EsolarCalDryNIR]= EnergyCurve(xNIR, solarCallibrationCurveDryNIR);
[digitalDryNIR,quantized,error]= Quantization_Data(EsolarCalDryNIR,maximumEnergyNIR,0);
digitalDryNIRList(length(digitalDryNIRList)+1)=digitalDryNIR;

end


% Show Red 

% C1: Wavelengh, C2:5%, C3:10%, C4:18%, C5:50%, C6:80%, C7:94%
%x = {'5%', '10%', '18%', '50%', '80%','94%'};

% Create numeric indices for the x-axis
%x_numeric = 1:length(x);

%% Create plot Humid Red
figure('Name','Humid Atmospher Red');
scatter(energySolarCalinRedList, digitalHumidRedList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Humid Atmospher Red');

%% Create plot Dry Red
figure('Name','Dry Atmospher Red');
scatter(energySolarCalinRedList, digitalDryRedList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Dry Atmospher Red');

%% Create plot Humid NIR
figure('Name','Humid Atmospher NIR');
scatter(energySolarCalinNIRList, digitalHumidNIRList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Humid Atmospher NIR');

%% Create plot Dry NIR
figure('Name','Dry Atmospher NIR');
scatter(energySolarCalinNIRList, digitalDryNIRList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Dry Atmospher NIR');

%%%%%% Fit the curve to the points



ftR = fittype( 'linearinterp' );

[xDataHR, yDataHR] = prepareCurveData(energySolarCalinRedList, digitalHumidRedList);
[curveReflectionHRed, gofSHR] = fit( xDataHR, yDataHR, ftR );

[xDataDR, yDataDR] = prepareCurveData(energySolarCalinRedList, digitalDryRedList);
[curveReflectionDRed, gofSDR] = fit( xDataDR, yDataDR, ftR );


[xDataHNIR, yDataHNIR] = prepareCurveData(energySolarCalinNIRList, digitalHumidNIRList);
[curveReflectionHNIR, gofSHNIR] = fit( xDataHNIR, yDataHNIR, ftR );

[xDataDNIR, yDataDNIR] = prepareCurveData(energySolarCalinNIRList, digitalDryNIRList);
[curveReflectionDNIR, gofSDNIR] = fit( xDataDNIR, yDataDNIR, ftR );



figure('Name','Solar Atmospher Callibartion Red Band')

plot(xDataDR,curveReflectionDRed(xDataDR),'r','LineWidth',2)
hold on
plot(xDataHR,curveReflectionHRed(xDataHR),'g','LineWidth',2)
hold off
grid on
%set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Dry Atmosphere','Humid Atmosphere'},'Interpreter','latex',...
    'Location','northeast')
xlabel('Energy Sheet Reflection (Without ATM)');
ylabel('Quantized Energy By Camera');
%Save the plot file in a jpeg format
print(string(strcat({outputImage},'SolarAtmospherCLAffected_R.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'SolarAtmospherCLAffected_R.fig')));


figure('Name','Solar Atmospher Callibartion NIR Band')

plot(xDataDNIR,curveReflectionDNIR(xDataDNIR),'r','LineWidth',2)
hold on
plot(xDataHNIR,curveReflectionHNIR(xDataHNIR),'g','LineWidth',2)
hold off
grid on
%set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Dry Atmosphere','Humid Atmosphere'},'Interpreter','latex',...
    'Location','northeast')
xlabel('Energy Sheet Reflection (Without ATM)');
ylabel('Quantized Energy By Camera');
%Save the plot file in a jpeg format
print(string(strcat({outputImage},'SolarAtmospherCLAffected_NIR.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'SolarAtmospherCLAffected_NIR.fig')));