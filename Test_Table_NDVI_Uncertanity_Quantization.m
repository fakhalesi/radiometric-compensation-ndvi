function [dataTableTotal,enregyCalibR,energyCalibNIR] = Test_Table_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR,maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList, rawEnergy_R,rawEnergy_NIR, energyRList, energyNIRList,excelFileNameTraial,sheet,sampleName,dataTableTotal,xRLookupCurve,xNIRLookupCurve,yLookupCurveR,yLookupCurveNIR)

SNRList=SNR*ones(1, length(centerWRList));

%%% RawEnergy, NDVI, Uncertanity 
[raw_ndviListFL,raw_meanNDVIFL,raw_sdtNDVIFL] = NDVIFunction(rawEnergy_R, rawEnergy_NIR);
[raw_UndviFL] = UncertanityNDVITypeA(coverageFactor,NumTrial,raw_sdtNDVIFL);

%%% Energy, NDVI, Uncertanity 
[ndviListFL,meanNDVIFL,sdtNDVIFL] = NDVIFunction(energyRList, energyNIRList);
[UndviFL] = UncertanityNDVITypeA(coverageFactor,NumTrial,sdtNDVIFL);


%%% Callibrated Energy, NDVI, Uncertanity

% Define the range of x-values
%xMin = min(xRLookupCurve);
%xMax = max(xRLookupCurve);
xMin =0;
xMax=500;
% Generate 100 points within the range
numPoints = 500;
xRDense = linspace(0, xMax, numPoints);

[enregyCalibR]= Test_findXCurve(xRDense,yLookupCurveR(xRDense), energyRList);

%[digCalibR,quantizedCalFLRList,errorQunCalFLRList]= Quantization_Data(enregyCalibR,maximumEnergyRed,SNRList);

% Define the range of x-values
%xMin = min(xNIRLookupCurve);
%xMax = max(xNIRLookupCurve);

% Generate 100 points within the range
%numPoints = 100;
xNIRDense = linspace(0, xMax, numPoints);
[energyCalibNIR]= Test_findXCurve(xNIRDense,yLookupCurveNIR(xNIRDense), energyNIRList);
%[digCalibNIR,quantizedCalFLNIRList,errorQunCalFLNIRList]= Quantization_Data(energyCalibNIR,maximumEnergyNIR,SNRList);


[CLNdviList,ClMeanNDVI,CLSdtNDVI] = NDVIFunction(enregyCalibR, energyCalibNIR);
[CLUndviFL] = UncertanityNDVITypeA(coverageFactor,NumTrial,CLSdtNDVI);

%%% Save table into the excel file
header2={'SNR','centerWRList','centerWNIRList','raw_energyR','raw_energyNIR','raw_NDVI','EvD_energyR','EvD_energyNIR','EvD_NDVI','CLenergyR','CLenergyNIR','CLNDVI'};
dataTable2 = table(SNRList',centerWRList',centerWNIRList',rawEnergy_R',rawEnergy_NIR',raw_ndviListFL',energyRList',energyNIRList',ndviListFL',enregyCalibR',energyCalibNIR',CLNdviList','VariableNames', header2); 
writetable(dataTable2,excelFileNameTraial,'Sheet', sheet); 

ChiSquar =@(data)(chi2gof(data,'Alpha',0.05));

% ChiSquar = 0, the data fits the specified distribution (based on the 5% significance level).
% ChiSquar = 1, the data does not fit the specified distribution.

row1 ={sampleName,SNR,raw_meanNDVIFL,raw_sdtNDVIFL,raw_UndviFL,ChiSquar(raw_ndviListFL),meanNDVIFL,sdtNDVIFL,UndviFL,ChiSquar(ndviListFL),ClMeanNDVI,CLSdtNDVI,CLUndviFL,ChiSquar(CLNdviList)} ;
dataTableTotal= [dataTableTotal;row1]; 

