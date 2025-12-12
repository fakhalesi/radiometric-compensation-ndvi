    function [dataTableTotal]= ShowBoxPlot(uNDVIType,SNR,dataTableTotal,stepSize)

close all
fontSet= 12;
fontStare=20;
fonteBracket=8;
fontPart=14;

mkdir '.\ResultsPaper\IMG\BoxPlot'
outputImage ='./ResultsPaper/IMG/BoxPlot/';


rootPath = '.\ResultsPaper\'; 
%uNDVIType = 'NDVI_vs_Leaves'; 
leafTypeDry= '\DryLeaf'; 
leafTypeFresh= '\FreshLeaf';
MixAir= '\MixAir';


fileNameADDL = '\MDPI_NDVI_Details_ADDL'; 
fileNameADFL = '\MDPI_NDVI_Details_ADFL'; 
fileNameAHDL = '\MDPI_NDVI_Details_AHDL'; 
fileNameAHFL = '\MDPI_NDVI_Details_AHFL'; 
fileNameAMDL = '\MDPI_NDVI_Details_AMDL'; 
fileNameAMFL = '\MDPI_NDVI_Details_AMFL';      
if(SNR>0)
fileNameADDL = string(strcat(fileNameADDL,'_',num2str(SNR),'.xlsx')); 
fileNameADFL = string(strcat(fileNameADFL,'_',num2str(SNR),'.xlsx'));  
fileNameAHDL = string(strcat(fileNameAHDL,'_',num2str(SNR),'.xlsx')); 
fileNameAHFL = string(strcat(fileNameAHFL,'_',num2str(SNR),'.xlsx'));  
fileNameAMDL = string(strcat(fileNameAMDL,'_',num2str(SNR),'.xlsx')); 
fileNameAMFL = string(strcat(fileNameAMFL,'_',num2str(SNR),'.xlsx')); 
else
fileNameADDL = string(strcat(fileNameADDL,'.xlsx')); 
fileNameADFL = string(strcat(fileNameADFL,'.xlsx'));  
fileNameAHDL = string(strcat(fileNameAHDL,'.xlsx')); 
fileNameAHFL = string(strcat(fileNameAHFL,'.xlsx'));  
fileNameAMDL = string(strcat(fileNameAMDL,'.xlsx')); 
fileNameAMFL = string(strcat(fileNameAMFL,'.xlsx'));  
end

% DryLeaf
str1=strcat(rootPath,uNDVIType);
str2=strcat(str1,leafTypeDry);
str3=strcat(str2,fileNameADDL);
str4=strcat(str2,fileNameAHDL);
filePathADDL=string(str3);
filePathAHDL=string(str4);

% FreshLeaf
str1=strcat(rootPath,uNDVIType);
str2=strcat(str1,leafTypeFresh);
str31=strcat(str2,fileNameADFL);
str41=strcat(str2,fileNameAHFL);
filePathADFL=string(str31);
filePathAHFL=string(str41);

% Mixed Aire
str1=strcat(rootPath,uNDVIType);
str2=strcat(str1,MixAir);
str32=strcat(str2,fileNameAMDL);
str42=strcat(str2,fileNameAMFL);
filePathAMDL=string(str32);
filePathAMFL=string(str42);

% Read the table from the file
myTableADDL = readtable(filePathADDL);
myTableAHDL = readtable(filePathAHDL);
myTableADFL = readtable(filePathADFL);
myTableAHFL = readtable(filePathAHFL);
%myTableAMDL = readtable(filePathAMDL);
%myTableAMFL = readtable(filePathAMFL);


% Display the table
disp(myTableADDL);

columnDataADDL = myTableADDL.dgCLNDVI;
columnDataAHDL = myTableAHDL.dgCLNDVI;
columnDataADFL = myTableADFL.dgCLNDVI;
columnDataAHFL = myTableAHFL.dgCLNDVI;
%columnDataAMDL = myTableAMDL.dgNdviListFL;
%columnDataAMFL = myTableAMFL.dgNdviListFL;

%{

% Display the extracted column
disp('------- length(columnDataADDL) ---------------')
disp(length(columnDataADDL));
disp('-------- length(columnDataAMDL) --------------')
disp(length(columnDataAMDL));

no= length(columnDataAHDL)-1;
if((20 +no)<length(columnDataAMDL))
cDataAMDL= columnDataAMDL(20:20+no,:);
cDataAMFL= columnDataAMFL(20:20+no,:);
else
cDataAMDL= columnDataAMDL();
cDataAMFL= columnDataAMFL();
end
%}
%cDataAMDL= columnDataAMDL();
%cDataAMFL= columnDataAMFL();

[pAD,hAD,stateAD] = ranksum(columnDataADDL,columnDataADFL,'alpha',0.0001,'method','approximate','tail','both');
[pAH,hAH,stateAH] = ranksum(columnDataAHDL,columnDataAHFL,'alpha',0.0001,'method','approximate','tail','both');
%[pAM,hAM,stateAM] = ranksum(cDataAMDL,cDataAMFL,'alpha',0.0001,'method','approximate','tail','both');

yLimMin1=min(min([columnDataADDL,columnDataADFL,columnDataAHDL,columnDataAHFL]));
%yLimMin2=min(min([cDataAMDL,cDataAMFL]));
%yLimMin=min(yLimMin1,yLimMin2);
yLimMin=yLimMin1-0.01;
%yLimMax=0.02+max(max([columnDataADDL,columnDataADFL,columnDataAHDL,columnDataAHFL,cDataAMDL,cDataAMFL]));
yLimMax1=max(max([columnDataADDL,columnDataADFL,columnDataAHDL,columnDataAHFL]));
%yLimMax2=max(max([cDataAMDL,cDataAMFL]));
%yLimMax=max(yLimMax1,yLimMax2);
yLimMax=yLimMax1+0.01;
ylim([yLimMin yLimMax]);
yLimMax
yLimMin

yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));

stare4='****';
Whisker=20;

subplot(1,3,1)

boxplot([columnDataADDL,columnDataADFL,],'Labels',{'DL','FL'},'Whisker', Whisker)
set(findobj(gca,'type','line'),'linew',1.7)
set(gca,'FontName','Times','LineWidth',1,'FontWeight','bold','FontSize',fontSet) 
%yLimMin = min(min([columnDataADDL,columnDataADFL]));
%yLimMax = max(max([columnDataADDL,columnDataADFL]));
%ylim([yLimMin, yLimMax]);

aD=(yLimMax - yLimMin)/18;
bracket1=drawbrace([-0.00 yLimMax+0.001], [2.45 yLimMax+0.001], fonteBracket, 'Color', '#7F00FF');
text(0.79, yLimMax+aD,stare4,'Color', '#780dde','FontSize',fontStare,'FontWeight','bold')
text(1.09,yLimMin-(1.5*aD),'(I)','FontSize',fontPart,'FontName','Times','FontWeight','bold')
fontPart1=12;
h=text(-1.25,yLimMin+((yLimMax - yLimMin)/2),'NDVI','FontSize',fontPart1,'FontName','Times','FontWeight','bold');
set(h,'Rotation',90);
xlim([0,Inf]);
ylim([yLimMin yLimMax]);

yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));

set(bracket1,'clipping', 'off','linewidth',2)
grid on  

subplot(1,3,2)
boxplot([columnDataAHDL,columnDataAHFL],'Labels',{'DL','FL'},'Whisker', Whisker)
%title('Humid-Hazy AT','Interpreter','latex','FontSize',title_axis,'FontName','Time')
set(findobj(gca,'type','line'),'linew',1.7)
set(gca,'FontName','Times','LineWidth',1,'FontWeight','bold','FontSize',fontSet)  
%yLimMin = min(min([columnDataAHDL,columnDataAHFL]));
%yLimMax = max(max([columnDataAHDL,columnDataAHFL]));
%ylim([yLimMin, yLimMax]);
aH=(yLimMax - yLimMin)/18;
bracket1=drawbrace([-0.00 yLimMax+0.001], [2.45 yLimMax+0.001], fonteBracket, 'Color', '#7F00FF');
text(0.79, yLimMax+aH,stare4,'Color', '#780dde','FontSize',fontStare,'FontWeight','bold')
text(1.09,yLimMin-(1.5*aH),'(II)','FontSize',fontPart,'FontName','Times','FontWeight','bold')
xlim([0,Inf]);
ylim([yLimMin yLimMax]);

yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));

set(bracket1,'clipping', 'off','linewidth',2)
%{
grid on

subplot(1,3,3)
boxplot([cDataAMDL,cDataAMFL],'Labels',{'DL','FL'},'Whisker', Whisker)

set(gca,'FontName','Times','LineWidth',1,'FontWeight','bold','FontSize',12) 
%yLimMin = min(min([cDataAMDL,cDataAMFL]));
%yLimMax = max(max([cDataAMDL,cDataAMFL]));
%ylim([yLimMin, yLimMax]);

set(findobj(gca,'type','line'),'linew',1.7)
set(gca,'FontName','Times','LineWidth',1,'FontWeight','bold','FontSize',fontSet)
bracket1=drawbrace([-0.00 yLimMax+0.001], [2.45 yLimMax+0.001], fonteBracket, 'Color', '#7F00FF');
aM=(yLimMax - yLimMin)/18;
text(0.79, yLimMax+aM,stare4,'Color', '#780dde','FontSize',fontStare,'FontWeight','bold')
text(1.09,yLimMin-(1.5*aM),'(III)','FontSize',fontPart,'FontName','Times','FontWeight','bold')
xlim([0,Inf]);
ylim([yLimMin, yLimMax]);

yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));
%}
set(bracket1,'clipping', 'off','linewidth',2)
grid on

first_QP=0.25;
third_QP=0.75;

yLimMin1=min(min([columnDataADDL,columnDataADFL,columnDataAHDL,columnDataAHFL]));
%yLimMin2=min(min([cDataAMDL,cDataAMFL]));
%yLimMin=min(yLimMin1,yLimMin2);
yLimMin=yLimMin1;

row1 = {uNDVIType,'AD_DL',SNR,pAD,num2str(hAD),num2str(stateAD.ranksum),num2str(stateAD.zval),num2str(median(columnDataADDL)),num2str(quantile(columnDataADDL, first_QP)),num2str(quantile(columnDataADDL, third_QP)),filePathADDL}; 
row11 = {uNDVIType,'AD_FL',SNR,pAD,num2str(hAD),num2str(stateAD.ranksum),num2str(stateAD.zval),num2str(median(columnDataADFL)),num2str(quantile(columnDataADFL, first_QP)),num2str(quantile(columnDataADFL, third_QP)),filePathADFL}; 

row2 = {uNDVIType,'AH_DL',SNR,pAH,num2str(hAH),num2str(stateAH.ranksum),num2str(stateAH.zval),num2str(median(columnDataAHDL)),num2str(quantile(columnDataAHDL, first_QP)),num2str(quantile(columnDataAHDL, third_QP)),filePathAHDL}; 
row21 = {uNDVIType,'AH_FL',SNR,pAH,num2str(hAH),num2str(stateAH.ranksum),num2str(stateAH.zval),num2str(median(columnDataAHFL)),num2str(quantile(columnDataAHFL, first_QP)),num2str(quantile(columnDataAHFL, third_QP)),filePathAHFL}; 
%{
row3 = {uNDVIType,'AM_DL',SNR,pAM,num2str(hAM),num2str(stateAM.ranksum),num2str(stateAM.zval),num2str(median(cDataAMDL)),num2str(quantile(cDataAMDL, first_QP)),num2str(quantile(cDataAMDL, third_QP)),filePathAMDL}; 
row31 = {uNDVIType,'AM_FL',SNR,pAM,num2str(hAM),num2str(stateAM.ranksum),num2str(stateAM.zval),num2str(median(cDataAMFL)),num2str(quantile(cDataAMFL, first_QP)),num2str(quantile(cDataAMFL, third_QP)),filePathAMFL}; 
dataTableTotal= [dataTableTotal;row1;row11;row2;row21;row3;row31]; 
%}
dataTableTotal= [dataTableTotal;row1;row11;row2;row21]; 

print(string(strcat({outputImage},strcat('boxplot_',uNDVIType,'_',num2str(SNR)),'.png')),'-dpng', '-r600')
savefig(string(strcat({outputImage},strcat(strcat('boxplot_',uNDVIType,'_',num2str(SNR)),'.fig'))));

disp( axis)
disp( yLimMin)
disp( yLimMax)
%disp( aM)