classdef MpcControl_x < MpcControlBase
    
    methods
        % Design a YALMIP optimizer object that takes a steady-state state
        % and input (xs, us) and returns a control input
        function ctrl_opti = setup_controller(mpc, Ts, H)
            
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            % INPUTS
            %   X(:,1)       - initial state (estimate)
            %   x_ref, u_ref - reference state/input
            % OUTPUTS
            %   U(:,1)       - input to apply to the system
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            
            N_segs = ceil(H/Ts); % Horizon steps
            N = N_segs + 1;      % Last index in 1-based Matlab indexing

            [nx, nu] = size(mpc.B);
            
            % Targets (Ignore this before Todo 3.2)
            x_ref = sdpvar(nx, 1);
            u_ref = sdpvar(nu, 1);
            
            % Predicted state and input trajectories
            X = sdpvar(nx, N);
            U = sdpvar(nu, N-1);
            
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            % YOUR CODE HERE YOUR CODE HERE YOUR CODE HERE YOUR CODE HERE
            
            % NOTE: The matrices mpc.A, mpc.B, mpc.C and mpc.D are
            %       the DISCRETE-TIME MODEL of your system
            
            % SET THE PROBLEM CONSTRAINTS con AND THE OBJECTIVE obj HERE
            
            Q = 1 * eye(4);
            R = 1;

            % Constraints
            % u in U = { u | Mu <= m }
            M = [1;-1]; m = [0.26;0.26];
            % x in X = { x | Fx <= f }
            F = [0,1,0,0;0,-1,0,0]; f = [0.1745;0.1745];

            
            [Xf, Qf]= compute_final_set(mpc, F, f, M, m, Q, R);
            [Ff,ff] = double(Xf);

            obj = 0;
            con = [];
            
            for i = 1:N-1
                con = con + (X(:,i+1) == mpc.A*X(:,i) + mpc.B*U(:,i));
                con = con + (F*X(:,i) <= f) + (M*U(:,i) <= m);
                obj = obj + (X(:,i)-x_ref)'*Q*(X(:,i)-x_ref) + (U(:,i)-u_ref)'*R*(U(:,i)-u_ref);
            end
            con = con + (Ff*(X(:,N)-x_ref) <= ff);
            obj = obj + (X(:,N)-x_ref)'*Qf*(X(:,N)-x_ref);
            % YOUR CODE HERE YOUR CODE HERE YOUR CODE HERE YOUR CODE HERE
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            
            % Return YALMIP optimizer object

%             figure
%             Xf.projection(1:2).plot();

            ctrl_opti = optimizer(con, obj, sdpsettings('solver','gurobi'), ...
                {X(:,1), x_ref, u_ref}, {U(:,1), X, U});
        end
        
        % Design a YALMIP optimizer object that takes a position reference
        % and returns a feasible steady-state state and input (xs, us)
        function target_opti = setup_steady_state_target(mpc)
            
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            % INPUTS
            %   ref    - reference to track
            % OUTPUTS
            %   xs, us - steady-state target
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            
            [nx, nu] = size(mpc.B);
            
            % Targets (Ignore this before Todo 3.2)
            xs = sdpvar(nx, 1);
            us = sdpvar(nu, 1);
            
            % Reference position (Ignore this before Todo 3.2)
            ref = sdpvar;
            
            %ref=0;

            R = 1;

            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            % YOUR CODE HERE YOUR CODE HERE YOUR CODE HERE YOUR CODE HERE
            % You can use the matrices mpc.A, mpc.B, mpc.C and mpc.D

            M = [1;-1]; m = [0.26;0.26];

            con = [-0.26 <= us <= 0.26,...
            xs == mpc.A*xs + mpc.B*us    ,...
            ref == mpc.C*xs      ];

            %obj   = us'*R*us;
            obj = us'*R*us;
%             xs = double(xs);
%             us = double(us);
            
%             Q = 1 * eye(4);
%             R = 10;
% 
%             % Constraints
%             % u in U = { u | Mu <= m }
%             M = [1;-1]; m = [0.26;0.26];
%             % x in X = { x | Fx <= f }
%             F = [0,1,0,0;0,-1,0,0]; f = [0.1745;0.1745];
% 
%             % Compute LQR controller for unconstrained system
%             [K,Qf,~] = dlqr(mpc.A,mpc.B,Q,R);
%             % MATLAB defines K as -K, so invert its signal
%             K = -K; 
% 
%             Xf = polytope([F;M*K],[f;m]);
%             Acl = [mpc.A+mpc.B*K];
%             while 1
%                 prevXf = Xf;
%                 [T,t] = double(Xf);
%                 preXf = polytope(T*Acl,t);
%                 Xf = intersect(Xf, preXf);
%                 if isequal(prevXf, Xf)
%                     break
%                 end
%             end
%             [Ff,ff] = double(Xf);
% 
%             
%             
%             for i = 1:N-1
%                 con = con + (X(:,i+1) == mpc.A*X(:,i) + mpc.B*U(:,i));
%                 con = con + (F*X(:,i) <= f) + (M*U(:,i) <= m);
%                 obj = obj + (X(:,i)-xs)'*Q*(X(:,i)-xs) + (U(:,i)-us)'*R*(U(:,i)-us);
%             end
%             con = con + (Ff*X(:,N) <= ff);
%             obj = obj + (X(:,N)-xs)'*Qf*(X(:,N)-xs);
% %             YOUR CODE HERE YOUR CODE HERE YOUR CODE HERE YOUR CODE HERE
% %             %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% %             
% %             Compute the steady-state target
              target_opti = optimizer(con, obj, sdpsettings('solver', 'gurobi'), ref, {xs, us});
              %display(target_opti)
        end
    end
end
