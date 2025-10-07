np = 20000;
pe= 0.05;
k = 100;

maxit = 50;

pm = 0.35;
P_infection = 0.2;
Perc_infected = 0.1;


gamma = 1;
T = [.001, .01, .1, 1];

N = [1e0, 1e1, 1e2, 1e3, 1e4, 1e5, 1e6, 1e7, 1e8]; 
ratio_timeind_1A = zeros(size(T,2), size(N,2));
for i= 1 : size(T,2)
  
    for j = 1: size(N,2)

       ratio_timeind_1A(i,j) = GA_spin_squeezing_fixedN(  np,pe, k, pm, P_infection, Perc_infected, maxit, T(i), gamma,N(j));
       j
    end
    
end
 save('ratio_timeind_1A','ratio_timeind_1A')