function [ndvi,meanNDVI,sdtNDVI] = NDVIFunction(energyR, energyNIR)

%%%%%%%% Define Methods
%NDVI = (N-R)/(N+R) 
Fndvi =@(n,r)((n-r)./(n+r));
%%%%%%%%

ndvi = Fndvi(energyNIR,energyR);

meanNDVI=mean(ndvi);

sdtNDVI=std(ndvi);

