function []= ShowPlotSolarAtmospher_R_NIR(outputImage,xR,xNIR,DryRed,HumidRed,DryNIR,HumidNIR)

fontSize_axis= 10;
title_axis= 12;


figure('Name','Solar Irradiation Affected by Dry and Humid Atmosphere condition in Red Band')

plot(xR,DryRed,'r','LineWidth',2)
hold on
plot(xR,HumidRed,'g','LineWidth',2)
hold off
grid on
set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Dry Atmosphere','Humid Atmosphere'},'Interpreter','latex',...
    'Location','northeast')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Solar \ Atmospheric \ Transmission\ [W \slash m^2 \slash  nm] $','Interpreter','latex','FontSize',title_axis,'FontName','Time')

%Save the plot file in a jpeg format
print(string(strcat({outputImage},'SolarAtmospherAffected_RED.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'SolarAtmospherAffected_RED.fig')));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

figure('Name','Solar Irradiation Affected by Dry and Humid Atmosphere condition in Near Infrared Band')

plot(xNIR,DryNIR,'r','LineWidth',2)
hold on
plot(xNIR,HumidNIR,'g','LineWidth',2)
hold off
grid on
set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Dry Atmosphere','Humid Atmosphere'},'Interpreter','latex',...
    'Location','northeast')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Solar \ Atmospheric \ Transmission \ [W \slash m^2 \slash  nm]  $','Interpreter','latex','FontSize',title_axis,'FontName','Time')

%Save the plot file in a jpeg format
print(string(strcat({outputImage},'SolarAtmospherAffected_NIR.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'SolarAtmospherAffected_NIR.fig')));