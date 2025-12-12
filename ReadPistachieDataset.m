function [Red,NIR] = ReadPistachioDataset()


% Load the Excel file

filePattern = fullfile('.\Inputs','PistachioDataset.xlsx');
data = readtable(filePattern);

% Display the first few rows of the data
disp(data);
Red= data.Red_BeforeCalibration_(2:end);
NIR=data.NIR_BeforeCalibration_(2:end);