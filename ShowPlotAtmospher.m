function []= ShowPlotAtmospher(ratioColumnsHumid,ratioColumnsDry,ratioRowHumid,ratioRowDry,curveHumidRed,curveDryRed,curveHumidNIR,curveDryNIR)

fontSize_axis= 10;
title_axis= 12;

mkdir '.\Results\IMG\Atmospher'
outputImage ='./Results/IMG/Atmospher/';



figure('Name','ReverseEngineeringHumid-DryAtmospher')   
plot(ratioColumnsHumid,ratioRowHumid,'b','LineWidth',1.2);
hold on
plot(ratioColumnsDry,ratioRowDry,'r','LineWidth',1.2);
hold off
grid on
set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Humid-Hazy','Dry-Clear'},'Interpreter','latex',...
    'Location','northwest')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Atmospheric \ Transmission$','Interpreter','latex','FontSize',title_axis,'FontName','Time')

%Save the plot file in a jpeg format
print(string(strcat({outputImage},'ReverseEngineeringHumid-DryAtmospher','.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'ReverseEngineeringHumid-DryAtmospher.fig')))


figure('Name','Fitted Curve Humid & Dry Red')   

PlotRed1=plot(curveHumidRed);
set(PlotRed1,'color','b','LineWidth',2);
hold on

PlotRed2=plot(curveDryRed);
set(PlotRed2,'color','r','LineWidth',2);
hold off
grid on

set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Humid-Hazy','Dry-Clear'},'Interpreter','latex',...
    'Location','northwest')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Atmospheric \ Transmission$','Interpreter','latex','FontSize',title_axis,'FontName','Time')


print(string(strcat({outputImage},'FitCurveHumid-DryAtmospherRed','.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'FitCurveHumid-DryAtmospherRed.fig')));

figure('Name','Fitted Curve Humid & Dry  NIR') 
PlotNIR1=plot(curveHumidNIR);
set(PlotNIR1,'color','b','LineWidth',2);
hold on 

PlotNIR2=plot(curveDryNIR);
set(PlotNIR2,'color','r','LineWidth',2);
hold off
grid on
set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Humid-Hazy','Dry-Clear'},'Interpreter','latex',...
    'Location','southwest')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Atmospheric \ Transmission$','Interpreter','latex','FontSize',title_axis,'FontName','Time')


print(string(strcat({outputImage},'FitCurveHumid-DryAtmospherNIR','.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'FitCurveHumid-DryAtmospherNIR.fig')));