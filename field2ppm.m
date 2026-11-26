function harm = field2ppm(harmRaw)
% convert field to ppm

harm = harmRaw;

if abs(harmRaw(1)) > eps
    harm(2:end) = harmRaw(2:end)/harmRaw(1)*1e6;
end

end