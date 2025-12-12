function [isGuassian,mu,sigma]= guassianMeanSigma(Data)
ChiSquar =@(data)(chi2gof(data,'Alpha',0.05));
isGuassian=0;

% Step 2: Fit a normal distribution to the data
mu = mean(Data); % Mean of NDVI
sigma = std(Data); % Standard deviation of NDVI

isGuassian=~ChiSquar(Data);


% Display results
disp(['Chi-Square Statistic: ', num2str(isGuassian)]);


