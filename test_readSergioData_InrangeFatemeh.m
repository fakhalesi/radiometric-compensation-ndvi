
%function [avir_ss,std_ss]=Test_MainNDVI_MultipleRadiometricCurves(typeCurve,R_p1,R_p2,NIR_p1,NIR_p2)
close all
addpath('Applying_Radiometric_Compensation');


keyword = '_noCalibrated_';
folder_path = strcat('.\ReadDataset\Results\',keyword);




file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names

stdIrrAll=[39.23,8.29,8.29,8.29];
stdIrrpr=[281.4010,24.5257,24.5237,24.5387];

avgmultsR = [4022.7719, 3928.469, 4272.6015, 4838.1847];
stdMultsR = [2147.1452, 3036.0138, 3406.0765, 3703.3169];
avgmultsNIR = [18432.197, 16732.3074, 16974.8961, 19347.9765];
stdMultsNIR = [3542.962, 4850.914, 5129.8534, 5686.3174];

stdMultsR=stdMultsR+stdIrrpr;
stdMultsNIR=stdMultsNIR+stdIrrpr;

minR=3;
maxR=17488;
avgR=4340.11;
sdtR=1385.25;
minNIR=4742;
maxNIR=31978;
avgNIR=20468.06;
sdtNIR=3597.35;

WRQ1=2700; %900
WRQ3=5700; %7600
WNIRQ1=15500;  %11500
WNIRQ3=21500;  %30000

R02=[WRQ1,WRQ3];
NIR02=[WNIRQ1,WNIRQ3];

NOR=(R02-avgR)/sdtR;
NONIR=(NIR02-avgNIR)/sdtNIR;


for i = 1:2 % length(file_names) For tree id

listSergioNDVI = {};  % Creates a 1xN empty cell array

excelFileNamePistachioTree=strcat('Table_NDVI_Irradiance_TreeID_',num2str(i),'.xlsx') ;   
for j = 1:4 % This loop is for different dates
    

  
    disp(file_names{i})
    filename = fullfile(folder_path,file_names{i});
    disp('----------- File name -----------')
    disp(filename)

    sheetName=strcat('Sheet_0',num2str(j*2));
    if(j==4)
     sheetName=strcat('Sheet_0',num2str(9));
    end
    data = readtable(filename,'Sheet', sheetName);

    
 
   rangR=(NOR*stdMultsR(j))+avgmultsR(j);
   rangNIR=(NONIR*stdMultsNIR(j)+avgmultsNIR(j));
   newTable=data(data.NIR_T>=rangNIR(1) & data.NIR_T<=rangNIR(2) & data.RED_T>=rangR(1) & data.RED_T<=rangR(2) , {'RED_T', 'NIR_T','Irradiance','NDVI'});
   listSergioNDVI{end+1}=newTable.NDVI;
   

% Save table into the excel file
end 
figName = strcat("noCollibrated-In-Metashap-TreeId-", string(i));
ShowBoxPlotNDVI_Sergi_InRange_Fatemeh(listSergioNDVI,i,figName)
end


