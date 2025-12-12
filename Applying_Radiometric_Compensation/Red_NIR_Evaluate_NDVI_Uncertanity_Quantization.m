function [dataTableTotal] = Red_NIR_Evaluate_NDVI_Uncertanity_Quantization(coverageFactor,NumTrial,SNR,maximumEnergyRed,maximumEnergyNIR,centerWRList,centerWNIRList, energyRList, energyNIRList,excelFileNameTraial,sheet,sampleName,dataTableTotal,xRLookupCurve,xNIRLookupCurve,yLookupCurveR,yLookupCurveNIR)

SNRList=SNR*ones(1, length(centerWRList));

%%% Energy, NDVI, Uncertanity 
[ndviListFL,meanNDVIFL,sdtNDVIFL] = NDVIFunction(energyRList, energyNIRList);
[UndviFL] = UncertanityNDVITypeA(coverageFactor,NumTrial,sdtNDVIFL);

%%% Digital Energy, NDVI, Uncertanity  
[digitalFLRList,quantizedFLRList,errorQunFLRList]= Quantization_Data(energyRList,maximumEnergyRed,SNRList);
[digitalFLNIRList,quantizedFLNIRList,errorQunFLNIRList]= Quantization_Data(energyNIRList,maximumEnergyNIR,SNRList);

[dgNdviListFL,dgMeanNDVIFL,dgSdtNDVIFL] = NDVIFunction(digitalFLRList, digitalFLNIRList);
[dgUndviFL] = UncertanityNDVITypeA(coverageFactor,NumTrial,dgSdtNDVIFL);

%%% Digital Energy, NDVI, Uncertanity


[enregyCalibR]= findXCurve(xRLookupCurve,yLookupCurveR(xRLookupCurve), energyRList);

[digCalibR,quantizedCalFLRList,errorQunCalFLRList]= Quantization_Data(enregyCalibR,maximumEnergyRed,SNRList);

[energyCalibNIR]= findXCurve(xNIRLookupCurve,yLookupCurveNIR(xNIRLookupCurve), energyNIRList);
[digCalibNIR,quantizedCalFLNIRList,errorQunCalFLNIRList]= Quantization_Data(energyCalibNIR,maximumEnergyNIR,SNRList);


[dgCLNdviListFL,dgClMeanNDVIFL,dgCLSdtNDVIFL] = NDVIFunction(digCalibR, digCalibNIR);
[dgCLUndviFL] = UncertanityNDVITypeA(coverageFactor,NumTrial,dgCLSdtNDVIFL);

%%% Save table into the excel file
header2={'SNR','centerWRList','centerWNIRList','dgCLNDVI','digitalCLLRList','digitalCLLNIRList','energyR','energyNIR','NDVI','digitalFLRList','digitalFLNIRList','quantizedFLRList','quantizedFLNIRList','errorQunFLRList','errorQunFLNIRList','dgNdviListFL'};
dataTable2 = table(SNRList',centerWRList',centerWNIRList',dgCLNdviListFL',digCalibR',digCalibNIR',energyRList',energyNIRList',ndviListFL',digitalFLRList',digitalFLNIRList',quantizedFLRList',quantizedFLNIRList',errorQunFLRList',errorQunFLNIRList',dgNdviListFL','VariableNames', header2); 
writetable(dataTable2,excelFileNameTraial,'Sheet', sheet); 

ChiSquar =@(data)(chi2gof(data,'Alpha',0.05));
row1 ={sampleName,SNR,meanNDVIFL,sdtNDVIFL,UndviFL,ChiSquar(ndviListFL),dgMeanNDVIFL,dgSdtNDVIFL,dgUndviFL,ChiSquar(dgNdviListFL),dgClMeanNDVIFL,dgCLSdtNDVIFL,dgCLUndviFL,ChiSquar(dgCLNdviListFL)} ;
dataTableTotal= [dataTableTotal;row1]; 

