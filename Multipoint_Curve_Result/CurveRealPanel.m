% Wavelengths and corresponding percentage values
wavelength = [550, 650, 730, 860]; % Wavelength in nm
percentage = [16.9, 21.2, 26.1, 36.1]; % Corresponding percentage values

% Create the plot
figure;
plot(wavelength, percentage, '-o', 'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'r');

% Add labels and title
xlabel('Wavelength (nm)', 'FontSize', 12);
ylabel('Percentage (%)', 'FontSize', 12);
title('Wavelength vs Reflection Percentage', 'FontSize', 14);

% Customize the grid and axis
grid on;
xlim([min(wavelength)-50, max(wavelength)+50]); % Adjust x-axis limits for clarity
ylim([0, max(percentage)+5]); % Adjust y-axis limits

% Annotate the points with their values
for i = 1:length(wavelength)
    text(wavelength(i), percentage(i), sprintf('  %.1f%%', percentage(i)), ...
        'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'left', 'FontSize', 10);
end
