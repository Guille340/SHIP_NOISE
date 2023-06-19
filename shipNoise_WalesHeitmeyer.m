function [Ls_avg, Ls_std] = shipNoise_WalesHeitmeyer(f)

% Mean
Ls_avg = 230 - 10*log10(f.^3.594) + 10*log10((1 + (f/340).^2).^0.917);
isLowFreq = f < 30;
iFirstBand = find(~isLowFreq, 1, 'first');
Ls_avg(isLowFreq) = Ls_avg(iFirstBand);

% Standard deviation
iFreq1 = f < 150;
iFreq2 = f >= 150 & f < 400;
iFreq3 = f >= 400;
Ls_std(iFreq1) = 5.3;
Ls_std(iFreq2) = 5.3 - 0.0088*(f(iFreq2) - 150);
Ls_std(iFreq3) = 3.1;

