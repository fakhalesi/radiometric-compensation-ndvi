function [NDVI_Sensors]=ReadGroundTruthPistachio(treeID)
% Read the CSV file into a table
folder_path = '.\Dataset';   
filename = fullfile(folder_path,'Pistachio_Dataset.xlsx');

groundTruthPistachio = readtable(filename);

%Raw: 02.09.2024(1), 04.09.2024(2), 06.09.2024(3), 09.09.2024(4) - Cloumn: Date(1),TreeID(2),NDVI_Sensor(3) 
filteredTable=groundTruthPistachio(groundTruthPistachio.Tree_id==treeID,:);

NDVI_Sensors = filteredTable(:, 3);
