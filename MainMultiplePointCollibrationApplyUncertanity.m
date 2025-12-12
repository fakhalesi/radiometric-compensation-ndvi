
%function [xDataDR,xDataHR,xDataDNIR,xDataHNIR,curveReflectionDRed,curveReflectionHRed,curveReflectionDNIR,curveReflectionHNIR]= MainMultiplePointCollibration(maximumEnergyRed, maximumEnergyNIR,curveSolarRed,curveSolarNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR)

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

%{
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
%}
%%


for index = 2:8   
SNR=40;

 while SNR<=60
    %%% Select 10 sample leave from Dataset
 for j= 1:35     
     %%%%%%%%%%%% Wavelength Rang    
 [xR,xNIR,centerWRList,centerWNIRList] = VariationNominalWavelength(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList);
 [curveSolarRed,curveSolarNIR] = ApplyStdToSolar(curveSolarRed,MaximumSolarStdRed,curveSolarNIR,MaximumSolarStdNIR);   
 [curveCLReflectionRed,curveCLReflectionNIR ]= Test_RadiometricCalibrationFromExcel(index);

 %%%%%%%%%  RED
 solarCallibrationCurveRed=curveSolarRed(xR).*curveCLReflectionRed(xR);
 solarCallibrationCurveHumidRed =curveAtmospherHumidRed(xR).*solarCallibrationCurveRed;
 solarCallibrationCurveDryRed =curveAtmospherDryRed(xR).*solarCallibrationCurveRed;

 [EsolarCalRed]= EnergyCurve(xR, solarCallibrationCurveRed);
uEnergySolarCalinRedList(length(uEnergySolarCalinRedList)+1)=EsolarCalRed;

[EsolarCalHumidRed]= EnergyCurve(xR, solarCallibrationCurveHumidRed);
[digitalHumidRed,quantized,error]= Quantization_Data(EsolarCalHumidRed,maximumEnergyRed,SNR);
uDigitalHumidRedList(length(uDigitalHumidRedList)+1)=digitalHumidRed;

[EsolarCalDryRed]= EnergyCurve(xR, solarCallibrationCurveDryRed);
[digitalDryRed,quantized,error]= Quantization_Data(EsolarCalDryRed,maximumEnergyRed,SNR);
uDigitalDryRedList(length(uDigitalDryRedList)+1)=digitalDryRed;

%%%%%%%%%  NIR

solarCallibrationCurveNIR=curveSolarNIR(xNIR).*curveCLReflectionNIR(xNIR);

solarCallibrationCurveHumidNIR =curveAtmospherHumidNIR(xNIR).*solarCallibrationCurveNIR;
solarCallibrationCurveDryNIR =curveAtmospherDryNIR(xNIR).*solarCallibrationCurveNIR;

[EsolarCalNIR]= EnergyCurve(xNIR, solarCallibrationCurveNIR);
uEnergySolarCalinNIRList(length(uEnergySolarCalinNIRList)+1)=EsolarCalNIR;

[EsolarCalHumidNIR]= EnergyCurve(xNIR, solarCallibrationCurveHumidNIR);
[digitalHumidNIR,quantized,error]= Quantization_Data(EsolarCalHumidNIR,maximumEnergyNIR,SNR);
uDigitalHumidNIRList(length(uDigitalHumidNIRList)+1)=digitalHumidNIR;

[EsolarCalDryNIR]= EnergyCurve(xNIR, solarCallibrationCurveDryNIR);
[digitalDryNIR,quantized,error]= Quantization_Data(EsolarCalDryNIR,maximumEnergyNIR,SNR);
uDigitalDryNIRList(length(uDigitalDryNIRList)+1)=digitalDryNIR;

    end      
    SNR=SNR+10;
end
end





%%
% Show Red 

% C1: Wavelengh, C2:5%, C3:10%, C4:18%, C5:50%, C6:80%, C7:94%
%x = {'5%', '10%', '18%', '50%', '80%','94%'};

% Create numeric indices for the x-axis
%x_numeric = 1:length(x);

%% Create plot Humid Red
figure('Name','Humid Atmospher Red');
scatter(uEnergySolarCalinRedList, uDigitalHumidRedList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Humid Atmospher Red');

%% Create plot Dry Red
figure('Name','Dry Atmospher Red');
scatter(uEnergySolarCalinRedList, uDigitalDryRedList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Dry Atmospher Red');

%% Create plot Humid NIR
figure('Name','Humid Atmospher NIR');
scatter(uEnergySolarCalinNIRList, uDigitalHumidNIRList, 'filled');

% Set x-axis labels
%set(gca, 'XTick', x_numeric, 'XTickLabel', x);

% Label axes
xlabel('Sheet Reflection');
ylabel('Quantized Energy');
title('Humid Atmospher NIR');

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

%{

ftR = fittype( 'linearinterp' );

[xDataHR, yDataHR] = prepareCurveData(uEnergySolarCalinRedList, uDigitalHumidRedList);
[curveReflectionHRed, gofSHR] = fit( xDataHR, yDataHR, ftR );

[xDataDR, yDataDR] = prepareCurveData(uEnergySolarCalinRedList, uDigitalDryRedList);
[curveReflectionDRed, gofSDR] = fit( xDataDR, yDataDR, ftR );


[xDataHNIR, yDataHNIR] = prepareCurveData(uEnergySolarCalinNIRList, uDigitalHumidNIRList);
[curveReflectionHNIR, gofSHNIR] = fit( xDataHNIR, yDataHNIR, ftR );

[xDataDNIR, yDataDNIR] = prepareCurveData(uEnergySolarCalinNIRList, uDigitalDryNIRList);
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
%}