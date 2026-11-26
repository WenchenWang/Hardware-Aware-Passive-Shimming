function VolumeEquivalentShimDesign(shimLen, shimWid,tMin,tFine)
%% ==========================================================
% Optimal Rectangular Hole Design for Equivalent Shim Volume
%
% Purpose
% -------
% Determine the dimensions (x,y) of a rectangular cut-out (hole)
% in a shim plate such that the remaining volume of a thicker shim
% is identical to the volume of a thinner solid shim.
%
% Problem Definition
% ------------------
% Original shim dimensions:
%       shimLen × shimWid
%
% Thin shim volume:
%
%       V1 = shimArea * thickness2
%
% Thick shim with rectangular hole:
%
%       V2 = (shimArea - x*y) * thickness1
%
% The goal is to find x and y such that:
%
%       V1 = V2
%
% while ensuring:
%
%   1. The hole remains completely inside the shim plate.
%   2. A minimum wall thickness is preserved on all sides
%      for manufacturing and structural integrity.
%   3. The volume mismatch |V1 - V2| is minimized.
%   4. The remaining wall thicknesses are as balanced as
%      possible in the x- and y-directions.
%
% Search Parameters
% -----------------
% Hole dimensions are evaluated using a user-defined
% dimensional resolution (e.g. 0.01 mm).
%
% Outputs
% -------
%   bestX       : optimal hole length (mm)
%   bestY       : optimal hole width (mm)
%   holeArea    : hole area (mm^2)
%   wallX       : remaining wall thickness in x direction (mm)
%   wallY       : remaining wall thickness in y direction (mm)
%
% Visualization
% -------------
% Generates:
%   Figure 1 - Shim geometry with centered rectangular hole

%
% Example
% -------
% For:
%       shimLen    = 10 mm
%       shimWid    = 20 mm
%       thickness1 = 0.10 mm
%       thickness2 = 0.01 mm
%
% the target hole area is:
%
%       holeArea = shimArea*(1-thickness2/thickness1)
%                = 180 mm^2
%
% and the optimal dimensions are determined automatically
% subject to the minimum-wall-thickness constraint.
%% ==========================================================
 

%% Shim dimensions

shimLen = shimLen*1000;      % m-->mm
shimWid = shimWid*1000;      % m-->mm

%% Thicknesses

thickness1 = tMin*1000;    % m-->mm
thickness2 = tFine*1000;   % m-->mm

%% Search settings

resolution = 0.01;   % mm
minWall    = 0.10;   % mm

%% Target hole area

shimArea   = shimLen * shimWid;
targetArea = shimArea * (1-thickness2/thickness1);
fprintf('Evalualte the volume-equivalent design for the thin shim piece (rounding to better solution),\n');
fprintf('Target hole area = %.6f mm^2\n',targetArea);

%% Feasibility check

maxX = shimLen - 2*minWall;
maxY = shimWid - 2*minWall;

if maxX*maxY < targetArea
    error('No feasible solution. Reduce minWall.');
end

%% Search

bestCost = inf;

for x = minWall:resolution:maxX

    y = targetArea/x;

    % hole must fit
    if y > maxY
        continue
    end

    marginX = (shimLen-x)/2;
    marginY = (shimWid-y)/2;

    areaError = abs(x*y-targetArea);

    balanceError = abs(marginX-marginY);

    % prioritize exact area, then balanced walls
    cost = areaError*1000 + balanceError;

    if cost < bestCost

        bestCost = cost;

        bestX = x;
        bestY = y;

        bestMarginX = marginX;
        bestMarginY = marginY;

    end

end

%% Volume verification

holeArea = bestX*bestY;

volume1 = shimArea*thickness2;
volume2 = (shimArea-holeArea)*thickness1;

%% Results

fprintf('\n===== BEST SOLUTION =====\n');

fprintf('x = %.2f mm\n',bestX);
fprintf('y = %.2f mm\n',bestY);

fprintf('\nHole Area = %.6f mm^2\n',holeArea);

fprintf('\nWall thicknesses:\n');
fprintf('X wall = %.4f mm\n',bestMarginX);
fprintf('Y wall = %.4f mm\n',bestMarginY);

fprintf('\nVolume verification:\n');
fprintf('Volume1 = %.8f mm^3\n',volume1);
fprintf('Volume2 = %.8f mm^3\n',volume2);
fprintf('Difference = %.3e mm^3\n',abs(volume1-volume2));
fprintf('Thus, the thin shim piece (0.01mm) can be approximated by the thick one (0.1mm)\n' );

%% Plot shim geometry
figure(1)

rectangle( ...
    'Position',[0 0 shimLen shimWid], ...
    'FaceColor',[0.85 0.85 0.85], ...
    'LineWidth',2);

hold on

rectangle( ...
    'Position',[(shimLen-bestX)/2 ...
                (shimWid-bestY)/2 ...
                bestX ...
                bestY], ...
    'FaceColor',[1 1 1], ...
    'EdgeColor','r', ...
    'LineWidth',2);

axis equal
grid on

xlim([-0.5 shimLen+0.5]);
ylim([-0.5 shimWid+0.5]);

xlabel('mm')
ylabel('mm')

title(sprintf('Hollow Shim Piece Structure: Hole %.2f mm x %.2f mm',bestX,bestY));