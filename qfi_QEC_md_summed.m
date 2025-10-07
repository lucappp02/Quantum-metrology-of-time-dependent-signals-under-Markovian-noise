
timestep = .01;
T0 = 0;
a = 0.5;
omega = 1;
epsx = a;
epsz = 2*a;
tau = (1/epsx+1/epsz);
Tmaxmax = 500*tau;
Tmaxvec = 0:tau:Tmaxmax;
QFI = 0;
for j = 2:size(Tmaxvec,2)
    Tmax = Tmaxvec(j);
    T0 = Tmaxvec(j-1);
    T = T0:timestep:Tmax;
    theta = atan(-tan(omega*T0)*epsz/epsx);

    rho = [sin(theta);0;-cos(theta)];
    domrho = [0;0;0];

    purity = 1;
    randomqt = 0;



    for i = 2:size(T,2)
        t = T(i);
        theta = atan(-tan(omega*t)*epsz/epsx);
        dtheta = -omega*epsz/( epsx*(cos(omega*t))^2 + epsx*(sin(omega*t))^2 );
        eps = 1/2*(epsx+epsz+(epsz-epsx)*cos(2*theta));

        A = [-eps*(1+cos(2*theta)), 0, dtheta+ eps*sin(2*theta);
            0, -2*eps, 0;
            -dtheta - eps* sin(2*theta), 0, eps*(cos(2 * theta)-1)];
        B = [0, 2* t* cos(theta)*cos(theta+omega*t), 0;
            -2* t* cos(theta)*cos(theta+omega*t), 0,  2* t* sin(theta)*cos(theta+omega*t);
            0,  -2* t* sin(theta)*cos(theta+omega*t), 0];
        C = [0,0, dtheta;
            0,0,0;
            -dtheta, 0,0];

        domrho = domrho+ (B*rho+ C*domrho).*timestep;
        rho =rho+ A*rho.*timestep;


    end
    QFI = [QFI, QFI(end)+ domrho'*domrho+(rho'*domrho)/(1-rho'*rho)];
end

figure
tiledlayout(1,2)
nexttile
loglog(Tmaxvec, QFI, 'LineWidth', 3);
hold on
fplot(@(t) exp(-1)/6*(1/epsx+1/epsz)*t^3,'-- ','LineWidth', 1.5 )
hold on
fplot(@(t) exp(-1)/6/min(epsx,epsz)*t^3, '-- ','LineWidth', 1.5)

axis([33 1500 3e3 5e8])
leg = legend({'QFI', '$\frac{T^3}{6e} (\frac{1}{\varepsilon_x}+\frac{1}{\varepsilon_z})$','$\frac{T^3}{6e \min[\varepsilon_x,\varepsilon_z]}$'} ,'interpreter','latex','Location','southeast');
xl = xlabel('$T$','interpreter','latex');
yl = ylabel('$Q(T)$','interpreter','latex');

set(gca, "FontSize", 15)
leg.FontSize = 20;
xl.FontSize = 25;
yl.FontSize = 25;




timestep = .01;
T0 = 0;
a = .07;
omega = 0.2;
epsx = a;
epsz = 1.5*a;
tau = (1/epsx+1/epsz);
Tmaxmax = 500*tau;
Tmaxvec = 0:tau:Tmaxmax;
QFI = 0;
for j = 2:size(Tmaxvec,2)
    Tmax = Tmaxvec(j);
    T0 = Tmaxvec(j-1);
    T = T0:timestep:Tmax;
    theta = atan(-tan(omega*T0)*epsz/epsx);

    rho = [sin(theta);0;-cos(theta)];
    domrho = [0;0;0];

    purity = 1;
    randomqt = 0;



    for i = 2:size(T,2)
        t = T(i);
        theta = atan(-tan(omega*t)*epsz/epsx);
        dtheta = -omega*epsz/( epsx*(cos(omega*t))^2 + epsx*(sin(omega*t))^2 );
        eps = 1/2*(epsx+epsz+(epsz-epsx)*cos(2*theta));

        A = [-eps*(1+cos(2*theta)), 0, dtheta+ eps*sin(2*theta);
            0, -2*eps, 0;
            -dtheta - eps* sin(2*theta), 0, eps*(cos(2 * theta)-1)];
        B = [0, 2* t* cos(theta)*cos(theta+omega*t), 0;
            -2* t* cos(theta)*cos(theta+omega*t), 0,  2* t* sin(theta)*cos(theta+omega*t);
            0,  -2* t* sin(theta)*cos(theta+omega*t), 0];
        C = [0,0, dtheta;
            0,0,0;
            -dtheta, 0,0];

        domrho = domrho+ (B*rho+ C*domrho).*timestep;
        rho =rho+ A*rho.*timestep;


    end
    QFI = [QFI, QFI(end)+ domrho'*domrho+(rho'*domrho)/(1-rho'*rho)];
end

nexttile
loglog(Tmaxvec, QFI, 'LineWidth', 3);
hold on
fplot(@(t) exp(-1)/6*(1/epsx+1/epsz)*t^3,'-- ','LineWidth', 1.5 )
hold on
fplot(@(t) exp(-1)/6/min(epsx,epsz)*t^3, '-- ','LineWidth', 1.5)

axis([400 11000 1e8 2.5e12])

leg = legend({'QFI', '$\frac{T^3}{6e} (\frac{1}{\varepsilon_x}+\frac{1}{\varepsilon_z})$','$\frac{T^3}{6e \min[\varepsilon_x,\varepsilon_z]}$'} ,'interpreter','latex','Location','southeast');
xl = xlabel('$T$','interpreter','latex');
yl = ylabel('$Q(T)$','interpreter','latex');

set(gca, "FontSize", 15)
leg.FontSize = 20;
xl.FontSize = 25;
yl.FontSize = 25;












