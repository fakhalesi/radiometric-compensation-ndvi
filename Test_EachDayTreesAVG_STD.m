filename = '.\ReadDataset\Dataset\all the pixels for each tree\Vuelo 09.09.2024_DJI_202409091133_001_entresierra-1-sirora_noCalibrated_Ortho_pixeles.csv';
 

data = readtable(filename);

% Convert NDVI column if it's a cell array
if iscell(data.NDVI)
    data.NDVI = str2double(data.NDVI); % Convert cell to numeric values
end

% Convert RED column if necessary
if iscell(data.RED)
    data.RED = str2double(data.RED);
end

% Now apply filtering
newTable = data(data.NDVI >= 0.4 & data.NDVI <= 0.9, {'RED', 'NIR', 'Irradiance', 'NDVI'});

% Compute statistics
aveIrradianceR = mean(data.RED);
stdIrradianceR = std(data.RED);
aveIrradianceNIR = mean(data.NIR);
stdIrradianceNIR = std(data.NIR);

disp(['Average Irradiance (RED): ', num2str(aveIrradianceR)]);
disp(['Standard Deviation (RED): ', num2str(stdIrradianceR)]);
disp(['Average Irradiance (NIR): ', num2str(aveIrradianceNIR)]);
disp(['Standard Deviation (NIR): ', num2str(stdIrradianceNIR)]);