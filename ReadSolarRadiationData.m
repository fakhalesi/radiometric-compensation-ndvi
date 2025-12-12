function [wR,wNIR,yR,yNIR,fitresultSR,fitresultSNIR,MaximumSolarSdRed,MaximumSolarSdNIR] = ReadSolarRadiationData() 

fontSize_axis= 10;
title_axis= 12;
mkdir '.\Results\IMG\Solar'
outputImage ='./Results/IMG/Solar/';

selectStartRed=1573; % Rang Red 500-800
selectEndRed=1768; 
selectStartNIR=1726; %Rang Near Infrared  700-1000
selectEndNIR=1831;

rowStart=1;
rowEnd=2104;
filePattern = fullfile('.\Inputs','solarcurrent.csv'); 
A=importdata(filePattern); % Read Data
wavelength=A.data(rowStart:rowEnd,1);  % Read Wavelengths
solar_radiation=A.data(rowStart:rowEnd,4);  % Read Solar Irradiation
instrumentUncertanity= A.data(rowStart:rowEnd,5); % Read Instrument Uncertanity
measurmentUncertanity= A.data(rowStart:rowEnd,6); % Read Measurment Uncertanity

yR=solar_radiation(selectStartRed:selectEndRed,:); % select Solar Irradiation in Red Band 
yNIR=solar_radiation(selectStartNIR:selectEndNIR,:); % select Solar Irradiation in Near Infrared Band 


instrumentUncertanityRed=instrumentUncertanity(selectStartRed:selectEndRed,:); %Select Instrument Uncertanity in Red Band
measurmentUncertanityRed=measurmentUncertanity(selectStartRed:selectEndRed,:); % Select Measurment Uncertanity in Red Band

MaximumSolarSdRed=max(max(instrumentUncertanityRed),max(measurmentUncertanityRed));

instrumentUncertanityNIR=instrumentUncertanity(selectStartNIR:selectEndNIR,:); %Select Instrument Uncertanity in Red Band
measurmentUncertanityNIR=measurmentUncertanity(selectStartNIR:selectEndNIR,:); % Select Measurment Uncertanity in Red Band

MaximumSolarSdNIR=max(max(instrumentUncertanityNIR),max(measurmentUncertanityNIR));

wR = wavelength(selectStartRed:selectEndRed,:); % select Red Wavelength 
wNIR = wavelength(selectStartNIR:selectEndNIR,:);  % select Near Infrared Red Wavelength 


% Set up fittype and options and it model to data Red
%ftR = fittype( 'poly2' );
ftR = fittype( 'linearinterp' );
[xDataSR, yDataSR] = prepareCurveData(wR,yR);
[fitresultSR, gofSR] = fit( xDataSR, yDataSR, ftR );


%% Test
%curveSolarRed = @(xR)(fitresultSR(xR)+MaximumSolarSdRed*randn(length(xR),1));
%xR=600:700;

%curveSolarRedtest= curveSolarRed(xR);

%%%%%

disp('-----------------RMSE of Solar Radiation---------------------')
fprintf('Red Band: %d \n',gofSR.rmse);

% Set up fittype and options and it model to data Near Infrared
%ftNI = fittype( 'poly2' );
ftNI = fittype( 'linearinterp' );
[xDataSNIR, yDataSNIR] = prepareCurveData(wNIR,yNIR);
[fitresultSNIR, gofSNIR] = fit( xDataSNIR, yDataSNIR, ftNI );

fprintf('Near Infrared Band: %d \n',gofSNIR.rmse);

%%%%%%%%%%%%%%% Figures %%%%%%%%%%%%%%%
figure('Name','Solar Irradiation') 

%%%%%%%Show Whole Solar Irradiation 
plot(wavelength,solar_radiation,'b','LineWidth',1.5);
grid on
set(gca,'FontName','Times','fontsize',fontSize_axis)  
%legend({'Dry Vegetation','Fresh Vegetation'},'Interpreter','latex',...
  %  'Location','northwest')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Solar \ Irradiance \ [W \slash m^2 \slash  nm] $','Interpreter','latex','FontSize',title_axis,'FontName','Time')
%ylabel('$\rho(\lambda) $','Interpreter','latex','FontSize',title_axis,'FontName','Time')
%Save the plot file in a jpeg format
print(string(strcat({outputImage},'SolarIrradiance.jpg')),'-djpeg');
savefig(string(strcat({outputImage},'SolarIrradiance.fig')));
%%%%%%%Show Whole Solar Irradiation In Red Band
figure('Name','Solar Irradiance Red Band')
plot(wR,yR,'r','LineWidth',2);
grid on
set(gca,'FontName','Times','fontsize',fontSize_axis)  
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Solar \ Irradiance \ [W \slash m^2 \slash  nm] $','Interpreter','latex','FontSize',title_axis,'FontName','Time')
%ylabel('$\rho(\lambda) $','Interpreter','latex','FontSize',title_axis,'FontName','Time')
%Save the plot file in a jpeg format
print(string(strcat({outputImage},'SolarIrradianceRed.jpg')),'-djpeg');
savefig(string(strcat({outputImage},'SolarIrradianceRed.fig')));
%%%%%%%%Show Whole Solar Irradiation In Near Infrared Band
figure('Name','Solar Irradiance Near Infrared Band')
plot(wNIR,yNIR,'m','LineWidth',2);
grid on
set(gca,'FontName','Times','fontsize',fontSize_axis)  
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Solar \ Irradiance \ [W \slash m^2 \slash  nm] $','Interpreter','latex','FontSize',title_axis,'FontName','Time')
%ylabel('$\rho(\lambda) $','Interpreter','latex','FontSize',title_axis,'FontName','Time')
%Save the plot file in a jpeg format
print(string(strcat({outputImage},'SolarIrradianceNIR.jpg')),'-djpeg');
savefig(string(strcat({outputImage},'SolarIrradianceNIR.fig')));

