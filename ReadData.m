function [eyDR, eyDN, eyFR, eyFN, fitresultFR, fitresultDR, fitresultFN, fitresultDN] = ReadData()

sp=49; % start
n=49 ; % number of sample
wv= 302;


selectStartRed=52; % Rang Red 500-800
selectEndRed=202; 
selectStartNIR=152; %Rang Near Infrared  700-1000
selectEndNIR=302;

% Graph setting
fontSize_axis= 10;
title_axis= 12;

mkdir '.\Results\IMG\Vegetation'
outputImage ='./Results/IMG/Vegetation/';

% /////////////////////////   Dry Vegetation  \\\\\\\\\\\\\\\\\\\\
A=importdata('df_d_sp.dat'); % A = importdata(filename) loads data into cells A
B=A.data(1:wv,2:(n+2));  % Row: select band from 400 nm to 1000 nm, Coloumn: select 50 number of samples from different 


% Evaluate Reflection
Abs=B(:,(sp+1):(n+1)); % Select just one sample of leaf and evaluate its reflection in different bands
r1= 10.^Abs;
ref=1./r1;

XD = B(1,1):2:B(wv,1);

% ////////////////////////   Fresh Vegetation  \\\\\\\\\\\\\\\\\\\\
AA=importdata('df_f_sp.dat');
BB=AA.data(1:wv,2:(n+2));  

% Evaluate Reflection
Abss=BB(:,(sp+1):(n+1));  % Select just one sample of leaf and evaluate its reflection in different bands
r11= 10.^Abss;
reff=1./r11;

XF = BB(1,1):2:BB(wv,1);

% ////////////////////////   Show Graph  \\\\\\\\\\\\\\\\\\\\

figure('Name','Fresh and Dry Leaves Reflection-')

% PlotDry Vegetation
for c = 1:(n-sp+1)
plot(XD,ref(:,c),'r','LineWidth',2)
hold on
end



% Plot Fresh Vegetation
for d = 1:(n-sp+1)
plot(XF,reff(:,d),'g','LineWidth',2)
hold on
end
hold off


set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Dry Vegetation','Fresh Vegetation'},'Interpreter','latex',...
    'Location','northwest')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$\rho(\lambda) $','Interpreter','latex','FontSize',title_axis,'FontName','Time')

%Save the plot file in a jpeg format
print(string(strcat({outputImage},'DF.jpg')),'-djpeg')


% ///////////////////  Select Specific Band R, NIR //////////////////////

eyDN=ref(selectStartNIR:selectEndNIR,:);
eyDR=ref(selectStartRed:selectEndRed,:);

eyFN=reff(selectStartNIR:selectEndNIR,:);
eyFR=reff(selectStartRed:selectEndRed,:);

exN=700:2:1000; 


% /////////////////// Near-Infrared Band Figure ////////////////
% Set up fittype and options.
% linearinterp
%ft = fittype( 'poly2' );
ft = fittype( 'linearinterp' );

%[XOut,YOut] = prepareCurveData(XIn,YIn) transforms data, if necessary, for curve fitting with the fit function. 
[xDataDN, yDataDN] = prepareCurveData( exN, eyDN );  
[xDataFN, yDataFN] = prepareCurveData( exN, eyFN );

% Fit model to data for the dry and fresh leaf.
[fitresultDN, gofD] = fit( xDataDN, yDataDN, ft );
[fitresultFN, gofF] = fit( xDataFN, yDataFN, ft );


disp('-----------------AREA Near Infrared---------------------')
areaNID = trapz (exN, fitresultDN(exN));
areaNIF = trapz (exN, fitresultFN(exN));
fprintf('Dry: %d \n', areaNID);
fprintf('Fresh: %d \n', areaNIF);

figure('Name','Near Infrared')
FitHandleDN =plot(fitresultDN,exN,eyDN);
hold on

set(FitHandleDN(1),'Linestyle','-','color','r','LineWidth',2);  
set(FitHandleDN(2),'Linestyle','-.','color','b','LineWidth',1.5);

FitHandleFN = plot(fitresultFN,exN,eyFN);

set(FitHandleFN(1),'Linestyle','-','color','g','LineWidth',2);
set(FitHandleFN(2),'Linestyle','--','color','k','LineWidth',1.5);
hold off
   
set(gca,'FontName','Times','fontsize',fontSize_axis) 
legend({'Dry Vegetation','Dry Vegetation Fit Curve','Fresh Vegetation','Fresh Vegetation Fit Curve'},'Interpreter','latex',...
    'Location','southeast')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$\rho(\lambda) $','Interpreter','latex','FontSize',title_axis,'FontName','Time')


%xticks(ticks) sets the x-axis tick values, which are the locations along the x-axis where the tick marks appear.
%Specify ticks as a vector of increasing values;
%xticks([700 720 740 760 780 800 820 840 860 880 900 920 940 960 980 1000]); 
xticks([700 740 780 820 860 900 940 980 1000]); 

%xticklabels(labels) sets the x-axis tick labels for the current axes.
%Specify labels as a string array or a cell array of character vectors;
%xticklabels({'700', '720', '740', '760', '780','800', '820', '840', '860', '880', '900','920', '940', '960', '980'}) 
xticklabels({'700', '740', '780','820', '860', '900', '940', '980'}) 

%Save the file into jpg format
print(string(strcat({outputImage},'DF_NIR_R.jpg')),'-djpeg');

% /////////////////// Red Band Figure ////////////////
exR=500:2:800;

% Set up fittype and options.
%ft = fittype( 'poly4' );

ft = fittype( 'linearinterp' );
[xDataDR, yDataDR] = prepareCurveData( exR, eyDR );
[xDataFR, yDataFR] = prepareCurveData( exR, eyFR );

% Fit model to data.
[fitresultDR, gofDR] = fit( xDataDR, yDataDR, ft );
[fitresultFR, gofFR] = fit( xDataFR, yDataFR, ft );

disp('-----------------AREA Read---------------------')
areaRD = trapz (exR, fitresultDR(exR));
areaRF = trapz (exR, fitresultFR(exR));
fprintf('Dry: %d \n',areaRD);
fprintf('Fresh: %d \n',areaRF);

figure('Name','Red')
FitHandleDR = plot(fitresultDR,exR,eyDR);
set(FitHandleDR(1),'Linestyle','-','color','r','LineWidth',2);
set(FitHandleDR(2),'Linestyle','-.','color','b','LineWidth',1.5);

hold on
FitHandleFR =plot(fitresultFR,exR,eyFR);
set(FitHandleFR(1),'Linestyle','-','color','g','LineWidth',2);
set(FitHandleFR(2),'Linestyle','--','color','k','LineWidth',1.5);
hold off

set(gca,'FontName','Times','fontsize',fontSize_axis)
legend({'Dry Vegetation','Dry Vegetation Fit Curve','Fresh Vegetation','Fresh Vegetation Fit Curve'},'Interpreter','latex',...
    'Location','northwest')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$\rho(\lambda) $','Interpreter','latex','FontSize',title_axis,'FontName','Time')
xticks([500 540 580 620 660 700 740 780]);
xticklabels({'500', '540', '580', '620', '660', '700', '740', '780'})
%Save 
%print('Dry_and_fresh_vegetaion_red_band_reflection.esp','-depsc')
print(string(strcat({outputImage},'DF_R.jpg')),'-djpeg');

exRH=600:1:700;
exNH=800:1:900; 

figure('Name','FirstStep_NDVI_Dry_Leaf_Red(600,700)-NIR(800,900)')
ndviDry=(fitresultDN(exNH)-fitresultDR(exRH))./(fitresultDN(exNH)+fitresultDR(exRH));
histogram(ndviDry,8);
print(string(strcat({outputImage},'FirstStep_NDVI_Dry_Leaf.jpg')),'-djpeg');

figure('Name','FirstStep_NDVI_Fresh_Leaf_Red(600,700)-NIR(800,900)')
ndviFresh=(fitresultFN(exNH)-fitresultFR(exRH))./(fitresultFN(exNH)+fitresultFR(exRH));
histogram(ndviFresh,8);
print(string(strcat({outputImage},'FirstStep_NDVI_Fresh_Leaf.jpg')),'-djpeg');
