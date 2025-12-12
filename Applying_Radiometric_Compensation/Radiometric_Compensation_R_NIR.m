%function []=Radiometric_Compensation_R_NIR()

%keyword = '_Calibrated_';
keyword = '_noCalibrated_';
folder_path = strcat('..\ReadDataset\Results\',keyword);

file_info = dir(folder_path);      % Get information about the files and folders
file_info = file_info(~[file_info.isdir]);  % Exclude directories
file_names = {file_info.name};     % Extract file names


%for i = 1:length(file_names)
i=1;
    disp(file_names{i})
    filename = fullfile(folder_path,file_names{i});
    disp('----------- File name -----------')
    disp(filename)


    sheetName = 'Sheet_02';  % Specify the sheet name or index


    data = readtable(filename,'Sheet', sheetName);

    % Display the first few rows of the table
    %disp('First few rows of the data:');
    %disp(head(statisticalDataTree));
    newTable=data(:, {'RED_T', 'NIR_T','Irradiance'});
    Camera_Red = newTable.RED_T./newTable.Irradiance;
    Camera_NIR= newTable.NIR_T./newTable.Irradiance;
    [Ref_Red,Ref_NIR]= Evaulation_R_NIR_Camera_Datasheet(newTable.RED_T,newTable.NIR_T,newTable.Irradiance); 

    data.Camera_Red = Camera_Red;
    data.Camera_NIR = Camera_NIR;

    data.Ref_Red = Ref_Red;
    data.Ref_NIR = Ref_NIR;

    writetable(data, filename, 'Sheet', sheetName, 'WriteMode', 'overwrite');

%end
