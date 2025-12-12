folder_path = '.\Dataset\all the pixels for each tree';   % Replace with the actual folder path
file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names

% Filter file names that contain the keyword '_Calibrated_'
%keyword = '_Calibrated_';
keyword = '_noCalibrated_';

 filtered_files = file_names(contains(file_names, keyword));
 T = table();
 NDVI_List=[];
% Display the filtered file names
%for i = 1:length(filtered_files)
    for i = 1:1
    disp(filtered_files{i});
    
    % Read the CSV file into a table
    filename = fullfile(folder_path,filtered_files{i});
    statisticalDataTree = readtable(filename);

    % Display the first few rows of the table
    disp('First few rows of the data:');
    disp(head(statisticalDataTree));
    newTable=statisticalDataTree(:, {'Tree_id', 'NDVI'});
    
    % Define the new fixed text value for the added column
    pattern = '\d{2}\.\d{2}\.\d{4}';  % Pattern for a date in format dd.mm.yyyy
    matches = regexp(filename, pattern, 'match');

    fixed_text = matches;  % Replace with the text you want
    
    % Create a new column with the fixed text and the same number of rows as T
    new_column = repmat({fixed_text}, height(newTable), 1);  % 'height(T)' gets the number of rows
    newTable = [table(new_column, 'VariableNames', {'NewColumnName'}) newTable];
    T = [T;newTable];
    
    end




%text_data = '0,599163949489594';

% Step 1: Replace the comma with a period
text_data_corrected = strrep(T.NDVI, ',', '.');

% Step 2: Convert the corrected text to a double
numeric_value = str2double(text_data_corrected);


% Display the result
fprintf('Numeric value: %.15f\n', numeric_value);

% Calculate mean
data_mean = mean(numeric_value);

% Calculate standard deviation
data_std = std(numeric_value);

% Concatenate the base string with the keyword
merged_string_output_file = ['ndvi_uncertainty', keyword,'all_tree_all_days','.xlsx'];



% Save the updated table to a new Excel file
writetable(T, merged_string_output_file);



% Step 3: Define the output text file
output_text_file = 'mean_std_output.txt';  % Name of the text file

% Step 4: Open the text file for writing
fileID = fopen(output_text_file, 'w');

% Step 5: Write the mean and standard deviation into the text file
fprintf(fileID, 'Mean: %.4f\n', data_mean);
fprintf(fileID, 'Standard Deviation: %.4f\n', data_std);

% Step 6: Close the file
fclose(fileID);

disp('Mean and standard deviation saved to mean_std_output.txt');