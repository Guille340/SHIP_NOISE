function [Ls_avg, Ls_std] = shipNoise_Randi(f, l, V)

% Parameters
V0 = 12; % average reference speed [kn]
l0 = 300; % average reference length [ft]

% Ls0 (source spectral density)
Ls0 = -10*log10(10.^(-1.06*log10(f) - 14.34) + 10.^(3.32*log10(f) - 21.425));
Ls0(f >= 500) = 173.2 - 18*log10(f(f >= 500));

% df
df = 22.3 - 9.77*log10(f);
df(f <= 28.4) = 8.1;
df(f > 191.6) = 0;

% dl
dl = l^1.15/3643;

% Mean
Ls_avg = Ls0 + 60*log10(V/V0) + 20*log10(l/l0) + df*dl + 3; 

% Standard deviation (unavailable)
Ls_std = nan(size(Ls_avg));

