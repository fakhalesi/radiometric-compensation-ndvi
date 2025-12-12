% Define the file name
close all
folder_path='C:\Users\user\Documents\';

%xlsxName = 'raster_red_non_zero_values_real_coord.csv';
xlsxName = 'raster_nir_real_coord2.csv';
filename = fullfile(folder_path,xlsxName);
% Read the data from the CSV file
%'Range', '1:10'
data = readtable(filename);  % Reading as a table

% Display the column names to check for exact match
disp(data.Properties.VariableNames);
x_coord = -3.945330623;  
%x_coord = -3.94533062268835;  
%x_coord = -3.945403309050993;
%x_coord=-3.945330622673;


y_coord = 39.029771307; 
%y_coord = 39.0297713071759; 
%y_coord = 39.030035682895985;  
%y_coord=39.02977130717;
newTable=data(data.Value == 4409,:);
   

disp('data is compeleted')


% Calculate Q1 and Q3
Q1 = prctile(data.Value, 25); % First quartile (25th percentile)
Q3 = prctile(data.Value, 75); % Third quartile (75th percentile)
minValue = min(data.Value); % Minimum value
maxValue = max(data.Value); % Maximum value
medianValue = median(data.Value); % Median value
meanValue=mean(data.Value);
stdValue=std(data.Value);

% Display the results
fprintf('Minimum Value: %.2f\n', minValue);
fprintf('First Quartile (Q1): %.2f\n', Q1);
fprintf('Median Value: %.2f\n', medianValue);
fprintf('Third Quartile (Q3): %.2f\n', Q3);
fprintf('Maximum Value: %.2f\n', maxValue);
fprintf('Mean Value: %.2f\n', meanValue);
fprintf('SdtValue Value: %.2f\n', stdValue);


% Plot the boxplot for visualization
figure;
boxplot(data.Value); % Use data.Value in the boxplot
title('Boxplot RED Band with Quartiles, Median, Min, and Max');
xlabel('Group');
ylabel('RED Band Raw Data');

% Annotate the boxplot with Min, Q1, Median, Q3, and Max
hold on;
yline(minValue, '--g', 'Min'); % Add a horizontal line at Min
yline(Q1, '--r', 'Q1 (25th Percentile)'); % Add a horizontal line at Q1
yline(medianValue, '--k', 'Median'); % Add a horizontal line at Median
yline(Q3, '--b', 'Q3 (75th Percentile)'); % Add a horizontal line at Q3
yline(maxValue, '--m', 'Max'); % Add a horizontal line at Max
hold off;

ax = gca; % Get current axes handle
ax.YGrid = 'on'; % Enable vertical gridlines
ax.XGrid = 'on'; % Disable horizontal gridlines (optional)



figure;

histogram(data.Value);
ax = gca; % Get current axes handle
ax.YGrid = 'on'; % Enable vertical gridlines
ax.XGrid = 'on';
title('Histogram Red Values');
xlabel('Group');
ylabel('Red Band Raw Data');

%selectedValuesR = data.Value(data.Value >= 2700 & data.Value <= 5700);
selectedValuesNIR = data.Value(data.Value >= 15500 & data.Value <= 21500);

ChiSquar =@(data)(chi2gof(data,'Alpha',0.05));

%isGuassian=0;
isGuassian=ChiSquar(selectedValuesNIR);

% Display results
disp(['Chi-Square Statistic: ', num2str(isGuassian)]);