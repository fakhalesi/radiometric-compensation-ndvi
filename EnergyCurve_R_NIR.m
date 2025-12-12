function [energyR,energyNIR] = EnergyCurveR_NIR(xR, xNIR, curveRed,curveNIR)

energyR = EnergyCurve(xR,curveRed);

energyNIR = EnergyCurve(xNIR,curveNIR);
