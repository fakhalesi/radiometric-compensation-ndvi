function [energyMutliplyCurves] = EnergyMultiplyTwoCurves(x,curve1,curve2)

mutliplyCurves = curve1(x).*curve2(x);
energyMutliplyCurves=EnergyCurve(x, mutliplyCurves);