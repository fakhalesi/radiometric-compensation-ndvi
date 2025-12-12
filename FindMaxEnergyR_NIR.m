    function [maxEnergyRed, maxEnergyNIR]= FindMaxEnergyR_NIR(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfBandwidth,curveSolarR,curveSolarNIR,curveAtmosphereHR,curveAtmosphereHNIR,curveAtmosphereDR,curveAtmosphereDNIR)

NumSamples=20;

maxEnergyRed=0;
maxEnergyNIR=0;

totalBandwidth=halfBandwidth*2;

xR1=cameraWRed-cameraWRedVariation-halfBandwidth;
xR2=cameraWRed+cameraWRedVariation+halfBandwidth;

xNIR1=cameraWNIR-cameraWNIRVariation-halfBandwidth;
xNIR2=cameraWNIR+cameraWNIRVariation+halfBandwidth;

while (xR1+totalBandwidth) < xR2
    
    endXR1=xR1+totalBandwidth;
    xR = linspace(xR1,endXR1 ,NumSamples);
    
    % Humid Atmosphere
    yHR=curveSolarR(xR).*curveAtmosphereHR(xR);
    energyTempHR=EnergyCurve(xR,yHR);
    
    if(maxEnergyRed<energyTempHR)
        maxEnergyRed=energyTempHR;
    end
    
    % Dry Atmosphere
    yDR=curveSolarR(xR).*curveAtmosphereDR(xR);
    energyTempDR=EnergyCurve(xR,yDR);
    
    if(maxEnergyRed<energyTempDR)
        maxEnergyRed=energyTempDR;
    end
    

    xR1 = xR1 +1;      
end

while (xNIR1+totalBandwidth) < xNIR2

    endXNIR1=xNIR1+totalBandwidth;

    xNIR = linspace(xNIR1, endXNIR1,NumSamples);

    % Humid Atmosphere
    yHNIR=curveSolarNIR(xNIR).*curveAtmosphereHNIR(xNIR);
    energyTempHNIR=EnergyCurve(xNIR,yHNIR);
    
    if(maxEnergyNIR<energyTempHNIR)
        maxEnergyNIR=energyTempHNIR;
    end
    
    % Dry Atmosphere
    yDNIR=curveSolarNIR(xNIR).*curveAtmosphereDNIR(xNIR);
    energyTempDNIR=EnergyCurve(xNIR,yDNIR);
    
    if(maxEnergyNIR<energyTempDNIR)
        maxEnergyNIR=energyTempDNIR;
    end

    xNIR1 = xNIR1 +1;      
end
