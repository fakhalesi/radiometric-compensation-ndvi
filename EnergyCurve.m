
function [energy]= EnergyCurve(x, curve)

EnergyRadiation = @(x,y)(trapz(x,y));

energy = EnergyRadiation(x,curve);