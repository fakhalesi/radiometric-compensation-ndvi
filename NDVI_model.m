
function [NVDI]=NDVI_model(SNR,Rtol,RBW,IRtol,IRBW)

clear all, close all, clc
fileName=".\Inputs\ZTO.jpg"; %% atmospheric condition file


Solar=importdata('solarcurrent.csv'); %% solar radiation

date='2018-03-14';
Idate=find(strcmp(Solar.textdata(:,1),date));
max=Idate(end)-1;

Rnomw = 650; % nominal wavelength in red [nm]
Rtol = 16; % tollerance for the red wavelength [nm]
RBW = 20; % red wavelength bandwidth [nm]

IRnomw = 840; % nominal wavelength in infrared [nm]
IRtol = 26; % tollerance for the infrared wavelength [nm]
IRBW = 20; % infrared wavelength bandwidth [nm]

Rnom=Rnomw+Rtol/sqrt(3)*3*randn(1); % red nominal wavelength with variability
IRnom=IRnomw+IRtol/sqrt(3)*3*randn(1); % infrared nominal wavelength with variability


nsamples = 200; % number of samples considered in the bandwidth of analysis

xR=Rnom-RBW/2:RBW/nsamples:Rnom+RBW/2-RBW/nsamples;
xIR=IRnom-IRBW/2:IRBW/nsamples:IRnom+IRBW/2-IRBW/nsamples;

%% Solar spectral irradiance
Ired=find((Solar.data(1:max,1)>=Rnom-RBW/2)&(Solar.data(1:max,1)<=Rnom+RBW/2));
Iired=find((Solar.data(1:max,1)>=IRnom-IRBW/2)&(Solar.data(1:max,1)<=IRnom+IRBW/2));

SolarR=Solar.data(Ired,4);
SolarIR=Solar.data(Iired,4);

wR=Solar.data(Ired,1);
wIR=Solar.data(Iired,1);

[fitR, gofR] = fit(wR,SolarR,'linearinterp');
[fitIR, gofIR] = fit(wIR,SolarIR,'linearinterp');

Rval=fitR(xR);
IRval=fitIR(xIR);
%figure('name','Solar Irradiance'),plot(xR,Rval)
%hold on,plot(xIR,IRval)

%% Atmospheric conditions
rgb=imread(fileName);
r=rgb(:,:,1)>150 &  rgb(:,:,1)<230 & rgb(:,:,2)<160;
g=rgb(:,:,2)>150 &  rgb(:,:,2)<230 & rgb(:,:,1)<165;

maxTran=1;
maxW=1000;
minW=500;
[rr,cr]=find(r>0);
[srr,scr]=size(r);
trrow=(srr-rr)*maxTran/srr;
wcol=minW+cr*(maxW-minW)/scr;

[rg,cg]=find(g>0);
[srg,scg]=size(g);
tgrow=(srg-rg)*maxTran/srg;

Ired=find((wcol(:,1)>=Rnom-RBW/2)&(wcol(:,1)<=Rnom+RBW/2));
Iired=find((wcol(:,1)>=IRnom-IRBW/2)&(wcol(:,1)<=IRnom+IRBW/2));

AtmHumrefR=trrow(Ired);
AtmHumrefIR=trrow(Iired);
AtmDryrefR=tgrow(Ired);
AtmDryrefIR=tgrow(Iired);
Rref=wcol(Ired);
IRref=wcol(Iired);

[vur,iur]=unique(Rref);
iur=[iur;length(Rref)+1];
for ii=1:length(iur)-1
    AtmHumrefRm(ii)=mean(AtmHumrefR(iur(ii):iur(ii+1)-1));
    AtmDryrefRm(ii)=mean(AtmDryrefR(iur(ii):iur(ii+1)-1));
end
Rrefm=Rref(iur(1:end-1));

[vur,iuir]=unique(IRref);
iuir=[iuir;length(IRref)+1];
for ii=1:length(iuir)-1
    AtmHumrefIRm(ii)=mean(AtmHumrefIR(iuir(ii):iuir(ii+1)-1));
    AtmDryrefIRm(ii)=mean(AtmDryrefIR(iuir(ii):iuir(ii+1)-1));    
end
IRrefm=IRref(iuir(1:end-1));

[fitRHum, gofRHum] = fit(Rrefm,AtmHumrefRm.','linearinterp');
[fitRDry, gofRDry] = fit(Rrefm,AtmDryrefRm.','linearinterp');

[fitIRHum, gofIRHum] = fit(IRrefm,AtmHumrefIRm.','linearinterp');
[fitIRDry, gofIRDry] = fit(IRrefm,AtmDryrefIRm.','linearinterp');

RHumval=fitRHum(xR);
IRHumval=fitIRHum(xIR);
% figure, plot(xR,RHumval)
% hold on, plot(xIR,IRHumval)

RDryval=fitRDry(xR);
IRDryval=fitIRDry(xIR);
%figure('Name','Atmosphere'), plot(xR,RDryval)
%hold on, plot(xIR,IRDryval)

%% Spectral irradiance with atmosphere conditions
Ratm=RDryval.*Rval;
IRatm=IRDryval.*IRval;

%figure('Name','SpectralIrradiance&AtmosphereConditions'), plot(xR,Ratm)
%hold on, plot(xIR,IRatm)

%% Leaf Reflaction
leaf_ele=50;

Dryveg_raw=importdata('df_d_sp.dat'); % dry vegetaiton reflection
Freshveg_raw=importdata('df_f_sp.dat'); % fresh vegetaiton reflection

IrDveg=find((Dryveg_raw.data(:,2)>=Rnom-RBW/2)&(Dryveg_raw.data(:,2)<=Rnom+RBW/2));
IrFveg=find((Freshveg_raw.data(:,2)>=Rnom-RBW/2)&(Freshveg_raw.data(:,2)<=Rnom+RBW/2));

IirDveg=find((Dryveg_raw.data(:,2)>=IRnom-IRBW/2)&(Dryveg_raw.data(:,2)<=IRnom+IRBW/2));
IirFveg=find((Freshveg_raw.data(:,2)>=IRnom-IRBW/2)&(Freshveg_raw.data(:,2)<=IRnom+IRBW/2));

wRDveg_ref=Dryveg_raw.data(IrDveg,2);
valRDveg_ref=1./(10.^(Dryveg_raw.data(IrDveg,leaf_ele)));
wIRDveg_ref=Dryveg_raw.data(IirDveg,2);
valIRDveg_ref=1./(10.^(Dryveg_raw.data(IirDveg,leaf_ele)));
%figure, plot(wRDveg_ref,valRDveg_ref)
%hold on, plot(wIRDveg_ref,valIRDveg_ref)

wRFveg_ref=Freshveg_raw.data(IrFveg,2);
valRFveg_ref=1./(10.^(Freshveg_raw.data(IrFveg,leaf_ele)));
wIRFveg_ref=Freshveg_raw.data(IirFveg,2);
valIRFveg_ref=1./(10.^(Freshveg_raw.data(IirFveg,leaf_ele)));
%figure, plot(wRFveg_ref,valRFveg_ref)
%hold on, plot(wIRFveg_ref,valIRFveg_ref)

[fitRFreshv, gofRFreshv] = fit(wRFveg_ref,valRFveg_ref,'linearinterp');
[fitRDryv, gofRDryv] = fit(wRDveg_ref,valRDveg_ref,'linearinterp');

[fitIRFreshv, gofIRFreshv] = fit(wIRFveg_ref,valIRFveg_ref,'linearinterp');
[fitIRDryv, gofIRDryv] = fit(wIRDveg_ref,valIRDveg_ref,'linearinterp');

RFveg=fitRFreshv(xR);
IRFveg=fitIRFreshv(xIR);
%figure('Name','Vegetation Fresh'), plot(xR,RFveg)
%hold on, plot(xIR,IRFveg)

RDveg=fitRDryv(xR);
IRDveg=fitIRDryv(xIR);
%figure('Name','Vegetation Dry'), plot(xR,RDveg)
%hold on, plot(xIR,IRDveg)

%% Spectral irradiance with leaf reflectance
Rleaf=Ratm.*RFveg;
IRleaf=IRatm.*IRFveg;

%figure('Name','Spectral irradiance leaf'), plot(xR,Rleaf)
%hold on, plot(xIR,IRleaf)

%% Irradiance estimation with leaf
Irr_Rleaf=trapz(xR,Rleaf)
Irr_IRleaf=trapz(xIR,IRleaf)

%% Spectral irradiance only with atmosphere, Maximum Energy, Best atmospher is dry that arrive on the ground
Irr_Ratm=trapz(xR,Ratm)
Irr_IRatm=trapz(xIR,IRatm)

%% Quantizzation
nbit=8; % number of bits
%SNR=50; % signal to noise ratio

% Analog with noiseAnalog with noise
aR=Irr_Rleaf+Irr_Ratm/(10^(SNR/10))*randn(1)
aIR=Irr_IRleaf+Irr_IRatm/(10^(SNR/10))*randn(1)

dR=round((2^nbit-1)*aR/Irr_Ratm)
dIR=round((2^nbit-1)*aIR/Irr_IRatm)

%% NVDI
NVDI=(dIR-dR)/(dIR+dR)