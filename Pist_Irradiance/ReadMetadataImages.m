


outputFileName = 'output_table_Irradiance_TreeId_1_R.xlsx';

headerAll={'Date','meanIrradiance','stdIrradiance','unCertanityIrradiance','chisqIrradiance','meanSensorGain','stdSensorGain','uncertanitySensorGain','chisqSensorGain','meanSensorGainAdjustment','stdSensorGainAdjustment','uncertanitySensorGainAdjustment','chisqSensorGainAdjustment'}; 

dataTableTotal= table();    
dataTableTotal= [dataTableTotal; headerAll];

CoverageFactor=3;

for j=1:4

    sensorGainAdjustmentValues=[];
    irradianceValues=[];
    sensorGainValues=[];
    fileNames = {}; 

    folderPath = 'C:\Users\Fatemeh\Downloads\';

    if(j==4)
        date=9;
    else
        date=j*2;
    end

    SheetNo=strcat('Sheet_0',string(date));
    
    folderPath=strcat(folderPath,'0',string(date),'\');

    % Get a list of all files in the folder ending with 'R.TIF'
    fileList = dir(fullfile(folderPath, '*_R.TIF'));


    % Loop through each file and read its metadata using exiftool
    for i = 1:length(fileList)
        % Get the full path of the file
        filePath = fullfile(folderPath, fileList(i).name);
        
        % Construct the exiftool command to extract XMP metadata
        cmd = sprintf('exiftool -XMP:all "%s"', filePath);
        
        % Execute the command and capture the output
        [status, result] = system(cmd);
    
            fileNames{end+1}=fileList(i).name;
        % Extract irradiance and sensor-gain values using regular expressions
            sensorGainAdjustment = regexp(result, 'Sensor Gain Adjustment\s*:\s*([\d\.]+)', 'tokens', 'once');
            sensorGainAdjustmentValues(length(sensorGainAdjustmentValues)+1)=str2double(sensorGainAdjustment{1});
    
            irradiance = regexp(result, 'Irradiance\s*:\s*([\d\.]+)', 'tokens', 'once');
            irradianceValues(length(irradianceValues)+1) = str2double(irradiance{1});
            
            sensorGain = regexp(result, 'Sensor Gain\s*:\s*([\d\.]+)', 'tokens', 'once');
            sensorGainValues(length(sensorGainValues)+1) = str2double(sensorGain{1});
        
        
    
        % Check if the command executed successfully
        if status == 0
            fprintf('Metadata for file: %s\n', fileList(i).name);
            disp(result);
        else
            fprintf('Failed to read metadata for file: %s\n', fileList(i).name);
        end
    end


% Create a table
dataTable = table(fileNames', irradianceValues', sensorGainValues',sensorGainAdjustmentValues','VariableNames', {'FileName', 'Irradiance', 'SensorGain','SensorGainAdjustment'});

% Write the table to Excel
writetable(dataTable, outputFileName,'Sheet',SheetNo);

[meanIrrad,stdIrrad,uncertanityIrrad,chisIrrad] = MeanStdUncertanity(irradianceValues,CoverageFactor);
[meanSensorGain,stdSensorGain,uncertanitySensorGain,chisSensorGain] = MeanStdUncertanity(sensorGainValues,CoverageFactor);
[meanSensorGainAdj,stdSensorGainAdj,uncertanitySensorGainAdj,chisSensorGainAdj] = MeanStdUncertanity(sensorGainAdjustmentValues,CoverageFactor);


row1 ={strcat('0',string(date)),meanIrrad,stdIrrad,uncertanityIrrad,chisIrrad,meanSensorGain,stdSensorGain,uncertanitySensorGain,chisSensorGain,meanSensorGainAdj,stdSensorGainAdj,uncertanitySensorGainAdj,chisSensorGainAdj} ;
dataTableTotal= [dataTableTotal;row1]; 

end

writetable(dataTableTotal,outputFileName,'Sheet','Main_All'); 