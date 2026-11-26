function [ppm_round3,x_round3,B_round3,Hround3]= runPSHybrid(ppmtarget, Hbare,M,A,Bbare,ironThickness_min_new,ironThickness_max,N,s,pou,R,MZ,MP,Kharm)
%==========================================================================
% field & Harmonic-constrained hybrid passive shimming
%==========================================================================

% Prepare Hnm and Snm
B0 = Hbare(1);
fac = B0/1e6;
Hnm = (Hbare(2:end)) * fac;   % convert harmonics values from ppm to field (Tesla)
H = Kharm*A;  % sensitivity 
H0 = H(:,1); %DC component in the harmonics sensitivity matrix, already in Telsa
AH = H(2:end,:); %rest components in the harmonics sensitivity matrix
threashould_harm = zeros(length(Hnm),1)  + 0.1*fac; % harmonics threshould 0.1ppm
tol = ppmtarget/1e6/2;  
Hdc = H(1 + zeros(M,1), :);
AAh = [   
             A-Hdc; %field
            -A+Hdc;
             AH;% Harmonics ;
            -AH; 
             ]; 

bb = zeros(length(Hnm),1) + threashould_harm ;
BBh = [ ...
        B0*(1+tol)-Bbare; %field
        B0*(-1+tol)+Bbare;
        bb - Hnm; % Harmonics ;
        bb + Hnm; 
        ];

f  = ones(N,1);                          % objective: minimise total iron thickness
lb = zeros(N,1);                         % lower bound of the iron thickness
ub = zeros(N,1) + ironThickness_max;     % upper bound of the iron thickness

 x_Hybrid_cont= linprog(f,AAh,BBh,[],[],lb,ub);    
B_Hybrid_cont = A*x_Hybrid_cont + Bbare;   
ppm_Hybrid_cont = calcPPM(B_Hybrid_cont); 

x_round3 = calcRoundingoff(x_Hybrid_cont,ironThickness_min_new,N);
B_round3 = A*x_round3 + Bbare;       % shimmed field
ppm_round3 = calcPPM(B_round3);
% iron_piece_2d_round3 = reshape(x_round3,NZ,NP);
% figure(3); pcolor(iron_piece_2d_round3);
IronWeight_round3   = norm(x_round3,1)*s*pou;             % iron weight (kg)
 
harm_raw = Kharm * B_round3;
Hround3= field2ppm(harm_raw);
[Ann_r3,Bnn_r3] = sortHarm(Hround3,12,4);%n=12,m=4