function [time,sr] = depthtotime(depth,agemodel)
%DEPTHTOTIME Piecewise-linear depth-to-age mapping.
%   AGEMODEL columns 1:2 are paired depth and age; later columns (such as
%   pick IDs) are ignored. Output ages follow the input sample order.
%   SR is the signed depth/age slope between consecutive depth-sorted
%   anchors. Outside the anchors, extend the nearest interval.
%   A single anchor shifts the input on a 1:1 scale and returns no rate.
%   Linda Hinnov (2006); Mingsong Li (2014).

if ~isnumeric(depth) || ~isreal(depth) || ~(isvector(depth) || isempty(depth)) || ...
        any(~isfinite(depth(:)))
    error('Acycle:DepthToTime:InvalidDepth','Data depths must be a finite real vector.');
end
if ~isnumeric(agemodel) || ~ismatrix(agemodel) || isempty(agemodel) || size(agemodel,2) < 2
    error('Acycle:DepthToTime:InvalidModel','The age model must contain depth and age columns.');
end
anchors = agemodel(:,1:2);
if ~isreal(anchors) || any(~isfinite(anchors(:)))
    error('Acycle:DepthToTime:InvalidAnchor','Age-model depths and ages must be finite real numbers.');
end
anchors = unique(sortrows(double(anchors),1),'rows','stable');
d = anchors(:,1);
t = anchors(:,2);
m = numel(d);
if m == 1
    time = double(depth) + (t-d);
    sr = [];
    if any(~isfinite(time(:)))
        error('Acycle:DepthToTime:InvalidTime','Depth-to-age mapping produced a nonfinite age.');
    end
    return
end
depth = double(depth(:));

dz = diff(d);
dt = diff(t);
if any(dz == 0)
    error('Acycle:DepthToTime:ConflictingDepths','An anchor depth has more than one age.');
end
if any(dt == 0) || ~(all(dt > 0) || all(dt < 0))
    error('Acycle:DepthToTime:NonmonotonicAges', ...
        'Anchor ages must strictly increase or strictly decrease with depth.');
end
sr = (dz./dt).';
if any(~isfinite(sr) | sr == 0)
    error('Acycle:DepthToTime:InvalidRate','An anchor interval has an unresolvable depth/age slope.');
end

time = zeros(size(depth));
for j = 1:m-1
    in = depth >= d(j) & depth <= d(j+1);
    time(in) = t(j) + (depth(in)-d(j))/sr(j);
end
left = depth <= d(1);
right = depth >= d(end);
time(left) = t(1) + (depth(left)-d(1))/sr(1);
time(right) = t(end-1) + (depth(right)-d(end-1))/sr(end);
if any(~isfinite(time))
    error('Acycle:DepthToTime:InvalidTime','Depth-to-age mapping produced a nonfinite age.');
end
