function exportPS(PPMresults,Bresults,HARMresults,Xresults,MZ,MP,NZ,NP)
%==========================================================================
% Export passive-shimming results
%
% Inputs:
%   ppmResults
%   fieldResults
%   harmResults
%   shimResults
%==========================================================================

ppm_bare  = PPMresults(1);
ppm_continuous = PPMresults(2);
ppm_round1= PPMresults(3);
ppm_round2= PPMresults(4);
ppm_round3= PPMresults(5);

Bbare = Bresults(:,1);
B_round1 = Bresults(:,2);
B_round2 = Bresults(:,3);
B_round3= Bresults(:,4);

Hbare = HARMresults(:,1);
Hround1 = HARMresults(:,2);
Hround2 = HARMresults(:,3);
Hround3 = HARMresults(:,4);

x_continuous = Xresults(:,1);
x_round1 = Xresults(:,2);
x_round2 = Xresults(:,3);
x_round3 = Xresults(:,4);



%**************************************************************************
%% Summary : ppm
fprintf('Initial Field (ppm): %.3f\n', ppm_bare);
fprintf('Field approach, Continuous solution (ppm): %.3f\n', ppm_continuous);
fprintf('Field approach, Roundingoff with 0.1mm Iron Piece (ppm): %.3f\n', ppm_round1);
fprintf('Field approach, Roundingoff with 0.01mm Iron Piece (ppm): %.3f\n', ppm_round2);
fprintf('Field-Harmonic approach, Roundingoff with 0.01mm Iron Piece (ppm): %.3f\n', ppm_round3);
%% plot fields 
figure(10); 
sgtitle('Magnetic Field Distribution Comparison');
 

subplot(2,2,1); imagesc(reshape(Bbare,[MZ, MP]));colorbar;
title('Bare Magnet');

subplot(2,2,2); imagesc(reshape(B_round1,[MZ, MP]));colorbar;
title('Field approach, Rounded to 0.1 mm');

subplot(2,2,3); imagesc(reshape(B_round2,[MZ, MP]));colorbar;
title('Field approach, Rounded to 0.01 mm');

subplot(2,2,4);
imagesc(reshape(B_round3,[MZ, MP]));colorbar;
title('Field-Harmonic approach, Rounded to 0.01 mm');
colormap jet;

%% plot shims 
figure(20); clf;

subplot(2,2,1);
imagesc(reshape(x_continuous,[NZ, NP]));
title('Field approach, Continuous'); colorbar;

subplot(2,2,2);
imagesc(reshape(x_round1,[NZ, NP]));
title('Field approach, Rounded to 0.1 mm'); colorbar;

subplot(2,2,3);
imagesc(reshape(x_round2,[NZ, NP]));
title('Field approach, Rounded to 0.01 mm'); colorbar;

subplot(2,2,4);
imagesc(reshape(x_round3,[NZ, NP]));
title('Field-Harmonic approach, Rounded to 0.01 mm'); colorbar;

colormap jet;
sgtitle('Shim Thickness Distributions');

%% Plot harmonics results
figure(100);
h1 = plot(Hbare(2:end),'b-o'); hold on;
h2 = plot(Hround1(2:end),'g-+');
h3 = plot(Hround2(2:end),'k-x');
h4 = plot(Hround3(2:end),'r-*');

legend([h1,h2,h3,h4], ...
    {'Field approach, Continuous solution', ...
     'Field approach, Rounded to 0.1 mm', ...
     'Field approach, Rounded to 0.01 mm', ...
     'Field-Harmonic approach, Rounded to 0.01 mm'}, ...
    'Location','best');
sgtitle('Spherical Harmonics (before and after PS)');