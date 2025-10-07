function y = abplot_multiplicative_time_dependance(L,H,N)


%construct a-b plot for a 2x2 hamiltonian of the form f*H and a lindblad
%operator L
%


%the vector of Hermitian matrices that we minimize over
h1=sdpvar(1,1,'full','real');
h2=sdpvar(1,1,'full','complex');
h3=sdpvar(1,1,'full','real');


% sdpvars construction
alphaSqrt = h2*eye(2)+ h3*L;
beta = H + h1*eye(2)+ h2*L'+h2'*L+h3*(L')*L;


% evaluation of bminus
b=sdpvar(1);
Objective = b;
Constraints_b = [ [ b*eye(2) , 1i*beta ; -1i*beta' , b*eye(2)] >= 0 ];
options = sdpsettings('verbose',0,'solver','mosek');
sol = optimize(Constraints_b,Objective,options);
bminus = value(Objective);

% evaluation of bplus
b=sdpvar(1);
Objective = b;
a = 0;
Constraints_ab = [ [ a*eye(2) , alphaSqrt' ; alphaSqrt , eye(2)] >= 0 ,  [ b*eye(2) , 1i*beta ; -1i*beta' , b*eye(2)] >= 0 ];
options = sdpsettings('verbose',0,'solver','mosek');
sol = optimize(Constraints_ab,Objective,options);
bplus = value(Objective);

step = (bplus-bminus)/N;

 b_arr = bminus:(bplus-bminus)/N:bplus;
% generation of a-b plot
    a_arr = [];
    tic
    
    for index2 =1:size(b_arr,2)-1

        a=sdpvar(1);
        Objective = a;
        Constraints_ab = [ [ a*eye(2) , alphaSqrt' ; alphaSqrt , eye(2)] >= 0 ,  [ b_arr(index2)*eye(2) , 1i*beta ; -1i*beta' , b_arr(index2)*eye(2)] >= 0 ];
        options = sdpsettings('verbose',0,'solver','mosek');
        sol = optimize(Constraints_ab,Objective,options);
        a_arr = [a_arr,value(Objective)];
    end

    toc
    
a_arr = [a_arr, 0];




y = [a_arr;b_arr];

end
