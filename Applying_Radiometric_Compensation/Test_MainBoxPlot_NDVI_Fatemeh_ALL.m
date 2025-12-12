close all
%keyword = '_Calibrated_';
%keyword = '_noCalibrated_';
%folder_path = strcat('..\Results\',keyword);
folder_path='..\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh\';


file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names
excel_files = file_names(endsWith(file_names, {'.xls', '.xlsx'}, 'IgnoreCase', true));

%tree_ID=1;

for i = 1: length(excel_files)
   
    disp(excel_files{i})
    result=extractBetween(excel_files{i}, 'Fatemeh_', '.xlsx');
   
    % Extract the last number using regex
    tree_ID = regexp(result, '(\d+)$', 'match'); 

    % Convert from cell to numeric
    tree_ID_num = str2double(tree_ID{1});

    % Display the result
    disp(tree_ID_num);

    result2=strrep(result, '_', '-');
    figureName = string(result2);
    ShowBoxPlotNDVI_Fatemeh(strcat(folder_path,excel_files{i}),tree_ID_num,figureName)
  
end

