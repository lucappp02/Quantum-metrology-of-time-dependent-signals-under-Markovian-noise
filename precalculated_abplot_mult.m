sz = [1,0; 0,-1];
sx = [0,1;1,0];
sm = [0,0;1,0];

gamma = .1;
N = 500;

% %%HNLS theta
% theta = pi/3;
% H = sz; 
% L = sqrt(gamma).*(cos(theta)*sz+ sin(theta)*sx);
% A_theta_AC = abplot_multiplicative_time_dependance(L,H,N);
% save('A_theta_AC','A_theta_AC')
% 
% %% HLS SE
% H = sz; 
% L = sqrt(gamma).*(sm);
% A_se_AC = abplot_multiplicative_time_dependance(L,H,N);
% save('A_se_AC','A_se_AC')
% 
% 
% %% HLS parallel dephasing
% H = sz; 
% L = sqrt(gamma).*(sz);
% A_z_AC = abplot_multiplicative_time_dependance(L,H,N);
% save('A_z_AC','A_z_AC')
% 
% %% HNLS orthogonal dephsing
% 
% H = sz; 
% L = sqrt(gamma).*(sx);
% A_x_AC = abplot_multiplicative_time_dependance(L,H,N);
% % save('A_x_AC','A_x_AC')
% 
% 
% theta = pi/6;
% H = sz; 
% L = sqrt(gamma).*(cos(theta)*sz+ sin(theta)*sx);
% A_pi_6_AC = abplot_multiplicative_time_dependance(L,H,N);
% save('A_pi_6_AC','A_pi_6_AC')
% 
% theta = pi/20;
% H = sz; 
% L = sqrt(gamma).*(cos(theta)*sz+ sin(theta)*sx);
% A_pi_20_AC = abplot_multiplicative_time_dependance(L,H,N);
% save('A_pi_20_AC','A_pi_20_AC')


