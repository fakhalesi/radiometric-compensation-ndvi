
function []=ReadAllPixelForEachTree(filename,tree_id,keyword)
% Define the filename

%    filename = fullfile('.\Dataset\all the pixels for each tree', ...
 %   'Vuelo 02.09.2024_DJI_202409021255_001_entresierra-1-sirora_noCalibrated_Ortho_pixeles.csv');
  % tree_id=1;
  
    % Define the new fixed text value for the added column
    pattern = '\d{2}\.\d{2}\.\d{4}';  % Pattern for a date in format dd.mm.yyyy
    matches = regexp(filename, pattern, 'match');

    treeDate = matches;  % Replace with the text you want
    disp('Display TreeDate');
    disp(treeDate);

    excelData = readtable(filename);

    % xDisplay the first few rows of the table
    disp('Display Tree_id');
    disp(num2str(tree_id));
    T_All=excelData(:, {'Tree_id','Irradiance', 'NDVI','RED','NIR'});
    T = T_All(T_All.Tree_id == tree_id, :);
    
    % Step 1: Replace the comma with a period
    text_data_corrected_NDVI = strrep(T.NDVI, ',', '.');
    text_data_corrected_Irradiance = strrep(T.Irradiance, ',', '.');
    %text_data_corrected_RED = strrep(T.RED, ',', '.');
    %text_data_corrected_NIR = strrep(T.NIR, ',', '.');
       
    % Step 2: Convert the corrected text to a double
    numeric_value_NDVI = str2double(text_data_corrected_NDVI);
    numeric_value_Irradiance = str2double(text_data_corrected_Irradiance);
    %numeric_value_RED = str2double(text_data_corrected_RED);
    %numeric_value_NIR = str2double(text_data_corrected_NIR);

    
    
    % Create a new column with the fixed text and the same number of rows as T
    tree_Date_column = repmat({treeDate}, height(T), 1);  % 'height(T)' gets the number of rows
    newTable = table(tree_Date_column,T.Tree_id,T.Irradiance,T.NDVI, T.RED, T.NIR,numeric_value_Irradiance,numeric_value_NDVI, 'VariableNames', {'Date','Tree_id','Irradiance_T', 'NDVI_T','RED_T','NIR_T','Irradiance', 'NDVI'});
    
    [isGuassianNDVI,muNDVI,sigmaNDVI]= guassianMeanSigma(numeric_value_NDVI);
    [isGuassianSI,muSI,sigmaSI]= guassianMeanSigma(numeric_value_Irradiance);
    
    statisticalTable = table(treeDate,T.Tree_id(1), isGuassianNDVI,muNDVI,sigmaNDVI,isGuassianSI,muSI,sigmaSI,'VariableNames', {'Date','Tree_id','isGuassian_NDVI', 'Mean_NDVI','Sdt_NDVI','isGuassian_SI', 'Mean_SI','Sdt_SI'});
   

    folderName = strcat('Results\',keyword);

    % Create the folder if it doesn't already exist
    if ~exist(folderName, 'dir')
        mkdir(folderName);
    end

    % Define the filename for the Excel file
    filenameOut =  strcat('.\',folderName,'\','Table_NDVI_Irradiance_TreeID_', num2str(tree_id),'.xlsx');
    
    sheetStatisticName = 'SheetStatistic';
    dateString = treeDate{1};
    dayPart = dateString(1:2);
    sheetTree = strcat('Sheet_',dayPart);

    % Check if the file exists
    if exist(filenameOut, 'file') == 2
        % File exists, get status and available sheets
        [status, sheets] = xlsfinfo(filenameOut); 
        disp(sheets); % Display existing sheet names
    
        % Proceed with further processing...
    
    
    % Step 2: If the file doesn't have the sheet, create it
    if ~isempty(status) && ~any(strcmp(sheetStatisticName, sheets))
        % If 'SheetStatistic' is not found, create it by writing dummy data
        disp(['Worksheet "' sheetStatisticName '" not found. Creating a new one...']);
        writetable(statisticalTable, filenameOut,'Sheet', sheetStatisticName);
        
        disp(['Worksheet "' sheetStatisticName '" created successfully.']);
    else
        disp(['Worksheet "' sheetStatisticName '" found.']);
   
    
    % Step 3: Now read the data from the sheet or continue with your code
    [~,~,existingData] = xlsread(filenameOut, sheetStatisticName);  % Read data from the sheet
    disp('Data read successfully.');


    % Read the current data from the sheet
    [~,~,existingData] = xlsread(filenameOut, sheetStatisticName);

    % Find the number of existing rows
    numRowsExisting = size(existingData, 1);

    % Step 3: Write the new data starting at the next available row
    % Write the new data starting from the next available row (after numRowsExisting)
    writeRange = ['A' num2str(numRowsExisting + 1)]; % Example: 'A5' if 4 rows exist
    
    statisticalTable2 = table(treeDate,T.Tree_id(1), isGuassianNDVI,muNDVI,sigmaNDVI,isGuassianSI,muSI,sigmaSI);
    % Convert the table to a cell array for display without headers
    statisticalData = table2cell(statisticalTable2);
    % Write the table to the Excel file
    writecell(statisticalData, filenameOut,'Sheet', sheetStatisticName, 'Range', writeRange);
        end
        writetable(newTable, filenameOut,'Sheet', sheetTree);
    else
     writetable(statisticalTable, filenameOut,'Sheet', sheetStatisticName);
     writetable(newTable, filenameOut,'Sheet', sheetTree);
    end
    
