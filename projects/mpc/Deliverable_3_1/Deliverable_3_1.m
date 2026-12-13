addpath(fullfile('..', 'src'));
addpath(fullfile('..', 'templates'));


import casadi.*

close all
clear all
clc



Ts = 1/20;
rocket = Rocket(Ts);
 [xs, us] = rocket.trim();       % Compute steady−state for which 0 = f(xs,us)
sys = rocket.linearize(xs, us); % Linearize the nonlinear model about trim point

[sys_x, sys_y, sys_z, sys_roll] = rocket.decompose(sys, xs, us);

%% Simulation for sys_x
H = 10; % Horizon length in seconds 
Tf = 10;
x0 = [0;0;0;3];
%% Closed-loop simulation for sys_x
mpc_x = MpcControl_x(sys_x, Ts, H);

[T_cl, X_cl, U_cl] = rocket.simulate_f(sys_x, x0, Tf, @mpc_x.get_u, 0);

ph = rocket.plotvis_sub(T_cl, X_cl, U_cl, sys_x, xs, us);
title('Closed-loop simulation');
%% Open-loop simulation for sys_x 

mpc_x = MpcControl_x(sys_x, Ts, H);

[u, T_ol, X_ol, U_ol] = mpc_x.get_u(x0);
U_ol(:,end+1) = 0;

ph = rocket.plotvis_sub(T_ol, X_ol, U_ol, sys_x, xs, us);
title('Open-loop simulation');


%% Simulation for sys_y
H = 10; % Horizon length in seconds 
Tf = 10;
x0 = [0;0;0;3];

%% Closed-loop simulation for sys_y
mpc_y = MpcControl_x(sys_y, Ts, H);

[T_cl, X_cl, U_cl] = rocket.simulate_f(sys_y, x0, Tf, @mpc_y.get_u, 0);

ph = rocket.plotvis_sub(T_cl, X_cl, U_cl, sys_y, xs, us);
title('Closed-loop simulation');
%% Open-loop simulation for sys_y

mpc_y = MpcControl_x(sys_y, Ts, H);

[u, T_ol, X_ol, U_ol] = mpc_x.get_u(x0);
U_ol(:,end+1) = 0;

ph = rocket.plotvis_sub(T_ol, X_ol, U_ol, sys_y, xs, us);
title('Open-loop simulation');

%% Simulation for sys_z
H = 10; % Horizon length in seconds 
Tf = 10;
x0 = [0;3];

%% Closed-loop simulation for sys_z
mpc_z = MpcControl_z(sys_z, Ts, H);

[T_cl, X_cl, U_cl] = rocket.simulate_f(sys_z, x0, Tf, @mpc_z.get_u, 0);

ph = rocket.plotvis_sub(T_cl, X_cl, U_cl, sys_z, xs, us);
title('Closed-loop simulation');
%% Open-loop simulation for sys_z

mpc_z = MpcControl_z(sys_z, Ts, H);

[u, T_ol, X_ol, U_ol] = mpc_z.get_u(x0);
U_ol(:,end+1) = 0;
U_ol = U_ol + 56.667 *ones(1, size(U_ol,2));
ph = rocket.plotvis_sub(T_ol, X_ol, U_ol, sys_z, xs, us);
title('Open-loop simulation');

%% Simulation for sys_roll
Tf=10;
H = 10; 
x0= [0;deg2rad(40)];

%% Closed-loop simulation for sys_roll
mpc_roll = MpcControl_roll(sys_roll, Ts, H);

[T_cl, X_cl, U_cl] = rocket.simulate_f(sys_roll, x0, Tf, @mpc_roll.get_u, 0);

ph = rocket.plotvis_sub(T_cl, X_cl, U_cl, sys_roll, xs, us);
title('Closed-loop simulation');
%% Open-loop simulation for sys_roll

mpc_roll = MpcControl_roll(sys_roll, Ts, H);

[u, T_ol, X_ol, U_ol] = mpc_roll.get_u(x0);
U_ol(:,end+1) = 0;
ph = rocket.plotvis_sub(T_ol, X_ol, U_ol, sys_roll, xs, us);
title('Open-loop simulation');


%%                             PLOT OF THE TERMINAL SETS 
%% Plot of the terminal set sys_x

Q = diag([5,1,1,5]);
R = 1;

% Constraints
% u in U = { u | Mu <= m }
M = [1;-1]; m = [0.26;0.26];
% x in X = { x | Fx <= f }
F = [0,1,0,0;0,-1,0,0]; f = [0.1745;0.1745];
[Xf_x, ~] = compute_final_set(mpc_x, F, f, M, m, Q, R);

figure('Position', [100, 100, 1600, 400])
title ('Invariant set for sys_x')
subplot(1, 3, 1);
plot(Xf_x.projection(1:2));
xlabel('\beta');
ylabel('\omega_y');
title('Projection of Terminal Set on the first two dimensions');
subplot(1, 3, 2);
plot(Xf_x.projection(2:3));
xlabel('\beta');
ylabel('v_x');
title('Projection of Terminal Set on the second and third dimensions');
subplot(1, 3, 3);
plot(Xf_x.projection(3:4));
xlabel('v_x');
ylabel('x');
title('Projection of Terminal Set on the third and fourth dimensions');

%% Plot of the terminal set sys_y
Q = 1 * eye(4);
R = 1;

% Constraints
% u in U = { u | Mu <= m }
M = [1;-1]; m = [0.26;0.26];
% x in X = { x | Fx <= f }
F = [0,1,0,0;0,-1,0,0]; f = [0.1745;0.1745];
[Xf_y, ~] = compute_final_set(mpc_y, F, f, M, m, Q, R);

figure('Position', [100, 100, 1600, 400])
title ('Invariant set for sys_y')
subplot(1, 3, 1);
plot(Xf_y.projection(1:2));
xlabel('\alpha');
ylabel('\omega_x');
title('Projection of Terminal Set on the first two dimensions');
subplot(1, 3, 2);
plot(Xf_y.projection(2:3));
xlabel('\alpha');
ylabel('v_y');
title('Projection of Terminal Set on the second and third dimensions');
subplot(1, 3, 3);
plot(Xf_y.projection(3:4));
xlabel('v_y');
ylabel('y');
title('Projection of Terminal Set on the third and fourth dimensions');

%% Plot of the terminal set for sys_z and sys_roll
 Q = 10* eye(2);
R = 0.05;

% Constraints
% u in U = { u | Mu <= m }
M = [1;-1]; m = [80-56.667;-(50-56.667)];
% x in X = { x | Fx <= f }
F = [0,0;0,0]; f = [inf;inf];
[Xf_z,~]= compute_final_set(mpc_z, F, f, M, m, Q, R);

 Q = 5 * eye(2);
R = 0.05;

% Constraints
% u in U = { u | Mu <= m }
M = [1;-1]; m = [20;20];
% x in X = { x | Fx <= f }
F = [0,0;0,0]; f = [inf;inf];

[Xf_roll,~]= compute_final_set(mpc_roll, F, f, M, m, Q, R);    


figure ('Position', [100, 100, 900, 400])

subplot(1, 2, 1);
plot(Xf_z);
xlabel('v_z');
ylabel('z');
title ('Invariant set sys_z')
subplot(1, 2, 2);
plot(Xf_roll);
xlabel('\omega_z');
ylabel('\gamma');
title ('Invariant set sys_{roll}')
