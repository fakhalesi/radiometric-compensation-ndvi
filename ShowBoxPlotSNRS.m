function [dataTableTotal]= ShowBoxPlotSNRS(uNDVIType,dataTableTotal,stepSize)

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

numBox=1;
SNR=40;



for i = 1:3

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


[pAD,hAD,stateAD] = ranksum(columnDataADDL,columnDataADFL,'alpha',0.0001,'method','approximate','tail','both');
[pAH,hAH,stateAH] = ranksum(columnDataAHDL,columnDataAHFL,'alpha',0.0001,'method','approximate','tail','both');

yLimMin1=min(min([columnDataADDL,columnDataADFL,columnDataAHDL,columnDataAHFL]));

yLimMin=yLimMin1-0.01;

yLimMax1=max(max([columnDataADDL,columnDataADFL,columnDataAHDL,columnDataAHFL]));

yLimMax=yLimMax1+0.023;



ylim([yLimMin yLimMax]);
yLimMax
yLimMin

yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));

stare4='****';
Whisker=20;

subplot(1,3,numBox)
numBox=numBox+1;

boxplot([columnDataADDL,columnDataADFL,columnDataAHDL,columnDataAHFL],'Labels',{'ADDL','ADFL','AHDL','AHFL'},'Whisker', Whisker)
set(findobj(gca,'type','line'),'linew',1.7)
set(gca,'FontName','Times','LineWidth',1,'FontWeight','bold','FontSize',fontSet) 

disp(['------------------------ aD 888888888888888888888888 -------------------------------- ', num2str(i)]);

if i==1
aD=(yLimMax - yLimMin)/16;
hf=aD*16+yLimMin;
yLimMaxFirst=yLimMax;
end

if yLimMax>yLimMaxFirst
    h=hf+(yLimMax-yLimMaxFirst);
else
    h=hf+(yLimMaxFirst-yLimMax)+0.001;
end

if SNR==40

bracket1=drawbrace([-0.00 h+0.009], [2*2.35 h+0.009], fonteBracket, 'Color', '#7F00FF');
text(1.37, h+0.027,stare4,'Color', '#780dde','FontSize',fontStare,'FontWeight','bold')
text(-1,yLimMin-(aD*4.5),'(I)','FontSize',fontPart,'FontName','Times','FontWeight','bold')
fontPart1=12;
h=text(-2,yLimMin+((yLimMax - yLimMin)/2)-0.035,'NDVI','FontSize',fontPart1,'FontName','Times','FontWeight','bold');
set(h,'Rotation',90);
xlim([0,Inf]);
ylim([yLimMin yLimMax]);

yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));

elseif SNR==50
bracket1=drawbrace([-0.00 h-0.007], [2*2.33 h-0.007], fonteBracket, 'Color', '#7F00FF');
text(1.5, h+0.013,stare4,'Color', '#780dde','FontSize',fontStare,'FontWeight','bold')
text(-1.5,yLimMin+(aD*1.95),'(II)','FontSize',fontPart,'FontName','Times','FontWeight','bold')

xlim([0,Inf]);
ylim([yLimMin yLimMax]);
yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));

else
bracket1=drawbrace([-0.00 h+0.0015], [2*2.33 h+0.0015], fonteBracket, 'Color', '#7F00FF');
text(1.45, h+0.017,stare4,'Color', '#780dde','FontSize',fontStare,'FontWeight','bold')
text(-1.6,yLimMin-(aD)-0.009,'(III)','FontSize',fontPart,'FontName','Times','FontWeight','bold')

xlim([0,Inf]);
ylim([yLimMin yLimMax]);
yticks(round(yLimMin, 2):stepSize:round(yLimMax, 2));
end

set(bracket1,'clipping', 'off','linewidth',2)
grid on  



first_QP=0.25;
third_QP=0.75;


row1 = {uNDVIType,'AD_DL',SNR,pAD,num2str(hAD),num2str(stateAD.ranksum),num2str(stateAD.zval),num2str(median(columnDataADDL)),num2str(quantile(columnDataADDL, first_QP)),num2str(quantile(columnDataADDL, third_QP)),filePathADDL}; 
row11 = {uNDVIType,'AD_FL',SNR,pAD,num2str(hAD),num2str(stateAD.ranksum),num2str(stateAD.zval),num2str(median(columnDataADFL)),num2str(quantile(columnDataADFL, first_QP)),num2str(quantile(columnDataADFL, third_QP)),filePathADFL}; 

row2 = {uNDVIType,'AH_DL',SNR,pAH,num2str(hAH),num2str(stateAH.ranksum),num2str(stateAH.zval),num2str(median(columnDataAHDL)),num2str(quantile(columnDataAHDL, first_QP)),num2str(quantile(columnDataAHDL, third_QP)),filePathAHDL}; 
row21 = {uNDVIType,'AH_FL',SNR,pAH,num2str(hAH),num2str(stateAH.ranksum),num2str(stateAH.zval),num2str(median(columnDataAHFL)),num2str(quantile(columnDataAHFL, first_QP)),num2str(quantile(columnDataAHFL, third_QP)),filePathAHFL}; 

%row3 = {uNDVIType,'AM_DL',SNR,pAM,num2str(hAM),num2str(stateAM.ranksum),num2str(stateAM.zval),num2str(median(cDataAMDL)),num2str(quantile(cDataAMDL, first_QP)),num2str(quantile(cDataAMDL, third_QP)),filePathAMDL}; 
%row31 = {uNDVIType,'AM_FL',SNR,pAM,num2str(hAM),num2str(stateAM.ranksum),num2str(stateAM.zval),num2str(median(cDataAMFL)),num2str(quantile(cDataAMFL, first_QP)),num2str(quantile(cDataAMFL, third_QP)),filePathAMFL}; 

dataTableTotal= [dataTableTotal;row1;row11;row2;row21]; 



disp( axis)
disp( yLimMin)
disp( yLimMax)
%disp( aM)
SNR=SNR+10;

end
print(string(strcat({outputImage},strcat('boxplot_',uNDVIType,'_',num2str(SNR)),'.png')),'-dpng', '-r600')
savefig(string(strcat({outputImage},strcat(strcat('boxplot_',uNDVIType,'_',num2str(SNR)),'.fig'))));
end