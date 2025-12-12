function [curveReflectionRed,curveReflectionNIR ]= RadiometricCalibrationFromExcel(indexClR)
close all

%indexClR=2;
% C1: Wavelengh, C2:5%, C3:10%, C4:18%, C5:50%, C6:80%, C7:94%

fileName=".\Inputs\CallibrationMultipleCurve.xlsx";

data = readtable(fileName);


selectStartRed=500; % Rang Red 500-800
selectEndRed=800; 

selectStartNIR=700; %Rang Near Infrared  700-1000
selectEndNIR=1000;



selectedDataRed = data(7:13, 1:7);
selectedDataNIR = data(11:17, 1:7);

SR1=table2array(selectedDataRed(:,1))
SR2=table2array(selectedDataRed(:,indexClR))


SNIR1=table2array(selectedDataNIR(:,1))
SNIR2=table2array(selectedDataNIR(:,indexClR))

%figure
%plot(SR1,SR2)
% R, MSRT
%https://it.mathworks.com/help/curvefit/fittype.html
ftR = fittype( 'poly1' );
[xDataHR, yDataHR] = prepareCurveData(SR1,SR2);
[curveReflectionRed, gofSR] = fit( xDataHR, yDataHR, ftR );


[xDataHNIR, yDataHNIR] = prepareCurveData(SNIR1,SNIR2);
[curveReflectionNIR, gofSNIR] = fit( xDataHNIR, yDataHNIR, ftR );


%figure
%plot(SR1,curveReflectionRed(SR1))

