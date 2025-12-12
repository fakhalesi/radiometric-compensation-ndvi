function [minTable,maxTable] = getMinMaxTabel(startRow,column,dataTable)

columnCells=dataTable{startRow:end,column};
minTable=min(cell2mat(columnCells));
maxTable=max(cell2mat(columnCells));
