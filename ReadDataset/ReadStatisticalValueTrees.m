% Define the filename

filename = fullfile('.\Dataset\statistics for each tree','Vuelo 02.09.2024_DJI_202409021255_001_entresierra-1-sirora_noCalibrated_Ortho_metricas.csv');

% Read the CSV file into a table
statisticalDataTree = readtable(filename);

% Display the first few rows of the table
disp('First few rows of the data:');
disp(head(statisticalDataTree));
newTable=statisticalDataTree(:, {'Tree_id', 'Mean_NDVI','Stdev_NDVI'});

% Define the new fixed text value for the added column
fixed_text = 'FixedValue';  % Replace with the text you want

% Create a new column with the fixed text and the same number of rows as T
new_column = repmat({fixed_text}, height(newTable), 1);  % 'height(T)' gets the number of rows
newTable = [table(new_column, 'VariableNames', {'NewColumnName'}) newTable];


pattern = '\d{2}\.\d{2}\.\d{4}';  % Pattern for a date in format dd.mm.yyyy
matches = regexp(filename, pattern, 'match');
