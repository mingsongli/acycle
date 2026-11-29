function [p,w,taperCount] = acycleMtmSpectrum(x,nw,nfft,singleTaperAtNwOne)
%ACYCLEMTMSPECTRUM Estimate an MTM spectrum on PMTM's angular-frequency grid.
% Ordinary Spectral Analysis opts into a single DPSS at NW=1.

if nargin < 4
    singleTaperAtNwOne = false;
end
if nw == 1 && singleTaperAtNwOne
    % Adaptive PMTM requires at least two tapers. With just the first
    % DPSS, the estimate is its tapered periodogram (no adaptive average).
    taper = dpss(numel(x),nw,1);
    [p,w] = periodogram(x,taper,nfft);
    taperCount = 1;
else
    if nw == 1
        [p,w] = pmtm(x,nw,nfft,'DropLastTaper',false);
    else
        [p,w] = pmtm(x,nw,nfft);
    end
    taperCount = acycleMtmTaperCount(nw);
end
end
