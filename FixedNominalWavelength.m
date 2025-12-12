
function  [xRList,xNIRList,centerWRList,centerWNIRList] = FixedNominalWavelength(cameraWRed,cameraWNIR,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList)

%%% Wavelength Rang    

centralNominalWRed = cameraWRed ; 
centralNominalWNIR = cameraWNIR;

centerWRList (length(centerWRList)+1)=centralNominalWRed;
centerWNIRList(length(centerWNIRList)+1)=centralNominalWNIR;


xRList = linspace((centralNominalWRed-halfCameraBandwidth), (centralNominalWRed+halfCameraBandwidth),NumSamples);
xNIRList = linspace((centralNominalWNIR-halfCameraBandwidth),(centralNominalWNIR+halfCameraBandwidth),NumSamples);