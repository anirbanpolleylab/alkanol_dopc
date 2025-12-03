function [X Y dx dy histo1 histo2 normhisto1 normhisto2]=den2hist(xxx,yyy,ndiv);

data=[xxx;yyy];
dminx=min(data(:,1));
dmaxx=max(data(:,1));
widthx=(dmaxx-dminx)/(ndiv-1);
dminy=min(data(:,2));
dmaxy=max(data(:,2));
widthy=(dmaxy-dminy)/(ndiv-1);

[X Y histo1 normhisto1 dx dy]=histogram2dim(xxx,ndiv,dminx,widthx,dminy,widthy);
[X2 Y2 histo2 normhisto2 dx dy]=histogram2dim(yyy,ndiv,dminx,widthx,dminy,widthy);

