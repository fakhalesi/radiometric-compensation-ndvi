function [digital,quantized,error]= Quantization_Data(analog,maximumEnergy,SNR)

%analog=[0 0.01 0.05 0.1 0.2 0.55 0.56 0.58 0.59 0.6 0.92 0.85 0.99 1];
%analog=[0 0 0 29.836 29.836 1.69];
%maximumEnergy=29.836;
%SNR=50;
%quan= (((2^NBit)-1).*analog)./MaxEnergy;

NBit= 8;
%NBit= 16; % For dataset Pistachio for 16 bit integer one for sign

if SNR>0
sdSNR=maximumEnergy./(10.^(SNR./10));
analogWithSNR= analog + sdSNR .* randn(size(analog));
analogWithSNR(analogWithSNR>maximumEnergy)=maximumEnergy;
analogWithSNR(analogWithSNR<0)=0;
quantized= (((2^NBit)-1).*analogWithSNR)./maximumEnergy;
disp(strcat(' - With SNR -----: ',string(analogWithSNR),' ---- max -----: ',string(maximumEnergy)))
else
quantized= (((2^NBit)-1).*analog)./maximumEnergy;
disp('----- Without SNR ------')
end

digital = round(quantized);
error = quantized - digital;
