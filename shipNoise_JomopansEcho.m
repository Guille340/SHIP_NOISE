function [Ls_avg, Ls_std] = shipNoise_JomopansEcho(f, l, V, vc)

    Properties = vesselProperties(vc);
    
    % Parameters
    fref = 1; % reference frequency [Hz]
    Vref = 1; % reference speed [kn]
    Vc = Properties.speed_kn;
    l0 = 300; % average reference length [ft]
    K = 191;
    f1 = 480*Vref/Vc;
    if strcmpi(vc, 'cruise'), D = 4; else, D = 3; end
    
    % Source spectral density (base)
    Ls0 = K - 20*log10(f1) - 10*log10((1 - f/(fref*f1)).^2 + D^2);
    
    % Source Spectral density (low frequency)
    cargo = {'container', 'carrier', 'bulker', 'tanker'};
    if any(strcmpi(vc, cargo)) % cargo ship
        % Parameters
        K_lf = 208;
        f1_lf = 600*Vref/Vc;
        D_lf = 0.8; 
        if any(strcmpi(vc, {'carrier', 'tanker'})), D_lf = 1; end
    
        % Source spectral density
        isLowFreq = f < 100;
        Ls0(isLowFreq) = K_lf - 40*log10(f1_lf) ...
            + 10*log10(f(isLowFreq)/fref) ...
            - 10*log10((1 - (f(isLowFreq)/(fref*f1_lf)).^2).^2 + D_lf^2);
    end

    % Mean
    Ls_avg = Ls0 + 60*log10(V/Vc) + 20*log10(l/l0);

    % Standard deviation
    Ls_std = 6 * ones(size(Ls_avg));
end

function Properties = vesselProperties(vesselClass)

    if strcmpi(vesselClass, 'fishing')
    
        Properties.aisIds = 30;
        Properties.speed_kn = 6.4;
        Properties.length_m = 32;
        Properties.numSamples = 21;
        Properties.numVessels = 10;
    
    elseif strcmpi(vesselClass, 'tug')
    
        Properties.aisIds = [31 32 52];
        Properties.speed_kn = 3.7;
        Properties.length_m = 28;
        Properties.numSamples = 173;
        Properties.numVessels = 67;
    
    elseif strcmpi(vesselClass, 'naval')
    
        Properties.aisIds = 35;
        Properties.speed_kn = 11.1;
        Properties.length_m = 79;
        Properties.numSamples = 19;
        Properties.numVessels = 9;
    
    elseif strcmpi(vesselClass, 'recreational')
    
        Properties.aisIds = [36 37];
        Properties.speed_kn = 10.6;
        Properties.length_m = 45;
        Properties.numSamples = 15;
        Properties.numVessels = 7;
    
    elseif strcmpi(vesselClass, 'research')
    
        Properties.aisIds = [51 53 55];
        Properties.speed_kn = 8;
        Properties.length_m = 58;
        Properties.numSamples = 2;
        Properties.numVessels = 2;
    
    elseif strcmpi(vesselClass, 'cruise') % length > 100 m
    
        Properties.aisIds = 60:69;
        Properties.speed_kn = 17.1;
        Properties.length_m = 268;
        Properties.numSamples = 54;
        Properties.numVessels = 23;
    
    elseif strcmpi(vesselClass, 'passenger') % length <= 100 m
    
        Properties.aisIds = 60:69;
        Properties.speed_kn = 9.7;
        Properties.length_m = 52;
        Properties.numSamples = 6;
        Properties.numVessels = 2;
    
    elseif strcmpi(vesselClass, 'bulker')
    
        Properties.aisIds = [70 75:79];
        Properties.speed_kn = 13.9;
        Properties.length_m = 211;
        Properties.numSamples = 850;
        Properties.numVessels = 360;
    
    elseif strcmpi(vesselClass, 'container')
    
        Properties.aisIds = 70:79;
        Properties.speed_kn = 18;
        Properties.length_m = 294;
        Properties.numSamples = 440;
        Properties.numVessels = 195;
    
    elseif strcmpi(vesselClass, 'carrier')
    
        Properties.aisIds = NaN;
        Properties.speed_kn = 15.8;
        Properties.length_m = 194;
        Properties.numSamples = 141;
        Properties.numVessels = 65;
    
    elseif strcmpi(vesselClass, 'tanker')
    
        Properties.aisIds = 80:89;
        Properties.speed_kn = 12.4;
        Properties.length_m = 186;
        Properties.numSamples = 129;
        Properties.numVessels = 53;
    
    elseif strcmpi(vesselClass, 'dredger')
    
        Properties.aisIds = 33;
        Properties.speed_kn = 9.5;
        Properties.length_m = 128;
        Properties.numSamples = 52;
        Properties.numVessels = 7;
    
    elseif strcmpi(vesselClass, 'other')
    
        Properties.aisIds = NaN;
        Properties.speed_kn = 7.4;
        Properties.length_m = 81;
        Properties.numSamples = 12;
        Properties.numVessels = 6;
    end

end