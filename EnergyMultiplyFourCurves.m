function [energySolarAtCLLeaf] = EnergyMultiplyFourCurves(x,curveSolar,curveAtmosphere,curveLeaf,curveCollibration)

solarAtCLLeaf = curveSolar(x).*curveAtmosphere(x).*curveLeaf(x).*curveCollibration(x);
energySolarAtCLLeaf=EnergyCurve(x, solarAtCLLeaf);