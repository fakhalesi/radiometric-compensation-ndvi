    
%{
%% Emulation For 8 Bit 
namesHR_P1={"HR_LP1","HR_UP1"}; namesDR_P1={"DR_LP1","DR_UP1"};
valuesHR_P1=[3.7911,3.8126]; valuesDR_P1=[7.9449,7.965];

namesHNIR_P1={"HNIR_LP1","HNIR_UP1"}; namesDNIR_P1={"DNIR_LP1","DNIR_UP1"};
valuesHNIR_P1=[7.1487,7.1891]; valuesDNIR_P1=[12.4814,12.5015];

namesHR_P2={"LP2","UP2"}; namesDR_P2={"LP2","UP2"};
valuesHR_P2=[-0.2117,0.1419]; valuesDR_P2=[-0.1426,0.1892];

namesHNIR_P2={"LP2","UP2"}; namesDNIR_P2={"LP2","UP2"};
valuesHNIR_P2=[-0.0969,0.3196]; valuesDNIR_P2=[-0.0655,0.1417];
%}
%{
%%% Emulation For 16 Bit 
namesHR_P1={"HR_LP1","HR_UP1"}; namesDR_P1={"DR_LP1","DR_UP1"};
valuesHR_P1=[973.65,979.09]; valuesDR_P1=[2041.7,2046.8];

namesHNIR_P1={"HNIR_LP1","HNIR_UP1"}; namesDNIR_P1={"DNIR_LP1","DNIR_UP1"};
valuesHNIR_P1=[1839.1,1849.3]; valuesDNIR_P1=[3207.9,3212.7];

namesHR_P2={"LP2","UP2"}; namesDR_P2={"LP2","UP2"};
valuesHR_P2=[-34.67,54.78]; valuesDR_P2=[-31.40,52.80];

namesHNIR_P2={"LP2","UP2"}; namesDNIR_P2={"LP2","UP2"};
valuesHNIR_P2=[-44.37,60.81]; valuesDNIR_P2=[-18.11,31.59];
%}
%{
%% Hybrid For 16 Bit _ Dry Atmospher 
namesHR_P1={"HR_LP1","HR_UP1"}; namesDR_P1={"DR_LP1","DR_UP1"};
valuesHR_P1=[]; valuesDR_P1=[2038.7,2060.3];

namesHNIR_P1={"HNIR_LP1","HNIR_UP1"}; namesDNIR_P1={"DNIR_LP1","DNIR_UP1"};
valuesHNIR_P1=[]; valuesDNIR_P1=[3224.3,3251.5];

namesHR_P2={"LP2","UP2"}; namesDR_P2={"LP2","UP2"};
valuesHR_P2=[]; valuesDR_P2=[-70.8119,-60.6501];

namesHNIR_P2={"LP2","UP2"}; namesDNIR_P2={"LP2","UP2"};
valuesHNIR_P2=[]; valuesDNIR_P2=[-188.1343,-175.8493];
%}
%% Hybrid For 16 Bit _ Dry, Humid  Atmospher 
namesHR_P1={"HR_LP1","HR_UP1"}; namesDR_P1={"DR_LP1","DR_UP1"};
valuesHR_P1=[483.43,487.85]; valuesDR_P1=[1017.60,1021.80];

namesHNIR_P1={"HNIR_LP1","HNIR_UP1"}; namesDNIR_P1={"DNIR_LP1","DNIR_UP1"};
valuesHNIR_P1=[921.21,929.04]; valuesDNIR_P1=[1604.40,1608.00];

namesHR_P2={"LP2","UP2"}; namesDR_P2={"LP2","UP2"};
valuesHR_P2=[0,0]; valuesDR_P2=[0,0];

namesHNIR_P2={"LP2","UP2"}; namesDNIR_P2={"LP2","UP2"};
valuesHNIR_P2=[0,0]; valuesDNIR_P2=[0,0];
%%{
% Dry

for r_p1 = 1:1  
    for r_p2 = 1:1
        for nir_p1 = 1:1  % P1
           for nir_p2 = 1:1 
             typeCurve=strcat(string(namesDR_P1(r_p1)),'_',string(namesDR_P2(r_p2)),'_',string(namesDNIR_P1(nir_p1)),'_',string(namesDNIR_P2(nir_p2)));
             disp('------TypeCurve--------')
             disp(string(typeCurve))
             Test_MainNDVI_MultipleRadiometricCurves(typeCurve,valuesDR_P1(r_p1),valuesDR_P2(r_p2),valuesDNIR_P1(nir_p1),valuesDNIR_P2(nir_p2));
           
           end
        end
    end
end

% Humid

for r_p1 = 1:1  
    for r_p2 = 1:1
        for nir_p1 = 1:1  % P1
           for nir_p2 = 1:1 
             typeCurve=strcat(string(namesHR_P1(r_p1)),'_',string(namesHR_P2(r_p2)),'_',string(namesHNIR_P1(nir_p1)),'_',string(namesHNIR_P2(nir_p2)));
             disp('------TypeCurve--------')
             disp(string(typeCurve))
             Test_MainNDVI_MultipleRadiometricCurves(typeCurve,valuesHR_P1(r_p1),valuesHR_P2(r_p2),valuesHNIR_P1(nir_p1),valuesHNIR_P2(nir_p2));
           
           end
        end
    end
end
%}
%{

% Dry

for r_p1 = 1:length(namesDR_P1)  
    for r_p2 = 1:length(namesDR_P2)
        for nir_p1 = 1:length(namesDNIR_P1)  % P1
           for nir_p2 = 1:length(namesDNIR_P2) 
             typeCurve=strcat(string(namesDR_P1(r_p1)),'_',string(namesDR_P2(r_p2)),'_',string(namesDNIR_P1(nir_p1)),'_',string(namesDNIR_P2(nir_p2)));
             disp('------TypeCurve--------')
             disp(string(typeCurve))
             Test_MainNDVI_MultipleRadiometricCurves(typeCurve,valuesDR_P1(r_p1),valuesDR_P2(r_p2),valuesDNIR_P1(nir_p1),valuesDNIR_P2(nir_p2))
           
           end
        end
    end
end

% Humid

for r_p1 = 1:length(namesHR_P1)  
    for r_p2 = 1:length(namesHR_P2)
        for nir_p1 = 1:length(namesHNIR_P1)  % P1
           for nir_p2 = 1:length(namesHNIR_P2) 
             typeCurve=strcat(string(namesHR_P1(r_p1)),'_',string(namesHR_P2(r_p2)),'_',string(namesHNIR_P1(nir_p1)),'_',string(namesHNIR_P2(nir_p2)));
             disp('------TypeCurve--------')
             disp(string(typeCurve))
             Test_MainNDVI_MultipleRadiometricCurves(typeCurve,valuesHR_P1(r_p1),valuesHR_P2(r_p2),valuesHNIR_P1(nir_p1),valuesHNIR_P2(nir_p2))
           
           end
        end
    end
end
%}