function [eyDR, eyDN, eyFR, eyFN, fitresultFR, fitresultDR, fitresultFN, fitresultDN] = MDPI_ReadData(i)


% Graph setting
fontSize_axis= 10;
title_axis= 12;

mkdir '.\Results\IMG\Vegetation'
outputImage ='./Results/IMG/Vegetation/';

fprintf('------------  Sample Data: %d  ----------------',i);
counter= i;
sp=49-counter; % start
n=49-counter ; % number of sample
wv= 302;

selectStartRed=52; % Rang Red 500-800
selectEndRed=202; 
selectStartNIR=152; %Rang Near Infrared  700-1000
selectEndNIR=302;


filePattern1 = fullfile('.\Inputs','df_d_sp.dat'); 
% /////////////////////////   Dry Vegetation  \\\\\\\\\\\\\\\\\\\\
A=importdata(filePattern1); % A = importdata(filename) loads data into cells A
B=A.data(1:wv,2:(n+2));  % Row: select band from 400 nm to 960 nm, Coloumn: select 50 number of samples from different 


% Evaluate Reflection
Abs=B(:,(sp+1):(n+1)); % Select just one sample of leaf and evaluate its reflection in different bands
r1= 10.^Abs;
ref=1./r1;

XD = B(1,1):2:B(wv,1);

% ////////////////////////   Fresh Vegetation  \\\\\\\\\\\\\\\\\\\\
filePattern2 = fullfile('.\Inputs','df_f_sp.dat'); 
AA=importdata(filePattern2);
BB=AA.data(1:wv,2:(n+2));  

% Evaluate Reflection
Abss=BB(:,(sp+1):(n+1));  % Select just one sample of leaf and evaluate its reflection in different bands
r11= 10.^Abss;
reff=1./r11;

XF = BB(1,1):2:BB(wv,1);

% ////////////////////////   Show Graph  \\\\\\\\\\\\\\\\\\\\
close all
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
grid on
set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Dry Vegetation','Fresh Vegetation'},'Interpreter','latex',...
    'Location','northwest')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$\rho(\lambda) $','Interpreter','latex','FontSize',title_axis,'FontName','Time')

%Save the plot file in a jpeg format
print(string(strcat({outputImage},'DF.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'DF.fig')));
% ///////////////////  Select Specific Band R, NIR //////////////////////


eyDN=ref(selectStartNIR:selectEndNIR,:);
eyDR=ref(selectStartRed:selectEndRed,:);

eyFN=reff(selectStartNIR:selectEndNIR,:);
eyFR=reff(selectStartRed:selectEndRed,:);

exN=700:2:1000; 

%eyDN=ref(202:252,:);
%eyDR=ref(102:152,:);

%eyFN=reff(202:252,:);
%eyFR=reff(102:152,:);

%exN=800:2:900; 


% /////////////////// Near-Infrared Band Figure ////////////////
% Set up fittype and options.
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



%%%%%%%%%%%%%%%%%%%%% Draw Graph

figure('Name','Near Infrared')
FitHandleDN =plot(fitresultDN,exN,eyDN);
hold on

set(FitHandleDN(1),'Linestyle','-','color','r','LineWidth',3);  
set(FitHandleDN(2),'Linestyle','-.','color','b','LineWidth',2.5);

FitHandleFN = plot(fitresultFN,exN,eyFN);

set(FitHandleFN(1),'Linestyle','-','color','g','LineWidth',3);
set(FitHandleFN(2),'Linestyle','--','color','k','LineWidth',2.5);
hold off
grid on   
set(gca,'FontName','Times','fontsize',fontSize_axis) 
legend({'Dry Vegetation','Dry Vegetation Fit Curve','Fresh Vegetation','Fresh Vegetation Fit Curve'},'Interpreter','latex',...
    'Location','southeast')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$\rho(\lambda) $','Interpreter','latex','FontSize',title_axis,'FontName','Time')


%xticks(ticks) sets the x-axis tick values, which are the locations along the x-axis where the tick marks appear.
%Specify ticks as a vector of increasing values;
%xticks([700 720 740 760 780 800 820 840 860 880 900 920 940 960 980]); 

%xticklabels(labels) sets the x-axis tick labels for the current axes.
%Specify labels as a string array or a cell array of character vectors;
%xticklabels({'700', '720', '740', '760', '780','800', '820', '840', '860', '880', '900','920', '940', '960', '980'}) 

%Save the file into jpg format
print(string(strcat({outputImage},'DF_NIR_R.jpg')),'-djpeg');
savefig(string(strcat({outputImage},'DF_NIR_R.fig')));
%%%%%%%%%%%%%%%%%%%
% /////////////////// Red Band Figure ////////////////
%exR=600:2:700;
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


%%%%%%%%%%%%Figure
figure('Name','Red')
FitHandleDR = plot(fitresultDR,exR,eyDR);
set(FitHandleDR(1),'Linestyle','-','color','r','LineWidth',3);
set(FitHandleDR(2),'Linestyle','-.','color','b','LineWidth',2.5);

hold on
FitHandleFR =plot(fitresultFR,exR,eyFR);
set(FitHandleFR(1),'Linestyle','-','color','g','LineWidth',3);
set(FitHandleFR(2),'Linestyle','--','color','k','LineWidth',2.5);
hold off
grid on

set(gca,'FontName','Times','fontsize',fontSize_axis)
legend({'Dry Vegetation','Dry Vegetation Fit Curve','Fresh Vegetation','Fresh Vegetation Fit Curve'},'Interpreter','latex',...
    'Location','northwest')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$\rho(\lambda) $','Interpreter','latex','FontSize',title_axis,'FontName','Time')
%xticks([500 520 540 560 580 600 620 640 660 680 700 720 740 760 780]);
%xticklabels({'500', '520', '540', '560', '580','600', '620', '640', '660', '680', '700','720', '740', '760', '780'})
%Save 
%print('Dry_and_fresh_vegetaion_red_band_reflection.esp','-depsc')
print(string(strcat({outputImage},'DF_R.jpg')),'-djpeg');
savefig(string(strcat({outputImage},'DF_R.fig')));
%%%%%%%%%%%%%%%%%%%%%%




