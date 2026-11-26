
function Sfield = genSfield(R,n_th,n_ph,Rshim,Nz,Nphi,zLength,Msaturation,width,height)
%==========================================================================
% Generate field sensitivity matrix
%
% Output:
%   Sfield(:,i)
%       Field perturbation produced by a unit-thickness shim piece
%       located at pocket i.
%==========================================================================


%% ==========================================================
% DSV SURFACE SAMPLING (Uniform-area sphere sampling)
%% ==========================================================
% Uniform-area sampling
z_vec     = linspace(-1+1/n_th, 1-1/n_th, n_th);
theta_vec = acos(z_vec);
 
phi_vec = (0:n_ph-1)/n_ph * 2*pi;

[PHI,THETA] = meshgrid(phi_vec,theta_vec);

Theta = THETA(:);
Phi   = PHI(:);

X = R*sin(Theta).*cos(Phi);
Y = R*sin(Theta).*sin(Phi);
Z = R*cos(Theta);

N_points = numel(X);

%% ==========================================================
% SHIM TRAY GEOMETRY
%% ==========================================================

z1 =-zLength/2;
z2 = zLength/2;
 
z_trays = linspace(z1,z2,Nz);

phi_vals = (0:Nphi-1)/Nphi * 2*pi;

N_elements = Nz*Nphi;

tray_pos = zeros(N_elements,3);

k = 1;

for iz = 1:Nz
    for ip = 1:Nphi

        phi = phi_vals(ip);

        tray_pos(k,1) = Rshim*cos(phi);
        tray_pos(k,2) = Rshim*sin(phi);
        tray_pos(k,3) = z_trays(iz);

        k = k + 1;

    end
end

%% ==========================================================
% SENSITIVITY MATRIX
% Bz per meter magnet thickness
%% ==========================================================

mu0 = 4*pi*1e-7;

% mu0*M = 2 T
Ms = Msaturation/mu0;

% pocket dimensions
 
A_pocket = width*height;

Sfield = zeros(N_points,N_elements);

for j = 1:N_elements

    xs = tray_pos(j,1);
    ys = tray_pos(j,2);
    zs = tray_pos(j,3);

    dx = X - xs;
    dy = Y - ys;
    dz = Z - zs;

    r2 = dx.^2 + dy.^2 + dz.^2;
    r  = sqrt(r2);

    % avoid singularity
    r(r<1e-12) = 1e-12;

    % Bz from z-directed dipole
    geom = (3*dz.^2 - r2)./r.^5;

    % Tesla per metre thickness
    Sfield(:,j) = (mu0/(4*pi)) * Ms * A_pocket .* geom;

end

 

 
 
