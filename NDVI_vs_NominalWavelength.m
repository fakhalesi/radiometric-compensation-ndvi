function [energySHumidAFLR,dgHumidAFreshLR,energySHumidADLR,dgHumidADryLR,energySDryAFLR,dgDryAFreshLR,energySDryADLR,dgDryADryLR,energySHumidAFLNIR,dgHumidAFreshLNIR,energySHumidADLNIR,dgHumidADryLNIR,energySDryAFLNIR,dgDryAFreshLNIR,energySDryADLNIR,dgDryADryLNIR]= NDVI_vs_NominalWavelength(NumTrial,NumSamples,QuantizationBins,SNR,RedBandwidth,NIRBandwidth,MaximumEnergy,curveSolarRed,curveSolarNIR,MaximumSolarSdRed,MaximumSolarSdNIR,curveAtmospherHumidRed,curveAtmospherHumidNIR,curveAtmospherDryRed,curveAtmospherDryNIR,curveFreshLeafRed, curveDryLeafRed, curveFreshLeafNIR, curveDryLeafNIR)

%energySHumidAFLR,dgHumidAFreshLR,errorHumidAFreshLR,energySHumidADLR,dgHumidADryLR,errorHumidADryLR,energySDryAFLR,dgDryAFreshLR,errorDryAFreshLR,energySDryADLR,dgDryADryLR,errorDryADryLR,energySHumidAFLNIR,dgHumidAFreshLNIR,errorHumidAFreshLNIR,energySHumidADLNIR,dgHumidADryLNIR,errorHumidADryLNIR,energySDryAFLNIR,dgDryAFreshLNIR,errorDryAFreshLNIR,energySDryADLNIR,dgDryADryLNIR,errorDryADryLNIR
%energySHumidAFLR,dgHumidAFreshLR,energySHumidADLR,dgHumidADryLR,energySDryAFLR,dgDryAFreshLR,energySDryADLR,dgDryADryLR,energySHumidAFLNIR,dgHumidAFreshLNIR,energySHumidADLNIR,dgHumidADryLNIR,energySDryAFLNIR,dgDryAFreshLNIR,energySDryADLNIR,dgDryADryLNIR


fontSize_axis= 10;
title_axis= 12;

NumBins=QuantizationBins;

mkdir '.\Results\NDVIvsNominalWavelength'
mkdir '.\Results\NDVIvsNominalWavelength'

outputImage ='./Results/NDVIvsNominalWavelength/';
excelFileName = './Results/NDVIvsNominalWavelength/NDVIvsNominalWavelength.xlsx'; 
 
%Define the header of table 1x3 cell
dataTable = table();    
header={'Name','AverageNDVI','StandardDeviationNDVI','UncertanityNDVI'}; 
dataTable= [dataTable; header];

CoverageFactor = 3;

cameraWRed = 650;  % DJI p4 multispectral camera nominal wavelenght Red  is 650
cameraWRedVariation= 16;  % DJI p4 multispectral camera nominal wavelenght Red Band is +-16

cameraWNIR = 840;  % DJI p4 multispectral camera nominal wavelenght Near Infrared is 840  
cameraWNIRVariation = 26;  % DJI p4 multispectral camera nominal wavelenght Near Infrared Band is +-26   


%%%%%%%% Define Methods

EnergyRadiation = @(x,y)(trapz(x,y));

%NDVI = (N-R)/(N+R) 
Fndvi =@(n,r)((n-r)./(n+r));

UncertainityNDVITypeA = @(sd)(CoverageFactor*(sd/sqrt(NumTrial)));

ChiSquar =@(data)(data);
%ChiSquar =@(data)(chi2gof(data,'Alpha',0.05));
%ChiSquar =@(data)(chi2gof(data,'cdf',{@normcdf,mean(data),std(data)}));

MeanTest=@(humidAir,dryAir)(ttest(humidAir,dryAir,'alpha',0.01));

%Add standard derviation of solar irradiance into its curve 
curveSolarRed = @(xR)(curveSolarRed(xR)+MaximumSolarSdRed*randn(length(xR),1));
curveSolarNIR = @(xNIR)(curveSolarNIR(xNIR)+MaximumSolarSdNIR*randn(length(xNIR),1));

%%%%%%%%%%%% Energy R,NIR 
energySHumidAFLR= [];
energySHumidADLR= [];


energySDryAFLR= [];
energySDryADLR= [];

energySHumidAFLNIR= [];
energySHumidADLNIR= [];

energySDryAFLNIR= [];
energySDryADLNIR= [];

%%%% This loop is considered for Monto Carlo Analysis
for sensivity = 1:NumTrial

centralNominalWRed = cameraWRed + cameraWRedVariation*randn(1,1); 
centralNominalWNIR = cameraWNIR + cameraWNIRVariation*randn(1,1);

xR = linspace((centralNominalWRed-RedBandwidth), (centralNominalWRed+RedBandwidth),NumSamples);
xNIR = linspace((centralNominalWNIR-NIRBandwidth),(centralNominalWNIR+NIRBandwidth),NumSamples);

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


%%%%%%%% Convert Analog to Digital Each Bands Seperately

[dgHumidAFreshLR,errorHumidAFreshLR]= Quantization_Data_ErrorV3(energySHumidAFLR,MaximumEnergy,SNR);
[dgHumidADryLR,errorHumidADryLR]= Quantization_Data_ErrorV3(energySHumidADLR,MaximumEnergy,SNR);

[dgDryAFreshLR,errorDryAFreshLR]= Quantization_Data_ErrorV3(energySDryAFLR,MaximumEnergy,SNR);
[dgDryADryLR,errorDryADryLR]= Quantization_Data_ErrorV3(energySDryADLR,MaximumEnergy,SNR);


[dgHumidAFreshLNIR,errorHumidAFreshLNIR]= Quantization_Data_ErrorV3(energySHumidAFLNIR,MaximumEnergy,SNR);
[dgHumidADryLNIR,errorHumidADryLNIR]= Quantization_Data_ErrorV3(energySHumidADLNIR,MaximumEnergy,SNR);

[dgDryAFreshLNIR,errorDryAFreshLNIR]= Quantization_Data_ErrorV3(energySDryAFLNIR,MaximumEnergy,SNR);
[dgDryADryLNIR,errorDryADryLNIR]= Quantization_Data_ErrorV3(energySDryADLNIR,MaximumEnergy,SNR);

%%%%%%%% Evaluate NDVI 

%%% Before Quentization
BFndvidgHumidAFreshL = Fndvi(energySHumidAFLNIR,energySHumidAFLR);
BFndvidgDryAFreshL= Fndvi(energySDryAFLNIR,energySDryAFLR);
BFndvidgHumidADryL = Fndvi(energySHumidADLNIR,energySHumidADLR);
BFndvidgDryADryL = Fndvi(energySDryADLNIR,energySDryADLR);

%%%% Digital Data, Quentization
FndvidgHumidAFreshL = Fndvi(dgHumidAFreshLNIR,dgHumidAFreshLR);
FndvidgDryAFreshL = Fndvi(dgDryAFreshLNIR,dgDryAFreshLR);
FndvidgHumidADryL = Fndvi(dgHumidADryLNIR,dgHumidADryLR);
FndvidgDryADryL = Fndvi(dgDryADryLNIR,dgDryADryLR);


%%%%%%%% Generate Data For Saving On Table 

row0 = {' ',' ',' ',' '} ;

row1 ={'EnergyHumidAirFreshLeaf',mean(BFndvidgHumidAFreshL),std(BFndvidgHumidAFreshL),UncertainityNDVITypeA(std(BFndvidgHumidAFreshL))} ;
dataTable= [dataTable;row1]; 
row11 ={'DigitalHumidAirFreshLeaf',mean(FndvidgHumidAFreshL),std(FndvidgHumidAFreshL),UncertainityNDVITypeA(std(FndvidgHumidAFreshL))} ;
dataTable= [dataTable;row11];

dataTable= [dataTable;row0];

%row3 ={'HumidAirDryLeaf',mean(FndvidgHumidADryL),std(FndvidgHumidADryL),chiTestFndvidgHumidADryL,meanTestDryAir} ;
row3 ={'EnergyHumidAirDryLeaf',mean(BFndvidgHumidADryL),std(BFndvidgHumidADryL),UncertainityNDVITypeA(std(BFndvidgHumidADryL))} ;
dataTable= [dataTable;row3];
row13 ={'DigitalHumidAirDryLeaf',mean(FndvidgHumidADryL),std(FndvidgHumidADryL),UncertainityNDVITypeA(std(FndvidgHumidADryL))} ;
dataTable= [dataTable;row13];

dataTable= [dataTable;row0];

%row2 ={'DryAirFreshLeaf',mean(FndvidgDryAFreshL),std(FndvidgDryAFreshL),chiTestFndvidgDryAFreshL,'-'} ;
row2 ={'EnergyDryAirFreshLeaf',mean(BFndvidgDryAFreshL),std(BFndvidgDryAFreshL),UncertainityNDVITypeA(std(BFndvidgDryAFreshL))} ;
dataTable= [dataTable;row2];
row12 ={'DigitalDryAirFreshLeaf',mean(FndvidgDryAFreshL),std(FndvidgDryAFreshL),UncertainityNDVITypeA(std(FndvidgDryAFreshL))} ;
dataTable= [dataTable;row12];

dataTable= [dataTable;row0];

%row4 ={'DryAirDryLeaf',mean(FndvidgDryADryL),std(FndvidgDryADryL),chiTestFndvidgDryADryL,'-'} ;
row4 ={'EnergyDryAirDryLeaf',mean(BFndvidgDryADryL),std(BFndvidgDryADryL),UncertainityNDVITypeA(std(BFndvidgDryADryL))} ;
dataTable= [dataTable;row4];
row14 ={'DigitalDryAirDryLeaf',mean(FndvidgDryADryL),std(FndvidgDryADryL),UncertainityNDVITypeA(std(FndvidgDryADryL))} ;
dataTable= [dataTable;row14];

%%%%%%%% Generate Histogram Graph

name1='NDVI_Humid_Air_Dry_Fresh_Vegetation';
figure ('Name',name1)
histogramHumidADryL = histogram(FndvidgHumidADryL,NumBins,'FaceColor',"#00FFFF");
hold on
histogramHumidAFreshL = histogram(FndvidgHumidAFreshL,NumBins,'FaceColor',"#4DBEEE");
hold off

set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Humid Atmosphere & Dry Vegetation','Humid Atmosphere & Fresh Vegetation'},'Interpreter','latex',...
    'Location','northwest')
xlabel('$NDVI$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
%Save the plot file in a jpeg format

print(strcat(outputImage,name1,'.jpg'),'-djpeg')

name2='NDVI_Dry_Air_Dry_Fresh_Vegetation';
figure ('Name',name2)
histogramDryADryL = histogram(FndvidgDryADryL,NumBins,'FaceColor',"#EDB120");
hold on
histogramDryAFresh = histogram(FndvidgDryAFreshL,NumBins,'FaceColor',"#D95319");
hold off
set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Dry Atmosphere & Dry Vegetation','Dry Atmosphere & Fresh Vegetation'},'Interpreter','latex',...
    'Location','northwest')
xlabel('$NDVI$','Interpreter','latex','FontSize',title_axis,'FontName','Time')

%Save the plot file in a jpeg format
print(strcat(outputImage,name2,'.jpg'),'-djpeg')

%%%%%%%% Save table into the excel file
writetable(dataTable,excelFileName); 


