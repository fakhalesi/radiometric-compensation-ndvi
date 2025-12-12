% Define the file name

folder_path='..\ReadDataset\Dataset\all the pixels for each tree\';

xlsxName = 'Vuelo 02.09.2024_DJI_202409021255_001_entresierra-1-sirora_noCalibrated_Ortho_pixeles.csv';
filename = fullfile(folder_path,xlsxName);
% Read the data from the CSV file
data = readtable(filename);  % Reading as a table

% Display the column names to check for exact match
disp(data.Properties.VariableNames);

% Convert 'X_Coordinate' and 'Y_Coordinate' to numeric, in case they are in cell format
checkX=str2double(data.X_Coordinate);
checkY=str2double(data.Y_Coordinate);

data.X_Coordinate = checkX;
data.Y_Coordinate = checkY;

% Define the target coordinates
targetX = str2double('-3.94539074');
%targetX =-394533099900655;

targetY = str2double('39.02979987');
%targetY =390297713071759;

% Find rows where X_Coordinate and Y_Coordinate match the target values
filteredData = data(abs(data.X_Coordinate - targetX) < 1e-6 & abs(data.Y_Coordinate - targetY) < 1e-6 & data.Tree_id==1, :);

% Display the filtered data
disp(filteredData);

% Check if filteredData is not empty
if ~isempty(filteredData)
    % Calculate the average for each numeric column in filteredData
    numericColumns = varfun(@isnumeric, filteredData, 'OutputFormat', 'uniform'); % Find numeric columns
    averages = mean(filteredData{:, numericColumns}, 1); % Calculate the mean for numeric columns

    % Display the averages with column names
    disp('Average of each numeric column in filteredData:');
    for i = 1:length(averages)
        fprintf('%s: %.4f\n', filteredData.Properties.VariableNames{numericColumns(i)}, averages(i));
    end
else
    disp('No data found for the given filter criteria.');
end