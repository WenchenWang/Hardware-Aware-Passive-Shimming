function [Ann,Bnn] = sortHarm(H,n,m)
 
%==========================================================================
% Extract harmonic coefficients up to specified order
%
% Inputs:
%   harm
%   n-nMax
%   m-mMax
%
% Outputs:
%   Ann
%   Bnn
%==========================================================================

 

Ann = zeros(n+1,m+1);
Bnn = zeros(n,m);

Ann(1,1) = H(1);

number = [];

for i = 1:n

    if i <= m

        for j = 0:i

            if j==0

                idx = i^2 + 1;

                Ann(i+1,1) = H(idx);

            else

                idx = i^2 + 2*j;

                Ann(i+1,j+1) = H(idx);
                Bnn(i,j)     = H(idx+1);

            end

        end

        number = i^2 + 2*i + 1;

    else

        for j = 0:m

            if j==0

                idx = number + (2*m+1)*(i-m) - 2*m;

                Ann(i+1,1) = H(idx);

            else

                idx = number + (2*m+1)*(i-m) ...
                    -(2*m+1) + 2*j;

                Ann(i+1,j+1) = H(idx);
                Bnn(i,j)     = H(idx+1);

            end

        end

    end

end

end