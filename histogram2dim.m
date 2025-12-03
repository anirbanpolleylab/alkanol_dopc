%clear
%clear all
%ndiv=100;
%data=randn(100000,2);
function [dmidx dmidy histo normhisto widthx widthy]=histogram_in_2d(data,ndiv,dminx,widthx,dminy,widthy);
%ndiv=data(1,3);
n=length(data);
%dminx=min(data(:,1));
%dmaxx=max(data(:,1));
%widthx=(dmaxx-dminx)/ndiv;
%dminy=min(data(:,2));
%dmaxy=max(data(:,2));
%widthy=(dmaxy-dminy)/ndiv;

histo=zeros(ndiv,ndiv);
for i = 1:n
    if data(i,1)==dminx
        boxb(i,1)=1;
    else
        boxb(i,1)=ceil((data(i,1)-dminx)/widthx);
    end
    if data(i,2)==dminy
        boxb(i,2)=1;
    else
        boxb(i,2)=ceil((data(i,2)-dminy)/widthy);
    end
        histo(boxb(i,1),boxb(i,2))=histo(boxb(i,1),boxb(i,2))+1;
end

dmaxx=dminx+(ndiv-1)*widthx;
dmaxy=dminy+(ndiv-1)*widthy;
xx=[dminx:widthx:dmaxx];
yy=[dminy:widthy:dmaxy];
[dmidx dmidy]=meshgrid(xx,yy);

%dmidx=zeros(ndiv,ndiv);
%for i=1:ndiv
%    for j=1:ndiv
%        dmidx(i,j)=dmidx(i,j)+dminx+(j-0.5)*widthx;
%    end
%end

%dmidy=zeros(ndiv,ndiv);
%for i=1:ndiv
%    for j=1:ndiv
%        dmidy(i,j)=dmidy(i,j)+dminy+(i-0.5)*widthy;
%    end
%end

normhisto=zeros(ndiv,ndiv);
vol=widthx*widthy*sum(sum(histo));
normhisto=histo/vol;
%surface(dmidx,dmidy,histo)
%surfl(dmidx,dmidy,histo)
