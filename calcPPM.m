function ppmv = calcPPM(B)
%==========================================================================
% Calculate peak-to-peak field homogeneity (ppm)
%
% Input:
%   B   - Magnetic field map
%
% Output:
%   ppm - Peak-to-peak homogeneity
%==========================================================================

    dB = (max(B)-min(B));
    Bm = mean(B);
    ppmv = dB/Bm*1e6; 
end
                              