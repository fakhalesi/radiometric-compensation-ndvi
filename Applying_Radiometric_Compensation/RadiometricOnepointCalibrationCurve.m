%function [curveReflectionRed,curveReflectionNIR ]= RadiometricOnepointCalibrationCurve()
close all

%indexClR=2;
% C1: Wavelengh, C2:5%, C3:10%, C4:18%, C5:50%, C6:80%, C7:94%

fileName="..\Inputs\CallibrationOneCurve.xlsx";

data = readtable(fileName);

%In general:
%Red band wavelengths typically range from 630–690 nm.
%Near-Infrared (NIR) band wavelengths usually range from 760–900 nm.

selectStartRed=500; % Rang Red 500-800
selectEndRed=800; 

selectStartNIR=700; %Rang Near Infrared  700-1000
selectEndNIR=1000;



selectedDataRed = data(1:61, 1:2);
selectedDataNIR = data(41:101, 1:2);

SR1=table2array(selectedDataRed(:,1))
SR2=table2array(selectedDataRed(:,2))


SNIR1=table2array(selectedDataNIR(:,1))
SNIR2=table2array(selectedDataNIR(:,2))

%figure
%plot(SR1,SR2)
% R, MSRT
%https://it.mathworks.com/help/curvefit/fittype.html
ftR = fittype( 'poly1' );
[xDataHR, yDataHR] = prepareCurveData(SR1,SR2);
[curveReflectionRed, gofSR] = fit( xDataHR, yDataHR, ftR );


[xDataHNIR, yDataHNIR] = prepareCurveData(SNIR1,SNIR2);
[curveReflectionNIR, gofSNIR] = fit( xDataHNIR, yDataHNIR, ftR );


figure('Name','Red')
plot(SR1,curveReflectionRed(SR1))

figure('Name','NIR')
plot(SNIR1,curveReflectionNIR(SNIR1))

