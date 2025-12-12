% Read data from the Excel file

%filePath = 'C:\Users\user\Documents\gl_nir_ndvi_nonzero.csv';
filePath = 'C:\Users\user\Documents\gl_red_ndvi_nonzero.csv';

%filePath='E:/GL_NDVI_Red_Rang.xlsx';
% Read only the first column of the CSV file
data = readmatrix(filePath); % Read the CSV file as a numeric matrix

%dataTable = readtable(filePath); % Read the data as a table
%data = table2array(dataTable);  % Convert to a numeric array

firstColumn = data(:, 3);    % Extract the first column

% Ensure values are numeric and remove NaNs or zeros (if needed)
firstColumn = firstColumn(~isnan(firstColumn) & firstColumn > 0); % Exclude NaNs and zeros

% Find unique values and sort them
uniqueValues = unique(firstColumn);
sortedValues = sort(uniqueValues);

% Check if there are at least two unique values
if length(sortedValues) < 2
    error('Not enough unique values to find the second minimum.');
else
    secondMin = sortedValues(2); % Second smallest value
    disp(['The second minimum value in the first column is: ', num2str(secondMin)]);

    firstMin = sortedValues(1); % Second smallest value
    disp(['The first minimum value in the first column is: ', num2str(firstMin)]);

    maxValue = sortedValues(end); % Second smallest value
    disp(['The maximum value in the first column is: ', num2str(maxValue)]);
end

%writematrix(sortedValues, 'gl_nir_ndvi_nonzero_sorted.xlsx');
writematrix(sortedValues, 'gl_red_ndvi_nonzero_sorted.xlsx');