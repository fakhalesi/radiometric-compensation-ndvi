function [min,unNDVI,NDVI] = getRangNDVI(columnCellsNDVI,columnCellsunNDVI)

NDVI=cell2mat(columnCellsNDVI);
unNDVI=cell2mat(columnCellsunNDVI);
min=NDVI-unNDVI;
