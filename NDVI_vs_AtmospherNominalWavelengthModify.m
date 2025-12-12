function [energySMixedADLR,dgMixADryLR,energySMixedADLNIR,dgMixADryLNIR,energySMixedAFLR,dgMixAFreshLR,energySMixedAFLNIR,dgMixAFreshLNIR]  = NDVI_vs_AtmospherNominalWavelengthModify(NumTrial,NumSamples,QuantizationBins,SNR,RedBandwidth,NIRBandwidth,MaximumEnergy,curveSolarRedIn,curveSolarNIRIn,MaximumSolarSdRed,MaximumSolarSdNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR,curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR)

%energySMixedADLR,dgMixADryLR,errorMixADryLR,energySMixedADLNIR,dgMixADryLNIR,errorMixADryLNIR,energySMixedAFLR,dgMixAFreshLR,errorMixAFreshLR,energySMixedAFLNIR,dgMixAFreshLNIR,errorMixAFreshLNIR
%energySMixedADLR,dgMixADryLR,energySMixedADLNIR,dgMixADryLNIR,energySMixedAFLR,dgMixAFreshLR,energySMixedAFLNIR,dgMixAFreshLNIR

fontSize_axis= 10;
title_axis= 12;

NumBins=QuantizationBins;

mkdir '.\Results\NDVIvsAtmospherNominalwavelength'
mkdir '.\Results\NDVIvsAtmospherNominalwavelength'

outputImage ='./Results/NDVIvsAtmospherNominalwavelength/';
excelFileName = './Results/NDVIvsAtmospherNominalwavelength/NDVIvsAtmospherNominalwavelength.xlsx'; 
 
%Define the header of table 1x3 cell
dataTable = table();    
header={'Name','AverageNDVI','StandardDeviationNDVI','UncertanityNDVI'}; 
dataTable= [dataTable; header];

CoverageFactor = 3;

cameraWRed = 650;  % DJI p4 multispectral camera nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % DJI p4 multispectral camera nominal wavelenght Red Band is +-16

cameraWNIR = 840;  % DJI p4 multispectral camera nominal wavelenght Near Infrared is 840  
cameraWNIRVariation = 26;  % DJI p4 multispectral camera nominal wavelenght Near Infrared Band is +-26   

halfTrial=NumTrial/2;
halfSamples =NumSamples/2;
%%%%%%%% Define Methods

%EnergyRadiation=@(x,y)(polyarea(x,y));
EnergyRadiation = @(x,y)(trapz(x,y));

%NDVI = (N-R)/(N+R) 
Fndvi =@(n,r)((n-r)./(n+r));

UncertainityNDVITypeA = @(sd)(CoverageFactor*(sd/sqrt(NumTrial)));

ChiSquar =@(data)(data);
%ChiSquar =@(data)(chi2gof(data,'Alpha',0.05));
%ChiSquar =@(data)(chi2gof(data,'cdf',{@normcdf,mean(data),std(data)}));

MeanTest=@(humidAir,dryAir)(ttest(humidAir,dryAir,'alpha',0.01));

%Add standard derviation of solar irradiance into its curve 
curveSolarRed = @(xR)(curveSolarRedIn(xR)+MaximumSolarSdRed*randn(length(xR),1));
curveSolarNIR = @(xNIR)(curveSolarNIRIn(xNIR)+MaximumSolarSdNIR*randn(length(xNIR),1));


%%%%%%%%%%%% Energy R,NIR 

energySHumidAFLR= [];
energySHumidADLR= [];


energySDryAFLR= [];
energySDryADLR= [];

energySHumidAFLNIR= [];
energySHumidADLNIR= [];

energySDryAFLNIR= [];
energySDryADLNIR= [];

%%%% This loop is considered for Monto Carlo Analysis for first Half Data
for sensivity = 1:halfTrial

centralNominalWRed = cameraWRed + cameraWRedVariation*randn(1,1); 
centralNominalWNIR = cameraWNIR + cameraWNIRVariation*randn(1,1);

xR = linspace((centralNominalWRed-RedBandwidth), (centralNominalWRed+RedBandwidth),halfSamples);
xNIR = linspace((centralNominalWNIR-NIRBandwidth),(centralNominalWNIR+NIRBandwidth),halfSamples);

%%%%%%%% Red Band, Humid/Dry Atmospher,  Fresh/Dry leaf Energy Evaluation 

solarHumidAtmospherFreshLeafRed = curveSolarRed(xR).*curveAtmospherHumidRed(xR).*curveFreshLeafRed(xR);
energySHumidAFLR(length(energySHumidAFLR)+1) = EnergyRadiation(xR',solarHumidAtmospherFreshLeafRed);

solarHumidAtmospherDryLeafRed = curveSolarRed(xR).*curveAtmospherHumidRed(xR).*curveDryLeafRed(xR);
energySHumidADLR(length(energySHumidADLR)+1) = EnergyRadiation(xR',solarHumidAtmospherDryLeafRed);

solarDryAtmospherFreshLeafRed = curveSolarRed(xR).*curveAtmospherDryRed(xR).*curveFreshLeafRed(xR);
energySDryAFLR(length(energySDryAFLR)+1) = EnergyRadiation(xR',solarDryAtmospherFreshLeafRed);

solarDryAtmospherDryLeafRed = curveSolarRed(xR).*curveAtmospherDryRed(xR).*curveDryLeafRed(xR);
energySDryADLR(length(energySDryADLR)+1) = EnergyRadiation(xR',solarDryAtmospherDryLeafRed);

%%%%%%%% NIR Band, Humid/Dry Atmospher,  Fresh/Dry leaf Energy Evaluation 

solarHumidAtmospherFreshLeafNIR = curveSolarNIR(xNIR).*curveAtmospherHumidNIR(xNIR).*curveFreshLeafNIR(xNIR);
energySHumidAFLNIR(length(energySHumidAFLNIR)+1) = EnergyRadiation(xNIR',solarHumidAtmospherFreshLeafNIR);

solarHumidAtmospherDryLeafNIR = curveSolarNIR(xNIR).*curveAtmospherHumidNIR(xNIR).*curveDryLeafNIR(xNIR);
energySHumidADLNIR(length(energySHumidADLNIR)+1) = EnergyRadiation(xNIR',solarHumidAtmospherDryLeafNIR);

solarDryAtmospherFreshLeafNIR = curveSolarNIR(xNIR).*curveAtmospherDryNIR(xNIR).*curveFreshLeafNIR(xNIR);
energySDryAFLNIR(length(energySDryAFLNIR)+1) = EnergyRadiation(xNIR',solarDryAtmospherFreshLeafNIR);

solarDryAtmospherDryLeafNIR = curveSolarNIR(xNIR).*curveAtmospherDryNIR(xNIR).*curveDryLeafNIR(xNIR);
energySDryADLNIR(length(energySDryADLNIR)+1) = EnergyRadiation(xNIR',solarDryAtmospherDryLeafNIR);

end
%%%% This loop is considered for Monto Carlo Analysis for Second Half Data

for sensivity = 1:halfTrial

centralNominalWRed = cameraWRed + cameraWRedVariation*randn(1,1); 
centralNominalWNIR = cameraWNIR + cameraWNIRVariation*randn(1,1);

xR = linspace((centralNominalWRed-RedBandwidth), (centralNominalWRed+RedBandwidth),halfSamples);
xNIR = linspace((centralNominalWNIR-NIRBandwidth),(centralNominalWNIR+NIRBandwidth),halfSamples);

%%%%%%%% Red Band, Humid/Dry Atmospher,  Fresh/Dry leaf Energy Evaluation 

solarHumidAtmospherFreshLeafRed = curveSolarRed(xR).*curveAtmospherHumidRed(xR).*curveFreshLeafRed(xR);
energySHumidAFLR(length(energySHumidAFLR)+1) = EnergyRadiation(xR',solarHumidAtmospherFreshLeafRed);

solarHumidAtmospherDryLeafRed = curveSolarRed(xR).*curveAtmospherHumidRed(xR).*curveDryLeafRed(xR);
energySHumidADLR(length(energySHumidADLR)+1) = EnergyRadiation(xR',solarHumidAtmospherDryLeafRed);

solarDryAtmospherFreshLeafRed = curveSolarRed(xR).*curveAtmospherDryRed(xR).*curveFreshLeafRed(xR);
energySDryAFLR(length(energySDryAFLR)+1) = EnergyRadiation(xR',solarDryAtmospherFreshLeafRed);

solarDryAtmospherDryLeafRed = curveSolarRed(xR).*curveAtmospherDryRed(xR).*curveDryLeafRed(xR);
energySDryADLR(length(energySDryADLR)+1) = EnergyRadiation(xR',solarDryAtmospherDryLeafRed);

%%%%%%%% NIR Band, Humid/Dry Atmospher,  Fresh/Dry leaf Energy Evaluation 

solarHumidAtmospherFreshLeafNIR = curveSolarNIR(xNIR).*curveAtmospherHumidNIR(xNIR).*curveFreshLeafNIR(xNIR);
energySHumidAFLNIR(length(energySHumidAFLNIR)+1) = EnergyRadiation(xNIR',solarHumidAtmospherFreshLeafNIR);

solarHumidAtmospherDryLeafNIR = curveSolarNIR(xNIR).*curveAtmospherHumidNIR(xNIR).*curveDryLeafNIR(xNIR);
energySHumidADLNIR(length(energySHumidADLNIR)+1) = EnergyRadiation(xNIR',solarHumidAtmospherDryLeafNIR);

solarDryAtmospherFreshLeafNIR = curveSolarNIR(xNIR).*curveAtmospherDryNIR(xNIR).*curveFreshLeafNIR(xNIR);
energySDryAFLNIR(length(energySDryAFLNIR)+1) = EnergyRadiation(xNIR',solarDryAtmospherFreshLeafNIR);

solarDryAtmospherDryLeafNIR = curveSolarNIR(xNIR).*curveAtmospherDryNIR(xNIR).*curveDryLeafNIR(xNIR);
energySDryADLNIR(length(energySDryADLNIR)+1) = EnergyRadiation(xNIR',solarDryAtmospherDryLeafNIR);

end


energySMixedAFLR= [energySHumidAFLR,energySDryAFLR];
energySMixedAFLNIR= [energySHumidAFLNIR,energySDryAFLNIR];

energySMixedADLR= [energySHumidADLR,energySDryADLR];
energySMixedADLNIR= [energySHumidADLNIR,energySDryADLNIR];

%%%%%%%% Convert Analog to Digital Each Bands Seperately
[dgMixADryLR,errorMixADryLR]= Quantization_Data_ErrorV3(energySMixedADLR,MaximumEnergy,SNR);
[dgMixADryLNIR,errorMixADryLNIR]= Quantization_Data_ErrorV3(energySMixedADLNIR,MaximumEnergy,SNR);

[dgMixAFreshLR,errorMixAFreshLR]= Quantization_Data_ErrorV3(energySMixedAFLR,MaximumEnergy,SNR);
[dgMixAFreshLNIR,errorMixAFreshLNIR]= Quantization_Data_ErrorV3(energySMixedAFLNIR,MaximumEnergy,SNR);


%%%%%%%% Evaluate NDVI 

%%% Before Quentization
BFndvidgMixAFreshL= Fndvi(energySMixedAFLNIR,energySMixedAFLR);
BFndvidgMixADryL = Fndvi(energySMixedADLNIR,energySMixedADLR);

%%%% Digital Data, Quentization
FndvidgMixAFreshL= Fndvi(dgMixAFreshLNIR,dgMixAFreshLR);
FndvidgMixADryL = Fndvi(dgMixADryLNIR,dgMixADryLR);


%%%%%%%% Generate Data For Saving On Table 

row0 = {' ',' ',' ',' '} ;

%row5 ={'MixAirFreshLeaf',mean(FndvidgMixAFreshL),std(FndvidgMixAFreshL),chiTestFndvidgMixAFreshL,'-'} ;
row5 ={'EnergyMixAirFreshLeaf',mean(BFndvidgMixAFreshL),std(BFndvidgMixAFreshL),UncertainityNDVITypeA(std(BFndvidgMixAFreshL))} ;
dataTable= [dataTable;row5];
row15 ={'DigitalMixAirFreshLeaf',mean(FndvidgMixAFreshL),std(FndvidgMixAFreshL),UncertainityNDVITypeA(std(FndvidgMixAFreshL))} ;
dataTable= [dataTable;row15];

dataTable= [dataTable;row0];

%row6 ={'MixAirDryLeaf',mean(FndvidgMixADryL),std(FndvidgMixADryL),chiTestFndvidgMixADryL,'-'} ;
row6 ={'EnergyMixAirDryLeaf',mean(BFndvidgMixADryL),std(BFndvidgMixADryL),UncertainityNDVITypeA(std(BFndvidgMixADryL))} ;
dataTable= [dataTable;row6];
row16 ={'DigitalMixAirDryLeaf',mean(FndvidgMixADryL),std(FndvidgMixADryL),UncertainityNDVITypeA(std(FndvidgMixADryL))} ;
dataTable= [dataTable;row16];

dataTable= [dataTable;row0];
%%%%%%%% Generate Histogram Graph

name1='NDVI_Mixed_Air_Fresh_Dry_Leaf';
figure ('Name',name1)
histogramMixAFreshL = histogram(FndvidgMixAFreshL,NumBins,'FaceColor',"#50F");
hold on 
histogramMixADryL = histogram(FndvidgMixADryL,NumBins,'FaceColor',"#A0F");
hold off

set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Mixed Air Fresh Leaf','Mixed Air Dry Leaf'},'Interpreter','latex',...
    'Location','northwest')
xlabel('$NDVI$','Interpreter','latex','FontSize',title_axis,'FontName','Time')

print(strcat(outputImage,name1,'.jpg'),'-djpeg')


%%%%%%%% Save table into the excel file
writetable(dataTable,excelFileName); 


