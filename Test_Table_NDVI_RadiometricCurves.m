function [dataTableTotal,enregyCalibR,energyCalibNIR] = Test_Table_NDVI_RadiometricCurves(coverageFactor,NumTrial,SNR,maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList, rawEnergy_R,rawEnergy_NIR, energyRList, energyNIRList,excelFileNameTraial,sheet,sampleName,dataTableTotal,xRLookupCurve,xNIRLookupCurve,yLookupCurveR,yLookupCurveNIR,R_p1,R_p2,NIR_p1,NIR_p2)

SNRList=SNR*ones(1, length(centerWRList));

%%% RawEnergy, NDVI, Uncertanity 
[raw_ndviListFL,raw_meanNDVIFL,raw_sdtNDVIFL] = NDVIFunction(rawEnergy_R, rawEnergy_NIR);
[raw_UndviFL] = UncertanityNDVITypeA(coverageFactor,NumTrial,raw_sdtNDVIFL);

%%% Energy, NDVI, Uncertanity 
[ndviListFL,meanNDVIFL,sdtNDVIFL] = NDVIFunction(energyRList, energyNIRList);
[UndviFL] = UncertanityNDVITypeA(coverageFactor,NumTrial,sdtNDVIFL);


%%% Callibrated Energy, NDVI, Uncertanity

    
    %energyRList
 enregyCalibR=(energyRList)/R_p1;
%[enregyCalibR]= Test_findXCurve(xRLookupCurve,yLookupCurveR, energyRList);

%[digCalibR,quantizedCalFLRList,errorQunCalFLRList]= Quantization_Data(enregyCalibR,maximumEnergyRed,SNRList);

%energyNIRList
 energyCalibNIR=(energyNIRList)/NIR_p1;
%[energyCalibNIR]= Test_findXCurve(xNIRLookupCurve,yLookupCurveNIR, energyNIRList);
%[digCalibNIR,quantizedCalFLNIRList,errorQunCalFLNIRList]= Quantization_Data(energyCalibNIR,maximumEnergyNIR,SNRList);


[CLNdviList,ClMeanNDVI,CLSdtNDVI] = NDVIFunction(enregyCalibR, energyCalibNIR);
[CLUndviFL] = UncertanityNDVITypeA(coverageFactor,NumTrial,CLSdtNDVI);

%%% Save table into the excel file
header2={'SNR','centerWRList','centerWNIRList','raw_energyR','raw_energyNIR','raw_NDVI','energyR','energyNIR','NDVI','CLenergyR','CLenergyNIR','CLNDVI'};
dataTable2 = table(SNRList',centerWRList',centerWNIRList',rawEnergy_R',rawEnergy_NIR',raw_ndviListFL',energyRList',energyNIRList',ndviListFL',enregyCalibR',energyCalibNIR',CLNdviList','VariableNames', header2); 
writetable(dataTable2,excelFileNameTraial,'Sheet', sheet); 

ChiSquar =@(data)(chi2gof(data,'Alpha',0.05));

% ChiSquar = 0, the data fits the specified distribution (based on the 5% significance level).
% ChiSquar = 1, the data does not fit the specified distribution.

row1 ={sampleName,SNR,raw_meanNDVIFL,raw_sdtNDVIFL,raw_UndviFL,ChiSquar(raw_ndviListFL),meanNDVIFL,sdtNDVIFL,UndviFL,ChiSquar(ndviListFL),ClMeanNDVI,CLSdtNDVI,CLUndviFL,ChiSquar(CLNdviList)} ;
dataTableTotal= [dataTableTotal;row1]; 

