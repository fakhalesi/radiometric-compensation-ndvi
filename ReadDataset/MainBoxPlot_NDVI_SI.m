
keyword = '_Calibrated_';
%keyword = '_noCalibrated_';
folder_path = strcat('.\Results\',keyword);

file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names

% Display the filtered file names , length(file_names), length(file_names)
for i = 1:length(file_names)
    disp(file_names{i})
    filename = fullfile(folder_path,file_names{i});
    disp('----------- File name -----------')
    disp(filename)
    ShowBoxPlotNDVI(filename,keyword,str2double(filename(end-5)))
  %  ShowBoxPlotSI(filename,keyword,str2double(filename(end-5)))
end

%%{
%keyword = '_Calibrated_';
keyword = '_noCalibrated_';
folder_path = strcat('.\Results\',keyword);

file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names

% Display the filtered file names
for i = 1:length(file_names)
    disp(file_names{i})
    filename = fullfile(folder_path,file_names{i});
    disp(filename)
    ShowBoxPlotNDVI(filename,keyword,str2double(filename(end-5)))
  % ShowBoxPlotSI(filename,keyword,str2double(filename(end-5)))
end
%%}