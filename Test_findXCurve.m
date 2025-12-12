
function [x_valueList]= Test_findXCurve(x,y, y_values)


x = double(x);
y = double(y);
y_values = double(y_values);

% Interpolate to find the x-values
x_valueList = interp1(y,x, y_values, 'linear');
%x_value= @(f,y) fzero(f, y);
%x_valueList = arrayfun(@(y) x_value(f,y), y_values);

%{
x_valueList=[]; 

% Finds x where f is Function 
for i = 1:length(y_values)
    disp(['----------- Find Xcurve ------------------ : ',num2str(i)] )
    x_value= fzero(f, y_values(i));
    x_valueList(length(x_valueList)+1)=x_value;
    disp(['Solution for x with initial y-guess ', num2str(y_values(i)), ': ', num2str(x_value)]);

end
%}
end