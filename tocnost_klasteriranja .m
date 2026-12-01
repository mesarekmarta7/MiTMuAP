function accuracy=tocnost_klasteriranja(ypred,ytrue)

n=length(ytrue); % number of samples

%confusion matrix
C = confusionmat(ytrue,ypred); 

M=matchpairs(C, 0, 'max'); 

accuracy=sum(C(sub2ind(size(C), M(:,1), M(:,2))))/n;
end