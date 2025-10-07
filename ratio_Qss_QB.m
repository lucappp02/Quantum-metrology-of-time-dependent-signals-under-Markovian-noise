function y = ratio_Qss_QB(lambda, T, gamma)

M = lambda(1);
N = lambda(2);
mu = lambda(3);

if N == 1
    eta = 1;
    nu = 1;
else
    A = 1 - ( cos( mu ) )^( N - 2 );
    B = 4 * sin( mu / 2 ) * ( cos( mu /2 ) )^( N - 2 );
    eta = ( cos( mu /2 ) )^( 2 * ( N - 1 ) );
    nu = 1 - 1 / 4 * ( N - 1 ) * ( sqrt( A^2 + B^2 ) - A );
end
Qss = N * T^2 / M * eta / ( nu + exp( 2 * gamma * T / M ) - 1 );


Tc = log( 2 ) / N / gamma ;
if T < Tc
    QB = 1 / gamma^2 * ( 1 - 2^( T / Tc ) )^2;
else
    QB = N / 2 / gamma * ( 1 / 2 / N / gamma + ( T - Tc) );
end

y = Qss / QB;

end