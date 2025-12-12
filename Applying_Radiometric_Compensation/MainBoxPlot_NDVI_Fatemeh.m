close all
%keyword = '_Calibrated_';
%keyword = '_noCalibrated_';
%folder_path = strcat('..\Results\',keyword);
folder_path='..\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh';


file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names

% Display the filtered file names , length(file_names), length(file_names)
for i = 1:length(file_names)
   % i=1; 
   % disp(file_names{i})
   %NDVI_Pistachio_CalibratedPoly1_Fatemeh  ,, NDVI_Pistachio_Calibrated_Fatemeh_TreeID_
    xlsxName=strcat('NDVI_Pistachio_Calibrated_Fatemeh_TreeID_',num2str(i),'.xlsx');
    filename = fullfile(folder_path,file_names{i});
    disp('----------- File name -----------')
    disp(filename)
    ShowBoxPlotNDVI_Fatemeh(filename,i,"Calibrated-Fatemeh")
  
end

