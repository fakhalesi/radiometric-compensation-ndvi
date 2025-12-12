function [energySolarAtLeaf] = EnergyMultiplyCurves(x,curveSolar,curveAtmosphere,curveLeaf)

solarAtLeaf = curveSolar(x).*curveAtmosphere(x).*curveLeaf(x);
energySolarAtLeaf=EnergyCurve(x, solarAtLeaf);