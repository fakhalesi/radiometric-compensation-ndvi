
function [wav, trans]= EvalueAveragEachWavlength(ratioWavelength,ratioTrans)

wav=[];
trans=[];

k=1;
while k <= length(ratioWavelength)
    wav(length(wav)+1) = ratioWavelength(k);
  
    j=k;
    while j<length(ratioWavelength) && ratioWavelength(j)== ratioWavelength(j+1)
        j= j+1;
    end
    trans(length(trans)+1)= mean(ratioTrans(k:j));
    k =j+1;
end
