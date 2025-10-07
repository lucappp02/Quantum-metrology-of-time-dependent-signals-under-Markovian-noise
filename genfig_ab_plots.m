% % % % %%%% ab plot example
% % fire_orange = '#FF8C00';
% % figure
% % tiledlayout(1,2)
% % nexttile
% % plot(A_theta_AC(2,:),A_theta_AC(1,:),'Color', fire_orange, 'LineWidth',3);
% % hold on
% % fplot(@(t) 0, [1 2],'Color', fire_orange, 'LineWidth',3)
% % t = .866;
% % line([ t t ], [0.6245 1.5] ,'Color', fire_orange, 'LineWidth',3)
% % line([ .866 .866 ], [-0.15 0.6245] ,'Color','black', 'LineStyle','--', 'LineWidth',1)
% % line([ 1 1 ], [-0.15 0] ,'Color','black', 'LineStyle','--', 'LineWidth',1)
% % 
% % line([0 .866 ], [ 0.6245 0.6245] ,'Color','black', 'LineStyle','--', 'LineWidth',1)
% % line([0 1], [ 0 0] ,'Color','black', 'LineStyle','--', 'LineWidth',1)
% % 
% % xticks([.8,.866,.9,1,1.1])                % Specify tick positions
% % xticklabels({'0.8','b_-','.9','b_+', '1.1'})
% % 
% % yticks([-.1, 0, .1, .2, .3, .4, .5, .6245, .7, .8])                % Specify tick positions
% % yticklabels({'-0.1','a_- = 0','0.1','0.2','0.3', '0.4','0.5','a_+', '0.7','0.8'})
% % 
% % set(gca, "FontSize", 17)
% %  xl = xlabel('$\tilde{b}$','interpreter','latex');
% % yl = ylabel('$\tilde{a} $','interpreter','latex');
% % xl.FontSize = 27;
% % yl.FontSize = 27;
% % 
% % axis([.8 1.1 -.15 .8])
% 
% %%%%%%%%%%%%%%    ROTATING FIELD %%%%%%%%%
% N = 50;
% M = 1000;
% 
% %%%%%%%%%%%HLS - Rotating Field  -  multiple dephasing
% gamma = .1 ;
% omega= 1;
% tmax = 1e2;
% q = (2*pi/M)^4;
% T = 0:2*pi/M:tmax;
% for i= 3:size(T,2)
%     f = T(i);
%     index = mod(i,M)+1;
%     qfi = q(end);
%     minval = min(f^2.*A_zx(1,:,index)+f.*A_zx(2,:,index).*sqrt(qfi));
%     q = [q, qfi+2*pi/M*4*minval];
% 
% end
% T = T(3:end);
% q = q(2:end);
% figure
% tiledlayout(1,2)
% nexttile
% loglog(T,q,'LineWidth',3)
% hold on
% fplot(@(t) t^3/3/gamma,'--','LineWidth',2)
% fplot(@(t) t^4,'--','LineWidth',2)
% axis([1e-1 1e2 1e-5 3.5e7])
% 
% 
% 
% xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('Bound on $Q(T)$','interpreter','latex');
% leg = legend({'Bound' , '$\frac{T^3}{ 3\varepsilon} $','$ T^4$'} ,'interpreter','latex','Location','southeast');
% 
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% 
% 
% 
% 
% 
% 
% 
% %%%%%%%%%%%%%%%HLS - Rotating Field  -  Spontaneous Emission
% 
% tmax = 1e3;
% q = (2*pi/M)^4;
% T = 0:2*pi/M:tmax;
% for i= 3:size(T,2)
%     f = T(i);
%     index = mod(i,M)+1;
%     qfi = q(end);
%     minval = min(f^2.*A_se(1,:,index)+f.*A_se(2,:,index).*sqrt(qfi));
%     q = [q, qfi+2*pi/M*4*minval];
% 
%     i
% 
% end
% T = T(3:end);
% q = q(2:end);
% nexttile
% loglog(T,q,'LineWidth',3)
% hold on
% fplot(@(t) 4*t^3*(8+3*pi)/6/pi/gamma,'--','LineWidth',2)
% fplot(@(t) t^4,'--','LineWidth',2)
% axis([1 1e3 1e-2 1e11])
% 
% xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('Bound on $Q(T)$','interpreter','latex');
% 
% leg = legend({'Bound' , '$\frac{2(8+ 3 \pi)}{ 3 \pi \varepsilon}T^3 $','$ T^4$'} ,'interpreter','latex','Location','southeast');
% 
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% 
% 
% 
% 
% 
% 
% %%%%%%%%%%%%%%%%%% HNLS - Dephasing Z - rotating field
% figure
% tiledlayout(1,2)
% tmax = 1e2;
% q = (2*pi/M)^4;
% T = 0:2*pi/M:tmax;
% for i= 3:size(T,2)
%     f = T(i);
%     index = mod(i,M)+1;
%     qfi = q(end);
%     minval = min(f^2.*A_z(1,:,index)+f.*A_z(2,:,index).*sqrt(qfi));
%     q = [q, qfi+2*pi/M*4*minval];
% 
%     i
% 
% end
% T = T(3:end);
% q = q(2:end);
% nexttile
% loglog(T,q,'LineWidth',3)
% hold on
% fplot(@(t) t^4/pi^2*4,'--','LineWidth',2)
% fplot(@(t) t^4,'--','LineWidth',2)
% axis([1 70 .1 1e8])
% 
% 
% xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('Bound on $Q(T)$','interpreter','latex');
% 
% leg = legend({'Bound' , '$\frac{4}{ \pi^2}T^4 $','$ T^4$'} ,'interpreter','latex','Location','southeast');
% 
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% 
% 
% 
% 
% 
% 
% %%%%% HNLS - Dephasing theta direction - rotating field
% 
% 
% 
% tmax = 1e2;
% q = (2*pi/M)^4;
% T = 0:2*pi/M:tmax;
% for i= 3:size(T,2)
%     f = T(i);
%     index = mod(i,M)+1;
%     qfi = q(end);
%     minval = min(f^2.*A_theta(1,:,index)+f.*A_theta(2,:,index).*sqrt(qfi));
%     q = [q, qfi+2*pi/M*4*minval];
% 
%     i
% 
% end
% T = T(3:end);
% q = q(2:end);
% nexttile
% loglog(T,q,'LineWidth',3)
% hold on
% fplot(@(t) t^4/pi^2*4,'--','LineWidth',2)
% fplot(@(t) t^4,'--','LineWidth',2)
% axis([1 70 .1 1e8])
% 
% xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('Bound on $Q(T)$','interpreter','latex');
% 
% 
% leg = legend({'Bound' , '$\frac{4}{\pi^2}T^4 $','$ T^4$'} ,'interpreter','latex','Location','southeast');
% 
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% 
% 
% 
% 
% 
% 
% %%%%%%%%%%%%%          AC FIELD         %%%%%%%%%%%%%%%%%%%%%%
% 
% 
% 
% 
% %%%%%%%%%%%%%%%%%%%%HNLS perpendicular dephasing
% 
% figure 
% tiledlayout(1,2)
% 
% t0 = 1e-4;
% tmax = 1e5;
% q = t0^4;
% T = [logspace(-4,2, 10000 ),linspace(1e2+.1,1e3,10000)];
% for i= 2:size(T,2)
%     f = abs(T(i)*cos(omega*T(i)));
%     qfi = q(end);
%      minval = min(f^2.*A_x_AC(1,:)+f.*A_x_AC(2,:).*sqrt(qfi));
% 
%     q = [q, qfi+(T(i)-T(i-1))*4*minval];
% 
% 
% end
% T = T(3:end);
% q = q(3:end);
% 
% nexttile
% loglog(T,q,'LineWidth',3)
% hold on
% fplot(@(t) A_x_AC(2,1)^2*4/pi^2*t^4,'--','LineWidth',2)
% fplot(@(t) A_x_AC(2,end)^2*t^4,'--','LineWidth',2)
% 
% 
% X = [A_x_AC(2,1)/A_x_AC(1,1) A_x_AC(2,end)/A_x_AC(1,1) A_x_AC(2,end)/A_x_AC(1,1) A_x_AC(2,1)/A_x_AC(1,1)];
% Y = [1e-5 1e-5 5e6  5e6];
% 
% hold on
% fill(X, Y, [0.8 0.8 0.9], 'FaceAlpha', 0.3, 'EdgeColor','none')
% 
% axis([.1 40 1e-5 5e6])
%  xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('Bound on $Q(T)$','interpreter','latex');
% leg = legend({'Bound' , '$\frac{4}{\pi^2}\tilde{b}_-^2 T^4$','$\tilde{b}_+^2 T^4$'} ,'interpreter','latex','Location','southeast');
% 
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% 
% 
% 
% %%%%%%%%%%%HNLS theta dephasing
% 
% omega = 1;
% 
% t0 = 1e-4;
% tmax = 1e5;
% q = t0^4;
% T = [logspace(-4,2, 10000 ),linspace(1e2+.1,1e3,10000)];
% for i= 2:size(T,2)
%     f = abs(T(i)*cos(omega*T(i)));
%     qfi = q(end);
%      minval = min(f^2.*A_pi_20_AC(1,:)+f.*A_pi_20_AC(2,:).*sqrt(qfi));
% 
%     q = [q, qfi+(T(i)-T(i-1))*4*minval];
% 
% 
% end
% T = T(3:end);
% q = q(3:end);
% 
% nexttile
% loglog(T,q,'LineWidth',3)
% hold on
% fplot(@(t) A_pi_20_AC(2,1)^2*4/pi^2*t^4,'--','LineWidth',2)
% fplot(@(t) A_pi_20_AC(2,end)^2*t^4,'--','LineWidth',2)
% 
% taup = 25.8627;
% taum = 4.0772;
% xl = xline(taum,'--','\tau_-');
% xl1 = xline(taup,'--','\tau_+');
% xl.FontSize = 20;
% xl.LabelHorizontalAlignment = 'left';
% xl1.FontSize = 20;
% 
% X = [taum taup taup taum];
% Y = [1e-10 1e-10 1e10  1e10];
% 
% hold on
% fill(X, Y, [0.8 0.8 0.9], 'FaceAlpha', 0.3, 'EdgeColor','none')
% 
% axis([.01 500 1e-10 1e10])
%  xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('Bound on $Q(T)$','interpreter','latex');
% leg = legend({'Bound' , '$\frac{4}{\pi^2} \tilde{b}_-^2 T^4$','$\tilde{b}_+^2 T^4$'} ,'interpreter','latex','Location','southeast');
% 
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% 
% %%%%%%%%%%%%%%%%% HLS parallel dephasing
% 
% gamma = .1;
% figure
% tiledlayout(1,2)
% t0 = 1e-4;
% tmax = 1e5;
% q = t0^4;
% T = [logspace(-4,2, 10000 ),linspace(1e2+.1,1e3,10000)];
% for i= 2:size(T,2)
%     f = abs(T(i)*cos(omega*T(i)));
%     qfi = q(end);
%      minval = min(f^2.*A_z_AC(1,:)+f.*A_z_AC(2,:).*sqrt(qfi));
% 
%     q = [q, qfi+(T(i)-T(i-1))*4*minval];
% 
% 
% end
% T = T(3:end);
% q = q(3:end);
% 
% nexttile
% loglog(T,q,'LineWidth',3)
% hold on
% fplot(@(t) t^3/6/gamma,'--','LineWidth',2)
% hold on
% fplot(@(t) A_x_AC(2,end)^2*t^4,'--','LineWidth',2)
% 
% 
% xl = xline(4.1387,'--','\tau_-');
%  xl.FontSize = 20;
% axis([.1 40 1e-5 5e6])
%  xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('Bound on $Q(T)$','interpreter','latex');
% leg = legend({'Bound' , '$\frac{T^3}{6 \varepsilon}$','$\tilde{b}_+^2 T^4$'} ,'interpreter','latex','Location','southeast');
% 
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% 
% %%%%%%%%%%%%%%%%%%%%%%%%% HLS spontaneous emission
% 
% 
% 
% t0 = 1e-4;
% q = t0^4;
% T = [logspace(-4,2, 10000 ),linspace(1e2+.1,1e5,10000)];
% for i= 2:size(T,2)
%     f = abs(T(i)*cos(omega*T(i)));
%     qfi = q(end);
%      minval = min(f^2.*A_se_AC(1,:)+f.*A_se_AC(2,:).*sqrt(qfi));
% 
%     q = [q, qfi+(T(i)-T(i-1))*4*minval];
% 
% 
% end
% T = T(3:end);
% q = q(3:end);
% 
% nexttile
% loglog(T,q,'LineWidth',3)
% hold on
% fplot(@(t) 8/3*t^3/gamma,'--','LineWidth',2)
% fplot(@(t) A_se_AC(2,end)^2*t^4,'--','LineWidth',2)
% 
% xl = xline(65.584,'--','\tau_-');
% xl.FontSize = 20;
% axis([.1 2e3 1e-5 1e12])
% 
% xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('Bound on $Q(T)$','interpreter','latex');
% leg = legend({'Bound' , '$\frac{8}{ 3\varepsilon} T^3$','$\tilde{b}_+^2 T^4$'} ,'interpreter','latex','Location','southeast');
% 
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% 
% 
% 
% %%%%     PLOT DELTA %%%%%%%%
% 
% 
% 
% T = .001:.001:50;
% q =2.24e-5;
% delta = 0:.001:1;
% gatto = 0;
% eps = .01;
% a = [];
% for i= 2: size(T,2)
%     qfi = q(end) ;
% 
%     [minval, index] = min(T(i).*abs(cos(T(i)))*sqrt(qfi)*abs(1.-delta) + delta.^2*T(i)^2*cos(T(i))^2/eps);
%     q = [q , qfi+.1*minval];
%     a = [a,delta(index)];
%     if delta(index)==1 && gatto ==0
%         gatto = T(i);
%         gatto1 = q(end-1);
%     end
% end
% % gatto
% % gatto1
% % gatto1/4/gatto^2
% figure
% tiledlayout(1,2)
% nexttile
% semilogy(T,q, 'LineWidth',3)
% hold on
% fplot(@(t) t^2.*cos(t).^2.*4 /eps^2,'-','LineWidth',2)
% 
% 
% xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('Bound on $Q(T)$','interpreter','latex');
% leg = legend({'Bound on $Q(T)$' , '$Q_c(T) = \frac{T^2 B^2}{4 \varepsilon^2} \cos^2 \omega t$'} ,'interpreter','latex','Location','southeast');
% axis([.1 35 1e-3 1e8])
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% 
% 
% nexttile
% plot(T(2:end), a,'LineWidth',3)
% xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('$\delta_o$','interpreter','latex');
% set(gca, "FontSize", 15)
% axis([.1 35 0 1])
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
% hold on
% 
% 
% 
% %%%%%    plot of b plus
% 
% 
% 
% 

%%%construct a-b plot for a 2x2 hamiltonian of the form f*H and a lindblad
%%%%operator L



sz = [1,0; 0,-1];
sx = [0,1;1,0];
eps = 1;
theta = .01:.1:pi/2;
figure 
tiledlayout(1,2)
nexttile

%%%HNLS theta

    bminusplot = [];
    bplusplot = [];
    for j =1: size(theta,2)
H = sz; 
L = sqrt(eps).*(cos(theta(j))*sz+ sin(theta(j))*sx);


%%the vector of Hermitian matrices that we minimize over
h1=sdpvar(1,1,'full','real');
h2=sdpvar(1,1,'full','complex');
h3=sdpvar(1,1,'full','real');


%%sdpvars construction
beta = H + h1*eye(2)+ h2*L'+h2'*L+h3*(L')*L;
alphaSqrt = h2*eye(2)+ h3*L;



%%evaluation of bminus
b=sdpvar(1);
Objective = b;
Constraints_b = [ [ b*eye(2) , 1i*beta ; -1i*beta' , b*eye(2)] >= 0 ];
options = sdpsettings('verbose',0,'solver','mosek');
sol = optimize(Constraints_b,Objective,options);
bminus = value(Objective);


b=sdpvar(1);
Objective = b;
a = 0;
Constraints_ab = [ [ a*eye(2) , alphaSqrt' ; alphaSqrt , eye(2)] >= 0 ,  [ b*eye(2) , 1i*beta ; -1i*beta' , b*eye(2)] >= 0 ];
options = sdpsettings('verbose',0,'solver','mosek');
sol = optimize(Constraints_ab,Objective,options);
bplus = value(Objective);




bplusplot = [bplusplot, bplus];

bminusplot = [bminusplot, bminus];
    end
    plot(theta, bminusplot, 'LineWidth',3)
    hold on
     plot(theta, ones(size(theta,2),1), 'LineWidth',3)
     fplot(@(t) A_pi_6_AC(2,1), [0 pi/6] ,'k--', 'LineWidth',1)
     line([ pi/6 pi/6], [0 A_pi_6_AC(2,1)] ,'Color', 'black','LineStyle','--', 'LineWidth',1)


axis([0 theta(end) 0 1.1])
xticks([0, pi/6,1, 1.5 ])                % Specify tick positions
xticklabels({'0','$\frac{\pi}{6}$','1','1.5'})
yticks([0,0.2, 0.4, A_pi_6_AC(2,1),0.6,.8,1])                % Specify tick positions
yticklabels({'0','0.2', '0.4', '$b_-(\frac{\pi}{6})$', '0.6', '0.8', '1'})
set(gca,'TickLabelInterpreter','latex')         % Enable LaTeX rendering

xl = xlabel('$\theta$','interpreter','latex');
leg = legend({'$\tilde{b}_-$' , '$\tilde{b}_+$'} ,'interpreter','latex','Location','southeast');

set(gca, "FontSize", 15)
leg.FontSize = 20;
xl.FontSize = 25;


%%%%%%%%%%%HNLS theta dephasing

omega = 1;

t0 = 1e-4;
tmax = 1e5;
q = t0^4;
T = [logspace(-4,2, 10000 ),linspace(1e2+.1,1e3,10000)];
for i= 2:size(T,2)
    f = abs(T(i)*cos(omega*T(i)));
    qfi = q(end);
     minval = min(f^2.*A_pi_6_AC(1,:)+f.*A_pi_6_AC(2,:).*sqrt(qfi));

    q = [q, qfi+(T(i)-T(i-1))*4*minval];


end
T = T(3:end);
q = q(3:end);

nexttile
loglog(T,q,'LineWidth',3)
hold on
fplot(@(t) A_pi_6_AC(2,1)^2*4/pi^2*t^4,'--','LineWidth',2)
fplot(@(t) A_pi_6_AC(2,end)^2*t^4,'--','LineWidth',2)

taup = 6.4694;
taum = 3.4626;
xl = xline(taup,'--','\tau_+');
xl1 = xline(taum,'--','\tau_-');
xl.FontSize = 20;
xl1.LabelHorizontalAlignment = 'left';
xl1.FontSize = 20;

X = [taum taup taup taum];
Y = [1e-5 1e-5 5e6  5e6];

hold on
fill(X, Y, [0.8 0.8 0.9], 'FaceAlpha', 0.3, 'EdgeColor','none')

axis([.1 40 1e-5 5e6])
 xl = xlabel('$T$','interpreter','latex');
yl = ylabel('Bound on $Q(T)$','interpreter','latex');
leg = legend({'Bound' , '$\frac{4}{\pi^2} \tilde{b}_-^2 T^4$','$\tilde{b}_+^2 T^4$'} ,'interpreter','latex','Location','northwest');

set(gca, "FontSize", 15)
leg.FontSize = 20;
xl.FontSize = 25;
yl.FontSize = 25;