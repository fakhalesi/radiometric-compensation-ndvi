

folder_path='.\Results\NDVI_Pistachio_Calibrated_Fatemeh\';

resultsTable = table();

file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names
excel_files = file_names(endsWith(file_names, {'.xls', '.xlsx'}, 'IgnoreCase', true));
%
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

   

    for j = 1:4 % This loop is for different dates
    
  
    filename = fullfile(folder_path,excel_files{i});
    disp('----------- File name -----------')
    disp(filename)

    date=j*2;
    sheetName=strcat('Sheet_0',num2str(j*2));

    if(j==4)
     sheetName=strcat('Sheet_0',num2str(9));
     date=9;
    end

    disp('---------------------------------')
    disp(sheetName)
    data = readtable(filename,'Sheet', sheetName);
  
    newTable=data(:, {'CLNDVI'});

    clndvi_values = newTable.CLNDVI;

    % Compute statistics
    median_value = median(clndvi_values);
    Q1 = quantile(clndvi_values, 0.25); % First quartile (25th percentile)
    Q3 = quantile(clndvi_values, 0.75); % Third quartile (75th percentile)
    
    % Display results
    disp(['Median: ', num2str(median_value)]);
    disp(['Q1 (25th percentile): ', num2str(Q1)]);
    disp(['Q3 (75th percentile): ', num2str(Q3)]);
        
   % Create a new row for the table
    rmedian_value=round(median_value,2);
    rQ1=round(Q1,2);
    rQ3= round(Q3,2);
    newRow = table(tree_ID_num, date,rmedian_value, rQ1, rQ3);
        
   % Append the row to the results table
    resultsTable = [resultsTable; newRow];  

    end
end

resultsTable.Properties.VariableNames = {'TreeID','date' ,'Median', 'Q1', 'Q3'};

% Save the results to an Excel file
outputFilename = 'CLNDVI_Statistics.xlsx';
writetable(resultsTable, outputFilename);

