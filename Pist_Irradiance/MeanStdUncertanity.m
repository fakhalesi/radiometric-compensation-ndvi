function [meanValue,stdValue,uncertanityValue,chisValue] = MeanStdUncertanity(valueList,CoverageFactor)


meanValue=mean(valueList);
stdValue=std(valueList);
uncertanityValue = (CoverageFactor * stdValue);

ChiSquar =@(data)(chi2gof(data,'Alpha',0.05));

chisValue=ChiSquar(valueList);

if chisValue == 0
    disp('0: The data fits the distribution - follow normal distribution (fail to reject H0).');
else
    disp('1: The data does not fit the distribution - does not follow normal distribution  (reject H0).');
end