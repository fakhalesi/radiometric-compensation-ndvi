
function [ratioRow,ratioColumns,ratioRowRed,ratioColumnsRed,ratioRowNIR,ratioColumnsNIR]= ReverseEngineeringPlot(input)

maxValueTransmission=1;
%maxValueWavelength= 2.5;
maxValueWavelength= 1000;
minValueWavelength= 500;

selectStartRed=499; % Rang Red 500-800
selectEndRed=801; 
selectStartNIR=699; %Rang Near Infrared  700-1000
selectEndNIR=1001;

[rows, columns] = find(input>0);
[totalRows, totalColumns] = size(input);

ratioRow = ((totalRows-rows)*maxValueTransmission)/totalRows;
%ratioColumns =((columns)*(maxValueWavelength))/totalColumns;
ratioColumns = minValueWavelength+(((columns)*(maxValueWavelength-minValueWavelength))/totalColumns);
indexsRED= find(ratioColumns>selectStartRed & ratioColumns<selectEndRed);
indexsNIR= find(ratioColumns>selectStartNIR & ratioColumns<selectEndNIR);

lnRed= length(indexsRED);
lnNIR= length(indexsNIR);

ratioRowRed=ratioRow(indexsRED);
ratioRowNIR=ratioRow(indexsNIR);
ratioColumnsRed=ratioColumns(indexsRED);
ratioColumnsNIR=ratioColumns(indexsNIR);