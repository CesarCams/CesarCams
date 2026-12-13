function plot_terminal_set(mpc, controler)
%       mpc : system that we will use to compute the terminal set
%       Controleur : string that indicates for which controler do we have
%       to plot the terminal set of {'x', 'y', 'z', 'roll'}
%
%       In each case, we will define the constraints of the specified
%       controleur, compute the terminal set and plot it 
%
%

Q = 1 * eye(4);
R = 10;
if strcmp(controler,'x')   
    M = [1;-1]; m = [0.26;0.26];
    F = [0,1,0,0;0,-1,0,0]; f = [0.1745;0.1745];   
    [K,Qf,~] = dlqr(mpc_x.A,mpc_x.B,Q,R);
    K = -K; 
    
    Xf = polytope([F;M*K],[f;m]);
    Acl = [mpc_x.A+mpc_x.B*K];

    
elseif strcmp(controler,'y')
            M = [1;-1]; m = [0.26;0.26];     
            F = [0,1,0,0;0,-1,0,0]; f = [0.1745;0.1745];
            [K,Qf,~] = dlqr(mpc.A,mpc.B,Q,R);
            K = -K; 

            Xf = polytope([F;M*K],[f;m]);
            Acl = [mpc.A+mpc.B*K];
elseif strcmp(controler,'z')
elseif strcmp(controler,'roll')
end 

while 1
        prevXf = Xf;
        [T,t] = double(Xf);
        preXf = polytope(T*Acl,t);
        Xf = intersect(Xf, preXf);
        if isequal(prevXf, Xf)
            break
        end
    end

end 