function [Ls_avg, Ls_std] = shipNoise_JomopansEcho(f, l, V, vc)

    Properties = shipProperties(vc);
    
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

