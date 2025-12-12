
function  [xRList,xNIRList,centerWRList,centerWNIRList] = VariationNominalWavelength(cameraWRed,cameraWNIR,cameraWRedVariation,cameraWNIRVariation,halfCameraBandwidth,NumSamples,centerWRList,centerWNIRList)


%%% Wavelength Rang    
rand1=-1+2*rand(1,1);
rand2=-1+2*rand(1,1);

centralNominalWRed = cameraWRed +(cameraWRedVariation*rand1); 
centralNominalWNIR = cameraWNIR +(cameraWNIRVariation*rand2);

 centerWRList(length(centerWRList)+1)=centralNominalWRed;
 centerWNIRList(length(centerWNIRList)+1)=centralNominalWNIR;

xRList = linspace((centralNominalWRed-halfCameraBandwidth), (centralNominalWRed+halfCameraBandwidth),NumSamples);
xNIRList = linspace((centralNominalWNIR-halfCameraBandwidth),(centralNominalWNIR+halfCameraBandwidth),NumSamples);