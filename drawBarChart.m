function []= drawBarChart(input, yLabels, xLabel,titleBar)

mkdir '.\Results\IMG'
outputImage ='./Results/IMG/';

fontSize_axis= 14;
title_axis= 12;

[nr,nc]=size(input);
maxRang=0;
minRang=min(input(:,1));

for i= 1:nr
sumRow=sum(input(i,:));
if(maxRang<sumRow)
    maxRang=sumRow;
end
end


figure('Name',titleBar)
hBar= barh(input, 'stacked');
hold on
line([0,3.48],[3.48,3.48],'Color','black','LineStyle','--')

hBar(1).Visible = 'off';   
yticklabels(yLabels)
xlabel(xLabel)
title(titleBar)
set(gca,'FontName','Times','fontsize',fontSize_axis)  
set(gca,'XLim',[minRang-0.05,maxRang+0.06]);
hold off
grid on

txtFL = 'Fresh Leaf';
txtDL = 'Dry Leaf';

ylim=get(gca,'ylim');
xlim=get(gca,'xlim');
text(xlim(2)-0.01,ylim(2)-0.2,txtDL,'HorizontalAlignment','right','VerticalAlignment','top','FontName','Times','fontsize',fontSize_axis)
text(xlim(2)-0.01,ylim(1)+0.2,txtFL,'HorizontalAlignment','right','VerticalAlignment','bottom','FontName','Times','fontsize',fontSize_axis)
print(string(strcat(strcat({outputImage},{titleBar}),'.jpg')),'-djpeg');
savefig(string(strcat(strcat({outputImage},{titleBar}),'.fig')))

