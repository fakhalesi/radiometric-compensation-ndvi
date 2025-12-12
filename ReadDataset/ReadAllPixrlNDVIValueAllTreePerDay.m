

folder_path = '.\Dataset\all the pixels for each tree';   % Replace with the actual folder path
file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names

% Filter file names that contain the keyword '_Calibrated_'
keyword = '_Calibrated_';
%keyword = '_noCalibrated_';

filtered_files = file_names(contains(file_names, keyword));
%length(filtered_files)
for i = 1:length(filtered_files)
    disp(filtered_files{i});
    for j = 2:10
        disp(strcat('Tree_ID_',num2str(j)));
        filename = fullfile(folder_path,filtered_files{i});
        ReadAllPixelForEachTree(filename,j,keyword)
    end
end

keyword = '_noCalibrated_';

filtered_files = file_names(contains(file_names, keyword));
%length(filtered_files)
for i = 1:length(filtered_files)
    disp(filtered_files{i});
    for j = 1:10
        disp(strcat('Tree_ID_',num2str(j)));
        filename = fullfile(folder_path,filtered_files{i});
        ReadAllPixelForEachTree(filename,j,keyword)
    end
end



