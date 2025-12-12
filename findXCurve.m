
function [x_values]= findXCurve( x, y, y_values)

% Interpolate to find the x-values
x_values = interp1(y, x, y_values, 'linear');

end