

CoverageFactor = 3;
NumTrial=100;
NDVI_FreshL_DryAt= [];

Rtol = 16; % tollerance for the red wavelength [nm]
RBW = 20; % red wavelength bandwidth [nm]

IRtol = 26; % tollerance for the infrared wavelength [nm]
IRBW = 20; % infrared wavelength bandwidth [nm]

SNR = 30; % Signal To Noise Ratio 30db OR 40 db

UncertainityNDVITypeA = @(sd)(CoverageFactor*(sd/sqrt(NumTrial)));

excelFileName = './ResultsNDVI2.xlsx'; 
 
%Define the header of table 1x3 cell
dataTable = table();    
header={'SNR','AverageNDVI','StandardDeviationNDVI','UncertanityNDVI'}; 
dataTable= [dataTable; header];

for SNN = 1:3 
NDVI_FreshL_DryAt= [];
    for montoNum = 1:NumTrial
          NDVI_FreshL_DryAt(length(NDVI_FreshL_DryAt)+1) = NDVI_model(SNR,Rtol,RBW,IRtol,IRBW);
    end
    row1 ={SNR,mean(NDVI_FreshL_DryAt),std(NDVI_FreshL_DryAt),UncertainityNDVITypeA(std(NDVI_FreshL_DryAt))} ;
    dataTable= [dataTable;row1];
    SNR= SNR-10;  % consider for SNR = 60, 50, 40, 30
end

writetable(dataTable,excelFileName); 
