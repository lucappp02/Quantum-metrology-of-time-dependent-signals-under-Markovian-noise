figure
tiledlayout(1,2)
fire_orange = '#FF8C00';

nexttile
Nmax = 100;
N = 1:1:Nmax;
Y = (N-1)./2./N;
Z = 1/2.*ones(1,Nmax);
plot(N,Y,'.','MarkerSize',13);
hold on 
plot(N,Z, '--','Color', fire_orange, 'LineWidth',3)
axis([ 1 Nmax 0 0.55])

 xl = xlabel('$N$','interpreter','latex');
yl = ylabel('$  \frac{1}{N} \min_{\alpha, \beta_1, \beta_2, \gamma }\| S_z -(\alpha I+ \beta_1 S_x+ \beta_2 S_z + \gamma S_+ S_- )\|$','interpreter','latex');
leg = legend({'$\lim_{N \rightarrow \infty} \frac{1}{N} \min_{\alpha, \beta_1, \beta_2, \gamma }\| S_z -(\alpha I+ \beta_1 S_x+ \beta_2 S_z + \gamma S_+ S_- )\|$' ,...
    '$  \frac{1}{N} \min_{\alpha, \beta_1, \beta_2, \gamma }\| S_z -(\alpha I+ \beta_1 S_x+ \beta_2 S_z + \gamma S_+ S_- )\|$'} ,'interpreter','latex','Location','east');

set(gca, "FontSize", 15)
leg.FontSize = 10;
xl.FontSize = 25;
yl.FontSize = 15;



nexttile
fplot(@(t) 1/pi^2*cos(t)^2,[0 pi/2],'Color', fire_orange,  'LineWidth',3)
xl = xlabel('$\theta$','interpreter','latex');
yl = ylabel('$ \lim_{N \kappa T^2 \rightarrow \infty} \frac{\mathrm{Bound\;on \;QFI}}{N^2 T^4}$','interpreter','latex');

xl.FontSize = 25;
yl.FontSize = 25;


