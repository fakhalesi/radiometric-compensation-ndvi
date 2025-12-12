function [refR,refNIR]= Evaulation_R_NIR_Camera_Datasheet(rawR,rawNIR,irradiance) 

bitnumber=16;
black_level=3200;

sensor_gain_R=1.000;
sensor_gain_NIR=1.021;

sensor_estimated=0.182000;
exponent_6=exp(6);
sensor_gain_adjustment_R=0.558774;
sensor_gain_adjustment_NIR=0.969294;

irradiance_R=9762.866;
irradiance_NIR=7876.744;

normalizeBaseBitNumber=2^bitnumber;

Iblack_level=black_level/normalizeBaseBitNumber;

%%% R
IR=rawR./normalizeBaseBitNumber;

cameraR=(IR-Iblack_level)./(sensor_gain_R*(sensor_estimated/exponent_6));

%refR=(cameraR.*sensor_gain_adjustment_R)./(irradiance);
refR=(rawR.*sensor_gain_adjustment_R)./(irradiance_R);


%%% NIR
INIR=rawNIR./normalizeBaseBitNumber;

%cameraNIR=(INIR-Iblack_level)./(sensor_gain_R*(sensor_estimated/exponent_6));

%refNIR=(cameraNIR.*sensor_gain_adjustment_NIR)./(irradiance);
refNIR=(rawNIR.*sensor_gain_adjustment_NIR)./(irradiance_NIR);
