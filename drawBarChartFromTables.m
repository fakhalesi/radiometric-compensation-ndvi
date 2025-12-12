function []= drawBarChartFromTables(titleChart,dataTableTotalADFL,dataTableTotalAHFL,dataTableTotalADDL,dataTableTotalAHDL,dataTableTotalAMFL,dataTableTotalAMDL)

[minTADFLdg,unTADFLdg,NDVIADFL] = getRangNDVI(dataTableTotalADFL{2,7},dataTableTotalADFL{2,9});

[minTAHFLdg,unTAHFLdg,NDVIAHFL] = getRangNDVI(dataTableTotalAHFL{2,7},dataTableTotalAHFL{2,9});

[minTADDLdg,unTADDLdg,NDVIADDL] = getRangNDVI(dataTableTotalADDL{2,7},dataTableTotalADDL{2,9});

[minTAHDLdg,unTAHDLdg,NDVIAHDL] = getRangNDVI(dataTableTotalAHDL{2,7},dataTableTotalAHDL{2,9});

[minTAMFLdg,unTAMFLdg,NDVIAMFL] = getRangNDVI(dataTableTotalAMFL{2,7},dataTableTotalAMFL{2,9});

[minTAMDLdg,unTAMDLdg,NDVIAMDL] = getRangNDVI(dataTableTotalAMDL{2,7},dataTableTotalAMDL{2,9});

titleAfterQuantiz=titleChart;
yLabels={'DA','HA','MA','DA','HA','MA'};
xLabel='NDVI';

EnergyDg=[1  minTADFLdg  unTADFLdg unTADFLdg
          2  minTAHFLdg  unTAHFLdg unTAHFLdg
          3  minTAMFLdg  unTAMFLdg unTAMFLdg
          4  minTADDLdg  unTADDLdg unTADDLdg
          5  minTAHDLdg  unTAHDLdg unTAHDLdg
          6  minTAMDLdg  unTAMDLdg unTAMDLdg];

drawBarChart(EnergyDg(:,2:4), yLabels, xLabel,titleAfterQuantiz)
