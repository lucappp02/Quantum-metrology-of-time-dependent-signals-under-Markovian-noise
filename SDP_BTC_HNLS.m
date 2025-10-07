gamma = 1;
qfin = [];
parsn = [];
for N = 3:3
% KrausOps has all the Kraus operators stacked in a column, therefore a
% (dimOut*nKraus) x dimIn matrix 
% KrausOpsDeriv has all the derivatives of the Kraus operators stacked in a
% column, therefore it is a (dimOut*nKraus*npar)xdimIn matrix
%   



sx = [0 1; 1 0];
sy = [0 -1i; 1i 0];
sz = [1 0; 0 -1];
dim = 2^N;
nLind= N; 
LindOps_single = zeros(dim*nLind, dim,2); %% x, y or z

t=sdpvar(1);
%the vector of Hermitian matrices that we minimize over
realcoeff_sing=sdpvar(N,1,2,'full','real');  %% x or y
realcoeff_mat=sdpvar(N,N,3,'full','real');  %% x or y

Id = eye(dim); 
Id2 = eye(2);
tic
temp1 = 1;
Sx = zeros(dim);
Sy = zeros(dim);
Sz = zeros(dim);
for i= 1:N
    temp2 = 1;
    for j = i+1:N
        temp2 = kron(temp2,Id2);
    end
    sx_n = kron(kron(temp1, sx), temp2);
    sy_n = kron(kron(temp1, sy), temp2);
    sz_n = kron(kron(temp1, sz), temp2);
    LindOps((i-1)*dim+1:i*dim,:,1) = sqrt(gamma)*sx_n;
    LindOps((i-1)*dim+1:i*dim,:,2) = sqrt(gamma)*sy_n;
    Sz = Sz + 1/2*sz_n; 
    temp1 = kron(temp1, Id2);
end
LindOps_mat_xx = LindOps(:,:,1)*LindOps(:,:,1)';
LindOps_mat_yy = LindOps(:,:,2)*LindOps(:,:,2)';
LindOps_mat_xy = LindOps(:,:,1)*LindOps(:,:,2)';

% 
% HamOpOrt = Sz-1/(2*N)*SpSm;

HamOp = Sz;
toc
beta = HamOp;
for i = 1:N
     beta = beta+ realcoeff_sing(i,1)*LindOps((i-1)*dim+1:i*dim,:,1)+realcoeff_sing(i,2)*LindOps((i-1)*dim+1:i*dim,:,2);
    for j = 1:N 
        beta = beta + realcoeff_mat(i,j,1)*LindOps_mat_xx((i-1)*dim+1:i*dim,(j-1)*dim+1:j*dim)+realcoeff_mat(i,j,2)*LindOps_mat_yy((i-1)*dim+1:i*dim,(j-1)*dim+1:j*dim)+realcoeff_mat(i,j,3)*LindOps_mat_xy((i-1)*dim+1:i*dim,(j-1)*dim+1:j*dim);
    end
end


tic

Constraints =  [ t*eye(dim) , beta ; beta , t*eye(dim)] >= 0 ;

Objective = t;

% options = sdpsettings('verbose',1,'solver','scs');
options = sdpsettings('verbose',1,'solver','mosek');

sol = optimize(Constraints,Objective,options);
toc
QFIbound=value(Objective)^2;

OutPar=value(realcoeff);
qfin = [qfin QFIbound];
parsn = [parsn OutPar];
end


qfin
% x = 1:1:N;
% figure 
% 
% plot(x,qfin./x.^2, 'LineWidth',2.5)
% hold on
% 
% fplot(@(x) 1/4,'LineWidth',2.5) 
