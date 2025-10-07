function y = GA_spin_squeezing_fixedN(  np,pe, k, pm, P_infection, Perc_infected, maxit, T, gamma,N)


% random generation

tol = .001;
maxM = ceil(N*gamma/5);
maxmu = 2*(24)^(1/6)*(2)^(2/3)*N^(-2/3);


lambda = zeros(2,np);

for i = 1:np
    lambda(1,i) = randi(maxM); %%% M number of measurement
    lambda(2,i) =maxmu*rand;  %%% \mu squeezing angle

end
% (24)^(1/6)*(2)^(2/3)*N^(-2/3)


for flg = 1:maxit

    %fitness evaluation

    fitness_score = zeros(np,1);

    for i = 1:np
        fitness_score(i)= ratio_Qss_QB([lambda(1,i),N,lambda(2,i)] , T , gamma);
    end

    %sorting

    [fitness_score, ind] = sort(fitness_score,'descend');
    lambda = lambda(:,ind);



    N_elite = floor(pe*np);
    child = zeros(2,np);
    child(:,1: N_elite)= lambda(:,1: N_elite);





    for i = N_elite+1:np

        %%TOURNAMENT
        r1 = min(randi([1,np], 1,k));
        r2 = min(randi([1,np], 1,k));

        %crossover

        for l = 1:2

            x = randi([0 1]);
            if x
                child(l,i) = lambda(l,r1);
            else
                child(l,i) = lambda(l,r2);
            end
        end
    end

    %%% mutation
    fitness_score = zeros(np,1);

    for i = 1:np
        fitness_score(i)= ratio_Qss_QB([lambda(1,i),N,lambda(2,i)] , T , gamma);
    end
    if fitness_score(1) > 1-tol
        break
    end

    N_infected = floor(Perc_infected*np);
    for i = N_elite+1:np
        x = rand;
        if x < pm*fitness_score(i)
            

            child(1,i) = child(1, i)+floor(maxM/10*(1-fitness_score(i))*randn(1));

            child(2,i) =  child(2, i)+maxmu/10*(1-fitness_score(i))*randn(1);

            if child(1,i) <=0
                child(1,i) =randi(maxM);
            end
           
        end
        if child(2,i) <0
            child(2,i) = -child(2,i);
        end
        child(2,i) = mod(child(2,i),2*pi);


        %%%infection
        if i >np-N_infected
            y = rand;
            if y < P_infection
                lambda(1,i) = randi(maxM); %%% M number of measurement
                lambda(2,i) =maxmu*rand;  %%% \mu squeezing angle
            end
        end

    end
    lambda = child;

end


 % lambda(2,1)
 child(1,1)
 child(2,1)

y = fitness_score(1);

end

