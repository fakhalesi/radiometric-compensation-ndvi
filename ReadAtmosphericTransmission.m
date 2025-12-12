function [curveHumidRed,curveHumidNIR,curveDryRed,curveDryNIR ]= ReadAtmosphericTransmission()

close all

fileName=".\Inputs\Atmosphere\ZTO.jpg";

figure('Name','Total Light Transmission')
d=imshow(fileName);
%impixelinfo(d); 

rgbImage=imread(fileName);



% Extract color channels.
redChannel =  rgbImage(:,:,1) ; % Red channel
greenChannel = rgbImage(:,:,2); % Green channel
blueChannel = rgbImage(:,:,3); % Blue channel

%redChannelSpecificRang =  rgbImage(:,:,1)>140 &  rgbImage(:,:,1)<230 & rgbImage(:,:,2)<140; % Red channel
%greenChannelSpecificRang =  rgbImage(:,:,2)>140 &  rgbImage(:,:,2)<230 & rgbImage(:,:,1)<140 ; % Green channel

redChannelSpecificRang =  rgbImage(:,:,1)>150 &  rgbImage(:,:,1)<230 & rgbImage(:,:,2)<160; % Red channel
greenChannelSpecificRang =  rgbImage(:,:,2)>150 &  rgbImage(:,:,2)<230 & rgbImage(:,:,1)<165 ; % Green channel

%%%%%%%%%%%%%%%%%%%%%% Humid Atmospher  %%%%%%%%%%%%%%%%

outRed= rgbImage(:,:,1).*uint8(redChannelSpecificRang);

[ratioRowHumid,ratioColumnsHumid,ratioRowHumidRed,ratioColumnsHumidRed,ratioRowHumidNIR,ratioColumnsHumidNIR]= ReverseEngineeringPlot(outRed);

%%% get Average for each similar wavelenght in the plot

[wavelenghtHumidRed,valueHumidRed]=EvalueAveragEachWavlength(ratioColumnsHumidRed,ratioRowHumidRed);
[wavelenghtHumidNIR,valueHumidNIR]=EvalueAveragEachWavlength(ratioColumnsHumidNIR,ratioRowHumidNIR);



ftR = fittype( 'linearinterp' );
[xDataHR, yDataHR] = prepareCurveData(wavelenghtHumidRed,valueHumidRed);
[curveHumidRed, gofSR] = fit( xDataHR, yDataHR, ftR );

[xDataHNIR, yDataHNIR] = prepareCurveData(wavelenghtHumidNIR,valueHumidNIR);
[curveHumidNIR, gofSR] = fit( xDataHNIR, yDataHNIR, ftR );

outRed(outRed==0)=255;

%%%%%%%%%%%%%%%%%%%%%% Dry Atmospher  %%%%%%%%%%%%%%%%

outGreen= rgbImage(:,:,2).*uint8(greenChannelSpecificRang);


[ratioRowDry,ratioColumnsDry,ratioRowDryRed,ratioColumnsDryRed,ratioRowDryNIR,ratioColumnsDryNIR]= ReverseEngineeringPlot(outGreen);


[wavelenghtDryRed,valueDryRed]=EvalueAveragEachWavlength(ratioColumnsDryRed,ratioRowDryRed);
[wavelenghtDryNIR,valueDryNIR]=EvalueAveragEachWavlength(ratioColumnsDryNIR,ratioRowDryNIR);

ftR = fittype( 'linearinterp' );
[xDataDR, yDataDR] = prepareCurveData(wavelenghtDryRed,valueDryRed);
[curveDryRed, gofSR] = fit( xDataDR, yDataDR, ftR );

[xDataDNIR, yDataDNIR] = prepareCurveData(wavelenghtDryNIR,valueDryNIR);
[curveDryNIR, gofSR] = fit( xDataDNIR, yDataDNIR, ftR );

outGreen(outGreen==0)=255;

ShowPlotAtmospher(ratioColumnsHumid,ratioColumnsDry,ratioRowHumid,ratioRowDry,curveHumidRed,curveDryRed,curveHumidNIR,curveDryNIR)


%redChannelSpecificRang(redChannelSpecificRang==0)= 255;
%rgbImage(redChannelSpecificRang==0)= 255;

allWhite = ones(size(rgbImage, 1), size(rgbImage, 2), 'uint8')*255;
allBlack = ones(size(rgbImage, 1), size(rgbImage, 2), 'uint8')*255;

% Create color versions of the individual color channels.
just_red = cat(3, outRed, allWhite, allWhite);
just_green = cat(3, allWhite, outGreen, allWhite);
just_blue = cat(3, allBlack, allBlack, blueChannel);

%figure('Name','Humid - Hazy')   
%imshow(just_red);


%figure('Name','Dry - Clear')
%imshow(just_green);
