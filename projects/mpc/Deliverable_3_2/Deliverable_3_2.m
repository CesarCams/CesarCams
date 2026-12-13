addpath(fullfile('..', 'src'));
addpath(fullfile('..', 'templates'));


import casadi.*

close all
clear 
clc



Ts = 1/20;
rocket = Rocket(Ts);
 [xs, us] = rocket.trim();       % Compute steady−state for which 0 = f(xs,us)
sys = rocket.linearize(xs, us); % Linearize the nonlinear model about trim point

[sys_x, sys_y, sys_z, sys_roll] = rocket.decompose(sys, xs, us);

% Design MPC controller
H = 10; % Horizon length in seconds 
Tf = 10;
x0 = [0;0;0;0];

%% Closed-loop simulation with horizon H=10


ref_x = -4;

mpc_x = MpcControl_x(sys_x, Ts, H);
%u_x = mpc_x.get_u(x0);

% Evaluate once and plot optimal open−loop trajectory,
% pad last input to get consistent size with time and state
[u, T_opt, X_opt, U_opt] = mpc_x.get_u(x0,ref_x);
U_opt(:,end+1) = NaN;

[T_cl, X_cl, U_cl] = rocket.simulate_f(sys_x, x0, Tf, @mpc_x.get_u, ref_x);

%figure;
ph = rocket.plotvis_sub(T_cl, X_cl, U_cl, sys_x, xs, us);
title('Closed-loop simulation');

% %set(gcf, 'Position', get(0, 'Screensize'));  % Maximize the figure window

%% Open-loop simulation with horizon H=10

mpc_x = MpcControl_x(sys_x, Ts, H);
u_x = mpc_x.get_u(x0,ref_x);

% Evaluate once and plot optimal open−loop trajectory,
% pad last input to get consistent size with time and state
[u, T_ol, X_ol, U_ol] = mpc_x.get_u(x0,ref_x);
U_ol(:,end+1) = 0;

%figure;
ph = rocket.plotvis_sub(T_ol, X_ol, U_ol, sys_x, xs, us);
title('Open-loop simulation');

%% Plot of the terminal set 

Q = 1 * eye(4);
R = 10;

% Constraints
% u in U = { u | Mu <= m }
M = [1;-1]; m = [0.26;0.26];
% x in X = { x | Fx <= f }
F = [0,1,0,0;0,-1,0,0]; f = [0.1745;0.1745];

% Compute LQR controller for unconstrained system
[K,Qf,~] = dlqr(mpc_x.A,mpc_x.B,Q,R);
% MATLAB defines K as -K, so invert its signal
K = -K; 

Xf = polytope([F;M*K],[f;m]);
Acl = [mpc_x.A+mpc_x.B*K];
while 1
    prevXf = Xf;
    [T,t] = double(Xf);
    preXf = polytope(T*Acl,t);
    Xf = intersect(Xf, preXf);
    if isequal(prevXf, Xf)
        break
    end
end

figure
Xf.projection(1:2).plot();

figure
Xf.projection(2:3).plot();

figure
Xf.projection(3:4).plot();
