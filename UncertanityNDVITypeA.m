function [Undvi] = UncertanityNDVITypeA(CoverageFactor,NumTrial,stdNDVI)

%%%%%%%% Define Methods
%UncertainityNDVITypeA = @(sd)(CoverageFactor*(sd/sqrt(NumTrial)));
UncertainityNDVITypeA = @(sd)(CoverageFactor * sd);
%%%%%%%%

Undvi= UncertainityNDVITypeA(stdNDVI);