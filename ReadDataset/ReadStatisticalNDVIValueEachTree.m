folder_path = '.\Dataset\statistics for each tree';   % Replace with the actual folder path
file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names

% Filter file names that contain the keyword '_Calibrated_'
%keyword = '_Calibrated_';
keyword = '_noCalibrated_';

filtered_files = file_names(contains(file_names, keyword));
 T = table();
% Display the filtered file names
for i = 1:length(filtered_files)
    disp(filtered_files{i});
    
    % Read the CSV file into a table
    filename = fullfile(folder_path,filtered_files{i});
    statisticalDataTree = readtable(filename);

    % Display the first few rows of the table
    disp('First few rows of the data:');
    disp(head(statisticalDataTree));
    newTable=statisticalDataTree(:, {'Tree_id', 'Mean_NDVI','Stdev_NDVI'});
    
    % Define the new fixed text value for the added column
    pattern = '\d{2}\.\d{2}\.\d{4}';  % Pattern for a date in format dd.mm.yyyy
    matches = regexp(filename, pattern, 'match');

    fixed_text = matches;  % Replace with the text you want
    
    % Create a new column with the fixed text and the same number of rows as T
    new_column = repmat({fixed_text}, height(newTable), 1);  % 'height(T)' gets the number of rows
    newTable = [table(new_column, 'VariableNames', {'NewColumnName'}) newTable];
    T = [T;newTable];
end

% Concatenate the base string with the keyword
merged_string_output_file = ['ndvi_uncertainty', keyword,'per_day','.xlsx'];

% Save the updated table to a new Excel file
writetable(T, merged_string_output_file);