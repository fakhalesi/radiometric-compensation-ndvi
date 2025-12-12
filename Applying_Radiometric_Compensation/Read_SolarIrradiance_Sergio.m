

    folder_path='..\ReadDataset\Results\_noCalibrated_';

    Whisker=20;
    
    xlsxName='Table_NDVI_Irradiance_TreeID_1.xlsx';
    filename = fullfile(folder_path,xlsxName);
    disp('----------- File name -----------')
    disp(filename)
    data = readtable(filename, 'Sheet', 'Sheet_02');
    data.Irradiance
    boxplot([data.Irradiance],'Labels',{'D02'},'Whisker', Whisker)