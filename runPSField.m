function  [ppm_continuous, x_continuous,B_continuous, Hcontinuous, ppm_round1,x_round1,B_round1,Hround1,ppm_round2,x_round2,B_round2,Hround2,IronWeight_continuous,IronWeight_round1,IronWeight_round2] = runPSField(ppmtarget, Hbare,M,A,Bbare,ironThickness_min_new,N,s,pou,R,MZ,MP,ironThickness_min,ironThickness_max,Kharm)
%==========================================================================
% Field-based passive shimming
%
% Returns:
%   Continuous solution
%   Standard-rounding solution
%   Volume-equivalent-rounding solution (fine rouding)
%==========================================================================     

%% Target homogeneity
 
mA   = mean(A);      % column means of A (1 x N)
B0   = Hbare(1);     % mean of the initial field (overwrites the nominal B0)
tol   = ppmtarget/1e6/2.;     % half of the peak-to-peak target
 
%**************************************************************************
%% Method 1:  field-approach
% Find continous LP solution before rounding off
AAf = [
      +A+(-1-tol)*mA;
      -A+(+1-tol)*mA];
BBf = [
      (+1+tol)*B0 - Bbare;
      (-1+tol)*B0 + Bbare];

f  = ones(N,1);                          % objective: minimise total iron thickness
lb = zeros(N,1);                         % lower bound of the iron thickness
ub = zeros(N,1) + ironThickness_max;     % upper bound of the iron thickness

%% Method 1a: continous solution
x_continuous  =  linprog(f,AAf,BBf,[],[],lb,ub);  % LP solution;                     % continuous solution (before rounding)
B_continuous  = A*x_continuous + Bbare;  % shimmed field of the continuous LP solution
ppm_continuous = calcPPM( B_continuous) ;
IronWeight_continuous = norm(x_continuous, 1)*s*pou;   % iron weight (kg)
harm_raw = Kharm * B_continuous;
Hcontinuous= field2ppm(harm_raw);

[Ann_c,Bnn_c] = sortHarm(Hcontinuous,12,4);%n=12,m=4
  

%% Method 1b: rounding off solution using a iron piece with 0.1mm thickness
x_round1 = calcRoundingoff(x_continuous,ironThickness_min,N);
B_round1 = A*x_round1 + Bbare;       % shimmed field
ppm_round1 = calcPPM(B_round1);
% iron_piece_2d_round1 = reshape(x_round1,NZ,NP);
% figure(1); pcolor(iron_piece_2d_round1);
IronWeight_round1   = norm(x_round1,1)*s*pou;             % iron weight (kg)
harm_raw = Kharm * B_round1;
Hround1= field2ppm(harm_raw);
[Ann_r1,Bnn_r1] = sortHarm(Hround1,12,4);%n=12,m=4

%% Method 1c: rounding off solution using a iron piece with 0.01mm thickness
x_round2 = calcRoundingoff(x_continuous,ironThickness_min_new,N);
B_round2 = A*x_round2 + Bbare;       % shimmed field
ppm_round2 = calcPPM(B_round2);
% iron_piece_2d_round2 = reshape(x_round2,NZ,NP);
% figure(2); pcolor(iron_piece_2d_round2);
IronWeight_round2   = norm(x_round2,1)*s*pou;             % iron weight (kg)
harm_raw = Kharm * B_round2;
Hround2= field2ppm(harm_raw);
[Ann_r2,Bnn_r2] = sortHarm(Hround2,12,4);%n=12,m=4