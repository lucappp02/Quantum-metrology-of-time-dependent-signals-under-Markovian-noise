



% epsilon = 1;
% omega = .1;
%tau = (1/epsilon)*2;

% omega = .5;
% epsilon  = 16*omega^2;
% tau = (1/epsilon)*2;


%timestep = .001;
% epsilon = 1;
% omega = .5;
% tau = (1/epsilon)*2.5;



M = 1;

timestep = .01;
T0 = 0;
epsilon = 1;
omega = .1;
tau = (1/epsilon)*2;


omegap = sqrt(epsilon^2- 16*omega^2);
Tmaxmax = 200*tau;
Tmaxvec = 0:tau:Tmaxmax;
QFI = 0;
purity = zeros(size(Tmaxvec,2),1);
purity(1) = 1;

for j = 2:size(Tmaxvec,2)
    Tmax = Tmaxvec(j);
    T0 = Tmaxvec(j-1);
    T = T0:timestep:Tmax;
     t = T0;
    rho = [cos(omega*t);0;sin(omega*t)];
    domrho = [0;0;0];

 




    for i = 2:size(T,2)
        t = T(i);



        B = 2.*M.*t.*[0,  -cos(omega*t), 0;
            cos(omega*t), 0,  sin(omega*t);
            0,  -sin(omega*t), 0];
        C = [0,0, omega;
            0,0,0;
            -omega, 0,0];
        domrho = domrho+ (B*rho+ C*domrho).*timestep;



        rho = [
            exp(-3*t*epsilon/4) * ( ...
            epsilon*((2*omega^2 + epsilon^2 + 8*omega*epsilon)*sinh(t*omegap/4) ...
            - 2*omega*omegap*exp(3*t*epsilon/4) ...
            - 2*omega*epsilon*sinh(t*omegap/4)) ...
            + omegap*(2*omega^2 + epsilon^2 + 2*omega*epsilon)*cosh(t*omegap/4) ) ...
            /(omegap*(2*omega^2 + epsilon^2));
            0;
            exp(-3*t*epsilon/4) * ( ...
            -4*omega*(2*omega^2 + epsilon^2 + 2*omega*epsilon)*sinh(t*omegap/4) ...
            - omegap*epsilon^2*exp(3*t*epsilon/4) ...
            + omegap*epsilon^2*cosh(t*omegap/4) ...
            - epsilon^3*sinh(t*omegap/4) ) ...
            /(omegap*(2*omega^2 + epsilon^2))
            ];

    end
    QFI = [QFI, QFI(end)+ domrho'*domrho+(rho'*domrho)/(1-rho'*rho)];
    purity(i) = rho'*rho;

    
end

figure
tiledlayout(1,2)
nexttile
loglog(Tmaxvec, QFI, 'LineWidth', 3);
hold on
fplot(@(t) exp(-1)*2/epsilon*(8/3/pi+1)*t^3,'-- ','LineWidth', 1.5 )



axis([30 400 2.5e4 6e7])

leg = legend({'QFI', '$\frac{2T^3}{ e\varepsilon} (1+\frac{8}{3 \pi})$','$\frac{T^3}{6e \min[\varepsilon_x,\varepsilon_z]}$'} ,'interpreter','latex','Location','northwest');
xl = xlabel('$T$','interpreter','latex');
yl = ylabel('$Q(T)$','interpreter','latex');

set(gca, "FontSize", 15)
leg.FontSize = 25;
xl.FontSize = 25;
yl.FontSize = 25;


















timestep = .001;
epsilon = 1;
omega = .5;
tau = (1/epsilon)*2.5;
 

omegap = sqrt(epsilon^2- 16*omega^2);
Tmaxmax = 200*tau;
Tmaxvec = 0:tau:Tmaxmax;
QFI = 0;
purity = zeros(size(Tmaxvec,2),1);
purity(1) = 1;

for j = 2:size(Tmaxvec,2)
    
    Tmax = Tmaxvec(j);
    T0 = Tmaxvec(j-1);
    T = T0:timestep:Tmax;
     t = T0;
    rho = [cos(omega*t);0;sin(omega*t)];
    domrho = [0;0;0];

 




    for i = 2:size(T,2)
        t = T(i);



        B = 2.*M.*t.*[0,  -cos(omega*t), 0;
            cos(omega*t), 0,  sin(omega*t);
            0,  -sin(omega*t), 0];
        C = [0,0, omega;
            0,0,0;
            -omega, 0,0];
        domrho = domrho+ (B*rho+ C*domrho).*timestep;



        rho = [
            exp(-3*t*epsilon/4) * ( ...
            epsilon*((2*omega^2 + epsilon^2 + 8*omega*epsilon)*sinh(t*omegap/4) ...
            - 2*omega*omegap*exp(3*t*epsilon/4) ...
            - 2*omega*epsilon*sinh(t*omegap/4)) ...
            + omegap*(2*omega^2 + epsilon^2 + 2*omega*epsilon)*cosh(t*omegap/4) ) ...
            /(omegap*(2*omega^2 + epsilon^2));
            0;
            exp(-3*t*epsilon/4) * ( ...
            -4*omega*(2*omega^2 + epsilon^2 + 2*omega*epsilon)*sinh(t*omegap/4) ...
            - omegap*epsilon^2*exp(3*t*epsilon/4) ...
            + omegap*epsilon^2*cosh(t*omegap/4) ...
            - epsilon^3*sinh(t*omegap/4) ) ...
            /(omegap*(2*omega^2 + epsilon^2))
            ];

    end
    QFI = [QFI, QFI(end)+ domrho'*domrho+(rho'*domrho)/(1-rho'*rho)];
    purity(i) = rho'*rho;

    
end

[Tsorted, idx] = sort(Tmaxvec);
Qsorted = QFI(idx);


Tfine = linspace(min(Tsorted), max(Tsorted), 1000);
Qfine = spline(Tsorted, Qsorted, Tfine);

nexttile

loglog(Tfine, Qfine, 'LineWidth', 3);
hold on
fplot(@(t) exp(-1)*2/epsilon*(8/3/pi+1)*t^3,'-- ','LineWidth', 1.5 )







axis([50 200 1.5e5 1e7])

leg = legend({'QFI', '$\frac{2T^3}{ e\varepsilon} (1+\frac{8}{3 \pi})$','$\frac{T^3}{6e \min[\varepsilon_x,\varepsilon_z]}$'} ,'interpreter','latex','Location','northwest');
xl = xlabel('$T$','interpreter','latex');
yl = ylabel('$Q(T)$','interpreter','latex');

set(gca, "FontSize", 15)
leg.FontSize = 25;
xl.FontSize = 25;
yl.FontSize = 25;



% 
% 
%  omega = .5;
%  epsilon  = 4*omega;
%  tau = (1/epsilon)*2;
% 
% M = 1;
% 
% timestep = .01;
% T0 = 0;
% 
% 
% 
% omegap = sqrt(epsilon^2- 16*omega^2);
% Tmaxmax = 200*tau;
% Tmaxvec = 0:tau:Tmaxmax;
% QFI = 0;
% purity = zeros(size(Tmaxvec,2),1);
% purity(1) = 1;
% 
% for j = 2:size(Tmaxvec,2)
% 
%     Tmax = Tmaxvec(j);
%     T0 = Tmaxvec(j-1);
%     T = T0:timestep:Tmax;
% t = T0;
%     rho = [cos(omega*t);0;sin(omega*t)];
%     domrho = [0;0;0];
% 
% 
% 
% 
% 
% 
%     for i = 2:size(T,2)
%         t = T(i);
% 
% 
% 
%         B = 2.*M.*t.*[0,  -cos(omega*t), 0;
%             cos(omega*t), 0,  sin(omega*t);
%             0,  -sin(omega*t), 0];
%         C = [0,0, omega;
%             0,0,0;
%             -omega, 0,0];
%         domrho = domrho+ (B*rho+ C*domrho).*timestep;
% 
% 
% 
%         rho = [
%             exp(-3*t*epsilon/4) * ( ...
%             epsilon*((2*omega^2 + epsilon^2 + 8*omega*epsilon)*sinh(t*omegap/4) ...
%             - 2*omega*omegap*exp(3*t*epsilon/4) ...
%             - 2*omega*epsilon*sinh(t*omegap/4)) ...
%             + omegap*(2*omega^2 + epsilon^2 + 2*omega*epsilon)*cosh(t*omegap/4) ) ...
%             /(omegap*(2*omega^2 + epsilon^2));
%             0;
%             exp(-3*t*epsilon/4) * ( ...
%             -4*omega*(2*omega^2 + epsilon^2 + 2*omega*epsilon)*sinh(t*omegap/4) ...
%             - omegap*epsilon^2*exp(3*t*epsilon/4) ...
%             + omegap*epsilon^2*cosh(t*omegap/4) ...
%             - epsilon^3*sinh(t*omegap/4) ) ...
%             /(omegap*(2*omega^2 + epsilon^2))
%             ];
% 
%     end
%     QFI = [QFI, QFI(end)+ domrho'*domrho+(rho'*domrho)/(1-rho'*rho)];
%     purity(i) = rho'*rho;
% 
% 
% end
% 
% nexttile
% loglog(Tmaxvec, QFI, 'LineWidth', 3);
% hold on
% fplot(@(t) exp(-1)*2/epsilon*(8/3/pi+1)*t^3,'-- ','LineWidth', 1.5 )
% 
% 
% axis([5 100 125 2.5e5])
% 
% leg = legend({'QFI', '$\frac{2T^3}{ e\varepsilon} (1+\frac{8}{3 \pi})$','$\frac{T^3}{6e \min[\varepsilon_x,\varepsilon_z]}$'} ,'interpreter','latex','Location','northwest');
% xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('$Q(T)$','interpreter','latex');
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
% 
%  omega = .3;
%  epsilon  = 4*omega;
%  tau = (1/epsilon)*2;
% 
% M = 1;
% 
% timestep = .01;
% T0 = 0;
% 
% 
% 
% omegap = sqrt(epsilon^2- 16*omega^2);
% Tmaxmax = 200*tau;
% Tmaxvec = 0:tau:Tmaxmax;
% QFI = 0;
% purity = zeros(size(Tmaxvec,2),1);
% purity(1) = 1;
% 
% for j = 2:size(Tmaxvec,2)
% 
%     Tmax = Tmaxvec(j);
%     T0 = Tmaxvec(j-1);
%     T = T0:timestep:Tmax;
% t = T0;
%     rho = [cos(omega*t);0;sin(omega*t)];
%     domrho = [0;0;0];
% 
% 
% 
% 
% 
% 
%     for i = 2:size(T,2)
%         t = T(i);
% 
% 
% 
%         B = 2.*M.*t.*[0,  -cos(omega*t), 0;
%             cos(omega*t), 0,  sin(omega*t);
%             0,  -sin(omega*t), 0];
%         C = [0,0, omega;
%             0,0,0;
%             -omega, 0,0];
%         domrho = domrho+ (B*rho+ C*domrho).*timestep;
% 
% 
% 
%         rho = [
%             exp(-3*t*epsilon/4) * ( ...
%             epsilon*((2*omega^2 + epsilon^2 + 8*omega*epsilon)*sinh(t*omegap/4) ...
%             - 2*omega*omegap*exp(3*t*epsilon/4) ...
%             - 2*omega*epsilon*sinh(t*omegap/4)) ...
%             + omegap*(2*omega^2 + epsilon^2 + 2*omega*epsilon)*cosh(t*omegap/4) ) ...
%             /(omegap*(2*omega^2 + epsilon^2));
%             0;
%             exp(-3*t*epsilon/4) * ( ...
%             -4*omega*(2*omega^2 + epsilon^2 + 2*omega*epsilon)*sinh(t*omegap/4) ...
%             - omegap*epsilon^2*exp(3*t*epsilon/4) ...
%             + omegap*epsilon^2*cosh(t*omegap/4) ...
%             - epsilon^3*sinh(t*omegap/4) ) ...
%             /(omegap*(2*omega^2 + epsilon^2))
%             ];
% 
%     end
%     QFI = [QFI, QFI(end)+ domrho'*domrho+(rho'*domrho)/(1-rho'*rho)];
%     purity(i) = rho'*rho;
% 
% 
% end
% 
% nexttile
% loglog(Tmaxvec, QFI, 'LineWidth', 3);
% hold on
% fplot(@(t) exp(-1)*2/epsilon*(8/3/pi+1)*t^3,'-- ','LineWidth', 1.5 )
% 
% 
% axis([10 254 2000 1e7])
% 
% leg = legend({'QFI', '$\frac{2T^3}{ e\varepsilon} (1+\frac{8}{3 \pi})$','$\frac{T^3}{6e \min[\varepsilon_x,\varepsilon_z]}$'} ,'interpreter','latex','Location','northwest');
% xl = xlabel('$T$','interpreter','latex');
% yl = ylabel('$Q(T)$','interpreter','latex');
% 
% set(gca, "FontSize", 15)
% leg.FontSize = 20;
% xl.FontSize = 25;
% yl.FontSize = 25;
