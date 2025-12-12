function []= ShowPlotSolarAtmospherLeaf_R_NIR(outputImage,xR,xNIR,DryDryLRed,DryFreshLRed,HumidDryLRed,HumidFreshLRed,DryDryLNIR,DryFreshLNIR,HumidDryLNIR,HumidFreshLNIR)

fontSize_axis= 10;
title_axis= 12;


figure('Name','Solar Irradiation Affected by Dry and Humid Atmosphere condition for Leaf in Red Band')

plot(xR,DryDryLRed,'r','LineWidth',2)
hold on
plot(xR,DryFreshLRed,'m','LineWidth',2)
hold on
plot(xR,HumidDryLRed,'g','LineWidth',2)
hold on
plot(xR,HumidFreshLRed,'c','LineWidth',2)
hold off
grid on

set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Dry Atmosphere & Dry Vegetation','Dry Atmosphere & Fresh Vegetation','Humid Atmosphere & Dry Vegetation','Humid Atmosphere & Fresh Vegetation'},'Interpreter','latex',...
    'Location','best')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Leaf \ Reflected \ Irradiance \ [W \slash m^2 \slash  nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')

%Save the plot file in a jpeg format
print(string(strcat({outputImage},'SolarAtAffectedLeaf_RED.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'SolarAtAffectedLeaf_RED.fig')));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

figure('Name','Solar Irradiation Affected by Dry and Humid Atmosphere condition for Leafin Near Infrared Band')

plot(xNIR,DryDryLNIR,'r','LineWidth',2)
hold on
plot(xNIR,DryFreshLNIR,'m','LineWidth',2)
hold on
plot(xNIR,HumidDryLNIR,'g','LineWidth',2)
hold on
plot(xNIR,HumidFreshLNIR,'c','LineWidth',2)
hold off
grid on

set(gca,'FontName','Times','fontsize',fontSize_axis)  
legend({'Dry Atmosphere & Dry Vegetation','Dry Atmosphere & Fresh Vegetation','Humid Atmosphere & Dry Vegetation','Humid Atmosphere & Fresh Vegetation'},'Interpreter','latex',...
    'Location','best')
xlabel('$Wavelength \ [nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')
ylabel('$Leaf \ Reflected \ Irradiance \ [W \slash m^2 \slash  nm]$','Interpreter','latex','FontSize',title_axis,'FontName','Time')

%Save the plot file in a jpeg format
print(string(strcat({outputImage},'SolarAtAffectedLeaf_NIR.jpg')),'-djpeg')
savefig(string(strcat({outputImage},'SolarAtAffectedLeaf_NIR.fig')));
