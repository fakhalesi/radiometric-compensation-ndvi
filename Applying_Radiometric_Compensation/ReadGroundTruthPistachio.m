function [NDVI_Sensors]=ReadGroundTruthPistachio(TreeID)
% Read the CSV file into a table
%TreeID=1;
%Date=2;
folder_path = '';   
filename = fullfile(folder_path,'Pistachio_Dataset.xlsx');
%filename ='Pistachio_Dataset.xlsx';

groundTruthPistachio = readtable(filename);

%Raw_Date: 02.09.2024(1), 04.09.2024(2), 06.09.2024(3), 09.09.2024(4) - Cloumn: Date(1),TreeID(2),NDVI_Sensor(3) 
disp('ttttid')
disp(string(TreeID))
filteredTable=groundTruthPistachio(groundTruthPistachio.Tree_id==TreeID,:);

NDVI_Sensors = filteredTable(:, 3);
