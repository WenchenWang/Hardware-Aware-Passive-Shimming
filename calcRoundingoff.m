function x_r = calcRoundingoff(x,ironThickness_min,N)
%==========================================================================
% rounding off
%input: continous solution x
%          min thickness of iron piece
%output: rounded solution
%==========================================================================

    x_r = zeros(N,1);
    for n=1:N
        if(x(n) < 0)
            x_r(n,1) = -round(-x(n)/ironThickness_min)*ironThickness_min;
        else
            x_r(n,1) = round( x(n)/ironThickness_min)*ironThickness_min;
        end
    end
end