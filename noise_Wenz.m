function [NL_min, NL_max] = noise_Wenz(f)
%% Vessel source level model: RANDI
% 
% Inputs:
% f - frequencies, Hz
% Outputs:
% NL_min, NL_max - min and max noise power spectral density, dB re 1uPa/Hz
% 
% Estimated from a graph of the Wenz curves downloaded from the internet. 
% This should be improved!
%
% Alan Hunter, June 2023

%f_Wenz = [1 10 100 1000 10000];
%NL_Wenz_min = [90 60 40 26 20];
%NL_Wenz_max = [140 118 88 80 60];

logfmin = [
    0.0087
    0.2857
    0.7186
    0.9957
    1.4719
    2.0000
    2.4935
    2.9957
    4.0087];
nmin = [
    88.9109
    79.8020
    67.5248
    60.3960
    48.9109
    38.6139
    31.4851
    26.5347
    19.2079];

logfmax = [
    0.0087
    0.6320
    0.9957
    1.3333
    1.7143
    2.0000
    2.6147
    2.9091
    2.9957
    3.6450
    4.0000];
nmax = [
  139.0099
  120.0000
  109.1089
   99.8020
   92.0792
   88.1188
   81.9802
   79.4059
   78.4158
   67.5248
   61.1881];

% Interpolate in log
NL_min = interp1(logfmin,nmin,log10(f));
NL_max = interp1(logfmax,nmax,log10(f));
