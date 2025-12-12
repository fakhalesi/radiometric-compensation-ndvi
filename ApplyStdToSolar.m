function [curveSolarRed,curveSolarNIR] = ApplyStdToSolar(curveSolarRed,MaximumSolarStdRed,curveSolarNIR,MaximumSolarStdNIR)
%Add standard derviation of solar irradiance into its curve 

curveSolarRed = @(xR)(curveSolarRed(xR)+MaximumSolarStdRed*randn(length(xR),1));
curveSolarNIR = @(xNIR)(curveSolarNIR(xNIR)+MaximumSolarStdNIR*randn(length(xNIR),1));