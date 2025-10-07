% 
% ap = A_pi_6_AC(1,1) ;
% bm = A_pi_6_AC(2,1) ;
% bp = A_pi_6_AC(2,end) ;
% ratioab = ap/bm;
% x = 6.4692:.0000001: 6.4695;
% fun = @(t) abs(t.*cos(t));
% fun1 = @(t) t.^2.*(cos(t)).^2;
% int = [];
% for i = 1: size(x,2)
%  int =[int, (integral(fun, 0,x(i)))^2];
% end
% int1 = [];
% for i = 1: size(x,2)
%  int1 =[int1, integral(fun1, 0,x(i))];
% end
% 
% figure
% plot(x,ratioab.*int1- int)
% 
% %taup = 6.4694
% 
% 
% ratioab = ap/bp;
% x = 3.462:0.000001:3.463;
% fun = @(t) abs(t.*cos(t));
% fun1 = @(t) t.^2.*(cos(t)).^2;
% int = [];
% for i = 1: size(x,2)
%  int =[int, (integral(fun, 0,x(i)))^2];
% end
% int1 = [];
% for i = 1: size(x,2)
%  int1 =[int1, integral(fun1, 0,x(i))];
% end
% 
% figure
% plot(x,ratioab.*int1- int)
% 
% %taum = 3.4626








% ap = A_pi_20_AC(1,1) ;
% bm = A_pi_20_AC(2,1) ;
% bp = A_pi_20_AC(2,end) ;
% ratioab = ap/bm;
% x = 25.862:.000001: 25.863;
% fun = @(t) abs(t.*cos(t));
% fun1 = @(t) t.^2.*(cos(t)).^2;
% int = [];
% for i = 1: size(x,2)
%  int =[int, (integral(fun, 0,x(i)))^2];
% end
% int1 = [];
% for i = 1: size(x,2)
%  int1 =[int1, integral(fun1, 0,x(i))];
% end
% 
% figure
% plot(x,ratioab.*int1- int)

%taup = 25.8627


% ratioab = ap/bp;
% x = 4.075:0.00001:4.078;
% fun = @(t) abs(t.*cos(t));
% fun1 = @(t) t.^2.*(cos(t)).^2;
% int = [];
% for i = 1: size(x,2)
%  int =[int, (integral(fun, 0,x(i)))^2];
% end
% int1 = [];
% for i = 1: size(x,2)
%  int1 =[int1, integral(fun1, 0,x(i))];
% end
% 
% figure
% plot(x,ratioab.*int1- int)

%taum = 4.0772

% 
% ap = A_se_AC(1,1) ;
% bp = A_se_AC(2,end) ;
% ratioab = ap/bp;
% x = 65.58:.0001: 65.59;
% fun = @(t) abs(t.*cos(t));
% fun1 = @(t) t.^2.*(cos(t)).^2;
% int = [];
% for i = 1: size(x,2)
%  int =[int, (integral(fun, 0,x(i)))^2];
% end
% int1 = [];
% for i = 1: size(x,2)
%  int1 =[int1, integral(fun1, 0,x(i))];
% end
% 
% figure
% plot(x,ratioab.*int1- int)

%taum = 65.584


ap = A_z_AC(1,1) ;
bp = A_z_AC(2,end) ;
ratioab = ap/bp;
x = 4.1384:.00001:4.1389;
fun = @(t) abs(t.*cos(t));
fun1 = @(t) t.^2.*(cos(t)).^2;
int = [];
for i = 1: size(x,2)
 int =[int, (integral(fun, 0,x(i)))^2];
end
int1 = [];
for i = 1: size(x,2)
 int1 =[int1, integral(fun1, 0,x(i))];
end

figure
plot(x,ratioab.*int1- int)
%% taum = 4.1387