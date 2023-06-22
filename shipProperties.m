function Properties = shipProperties(vesselClass)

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