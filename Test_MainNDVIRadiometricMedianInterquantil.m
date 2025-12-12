
close all

mkdir '.\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh\statistics'
rootfolder='.\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh';


medianList=[];%
iqrList=[];%
q1List=[];%
q3List=[];%


filenamelist={}; 
datelist={};

 
headerAll={'FileName','Date','Median', 'IQR','Q1','Q3'}; 


dataTableTotalAHFL= table();    
dataTableTotalAHFL= [dataTableTotalAHFL; headerAll];


rootfolder='.\ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh';
file_info = dir(rootfolder);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names


for i = 1:length(file_names) % length(file_names) For tree id
disp(file_names{i})
filename = fullfile(rootfolder,file_names{i});
disp('----------- File name -----------')
disp(filename)
for j = 1:4 % This loop is for different dates
    date=num2str(j*2);
    sheetName=strcat('Sheet_0',num2str(j*2));
    if(j==4)
     sheetName=strcat('Sheet_0',num2str(9));
     date=num2str(9);
    end
    data = readtable(filename,'Sheet', sheetName);

    newArray1=data.CLNDVI;

    % Remove NaN values
    ndviArray = newArray1(~isnan(newArray1));

    median_value = median(ndviArray);

    % Calculate the interquartile range (IQR)

    Q1 = prctile(ndviArray, 25);
    Q3 = prctile(ndviArray, 75);
    iqr_value = Q3-Q1;
    
    medianList(length(medianList)+1)=median_value;
    q1List(length(q1List)+1)=Q1;
    q3List(length(q3List)+1)=Q3;
    iqrList(length(iqrList)+1)=iqr_value;
    filenamelist{end+1}=filename;
    datelist{end+1}=date;
    % Display the results
    fprintf('Median: %.2f\n', median_value);
    fprintf('Interquartile Range (IQR): %.2f\n', iqr_value);
end

end

% Create a table for results
results = table(filenamelist',datelist', medianList', iqrList',q1List',q3List', ...
    'VariableNames', headerAll);

% Write results to an Excel file
rootfolder='ReadDataset\Results\NDVI_Pistachio_Calibrated_Fatemeh';
filename = strcat(rootfolder,'\statistics\results.xlsx');
writetable(results, filename, 'Sheet', 1);
