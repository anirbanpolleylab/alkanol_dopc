close all;
clear all;
clc

data1=load('pos_d2_dopc_p_500-1000ns.dat');
data2=load('pos_d2_2-alkanol_o_500-1000ns.dat');

T=1; %5005;
Npc=512;
Nalkanol=128;

xyz=[data1;data2];
x=xyz(:,1);
y=xyz(:,2);

LeftEdge=min(x);
RightEdge=max(x);
BtmEdge=min(y);
TopEdge=max(y);


ndiv=50; % number of bin

%%%%%%%%%%%%%% 2 components %%%%%%%%%%%%%%
[dmidx dmidy widthx widthy histo1 histo2 normhisto1 normhisto2]=density2hist(data1,data2,ndiv);
histo1=histo1./(T);histo2=histo2./(T);
histo1=histo1/(widthx*widthy);histo2=histo2/(widthx*widthy);

%-----------------------------------------------------

figure;axes('FontSize',30);contourf(dmidx,dmidy,histo1);xlabel('x (nm)','FontSize',30);ylabel('y (nm)','FontSize',30);colorbar('FontSize',30);set(gca,'box','on','LineWidth',3);colormap('jet');
set(gca,'FontSize',30);
set(gca,'box','on','LineWidth',3);
axis([LeftEdge RightEdge BtmEdge TopEdge]);
axis square;

xlim([LeftEdge RightEdge]);%set(gca,'XTick',[0:5:15]);
ylim([BtmEdge TopEdge]);%set(gca,'YTick',[0:5:15]); 
set(gca,'CLim',[0 4]);
set(gca,'Position',[0.177238805970149 0.21957671957672 0.656716417910448 0.70542328042328]);
saveas(gca,'number_density_alkanol_d2_dopc.fig');
exportgraphics(gca,['number_density_alkanol_d2_dopc.png'],'Resolution',1024);


figure;axes('FontSize',30);contourf(dmidx,dmidy,histo2);xlabel('x (nm)','FontSize',30);ylabel('y (nm)','FontSize',30);colorbar('FontSize',30);set(gca,'box','on','LineWidth',3);colormap('jet');
set(gca,'FontSize',30);
set(gca,'box','on','LineWidth',3);
axis([LeftEdge RightEdge BtmEdge TopEdge]);
axis square;

xlim([LeftEdge RightEdge]);%set(gca,'XTick',[0:5:15]);
ylim([BtmEdge TopEdge]);%set(gca,'YTick',[0:5:15]); 
set(gca,'CLim',[0 4]);
set(gca,'Position',[0.177238805970149 0.21957671957672 0.656716417910448 0.70542328042328]);
saveas(gca,'number_density_alkanol_d2_2-alkanol.fig');
exportgraphics(gca,['number_density_alkanol_d2_2-alkanol.png'],'Resolution',1024);

save('number_density_alkanol_d2.mat');

