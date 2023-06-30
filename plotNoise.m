% Input
l = 32; % vessel length [m]
V = 6.4; % vessel speed [kn]
vesselClass = 'fishing'; % vessel class
modelName = 'je'; % 'rd' = randi, 'wh' = Wales & Heitmeyer, 'je' = JOMOPANS-ECHO
fontSize = 15;
outDir = fullfile(pwd, 'Figures');
xlims = [20 10e3];

% Constants
M_TO_FT = 3.280839895;

% Make output directory
[~,~] = mkdir(outDir);

% Frequencies
f = 10.^((-30:30)/10)*1000; % TOB frequencies
[~, i1] = min(abs(f - xlims(1)));
[~, i2] = min(abs(f - xlims(2)));
f = f(i1:i2);

% Ship noise (PSD)
if strcmpi(modelName, 'rd') % Randi model
    [sl_avg, sl_std] = shipNoise_randi(f, l*M_TO_FT, V);

elseif strcmpi(modelName, 'wh') % Wales & Heitmeyer model (30 Hz to 1.2 kHz)
    [sl_avg, sl_std] = shipNoise_WalesHeitmeyer(f);

elseif strcmpi(modelName, 'je') % Jomopans-Echo model (10 Hz to 31.5 kHz)
    [sl_avg, sl_std] = shipNoise_JomopansEcho(f, l*M_TO_FT, V, vesselClass);
end

% Ship noise (TOB)
sl_avg = sl_avg(:) + 10*log10(0.231*f(:));
sl_top = sl_avg(:) + sl_std(:);
sl_bot = sl_avg(:) - sl_std(:);

% Ambient noise (PSD)
[nl_min, nl_max] = noise_Wenz(f);
nl_avg = (nl_min + nl_max)/2;
nl_std = (nl_max - nl_avg)/3;

% Ambient noise (TOB)
nl_avg = nl_avg(:) + 10*log10(0.231*f(:));
nl_top = nl_avg(:) + nl_std(:);
nl_bot = nl_avg(:) - nl_std(:);
nl_min = nl_min(:) + 10*log10(0.231*f(:));
nl_max = nl_max(:) + 10*log10(0.231*f(:));

% Title
sub_title = sprintf(['\\fontsize{%d}\\rmVessel class = %s, speed = '...
    '%0.1f kn, length = %0.0f m\n'], fontSize, vesselClass, V, l);

% Plot (SL)
hfig = figure;
hold on
h(2) = fill([f(:); flipud(f(:))], [sl_bot(:); flipud(sl_top(:))], 'b', ...
    'FaceColor', [0.2 0.2 0.2], 'FaceAlpha', 0.1, 'EdgeColor', 'none');
h(1) = plot(f, sl_avg, 'Color', [0.2 0.2 0.2], 'LineWidth', 2, ...
    'Marker', 'o', 'MarkerFaceColor',[0.2 0.2 0.2], 'MarkerSize', 3);
xlabel('Frequency [Hz]')
ylabel('Source Level [dB re 1\muPa m]')
set(gca, 'XScale', 'log')
grid on
box on
main_title = sprintf('\\fontsize{%d}Source Level in Third Octave Bands', ...
    fontSize + 1);
full_title = {main_title; sub_title};
title(full_title)
legend(h, {'SL (\mu)', 'SL (+/- \sigma)'}, 'Location', 'northeast')
xlim(xlims)
ylim([100 180])

% Set dimensions
set(gca, 'FontSize', fontSize)
pbaspect([1 1 1])
set(gcf, 'units', 'normalized', 'outerposition', [0 0.05 1 0.95])

% Save
figName = 'sl_spectrum';
figPath = fullfile(outDir, figName);
savefig(hfig, figPath, 'compact')
print(figPath, '-dpng', '-r300')
clear h

% Plot (NL)
hfig = figure;
hold on
h(3) = fill([f(:); flipud(f(:))], [nl_bot(:); flipud(nl_top(:))], 'b', ...
    'FaceColor', [0.2 0.2 0.2], 'FaceAlpha', 0.1, 'EdgeColor', 'none');
h(1) = plot(f, nl_avg, 'Color', [0.2 0.2 0.2], 'LineWidth', 2, 'Marker', 'o', ...
    'MarkerFaceColor', [0.2 0.2 0.2], 'MarkerSize', 3);
h(2) = plot(f, nl_min, 'k--', 'LineWidth', 1);
plot(f, nl_max, 'k--', 'LineWidth', 1)
xlabel('Frequency [Hz]')
ylabel('Noise Level [dB re 1\muPa]')
set(gca, 'XScale', 'log')
grid on
box on
full_title = sprintf(['\\fontsize{%d}Ambient Noise Level in Third ' ...
    'Octave Bands\n'], fontSize + 1);
title(full_title)
legend(h, {'NL (\mu)', 'NL (min, max)', 'NL (+/- \sigma)'}, 'Location', 'northeast')
xlim(xlims)
ylim([40 120])

% Set dimensions
set(gca, 'FontSize', fontSize)
pbaspect([1 1 1])
set(gcf, 'units', 'normalized', 'outerposition', [0 0.05 1 0.95])

% Save
figName = 'nl_spectrum';
figPath = fullfile(outDir, figName);
savefig(hfig, figPath, 'compact')
print(figPath, '-dpng', '-r300')
clear h

% Plot (SL & NL)
hfig = figure;
hold on
h(2) = fill([f(:); flipud(f(:))], [sl_bot(:); flipud(sl_top(:))], 'r', ...
    'FaceAlpha', 0.2, 'EdgeColor', 'none');
h(1) = plot(f, sl_avg, 'r', 'LineWidth', 2, 'Marker', 'o', ...
    'MarkerFaceColor','r', 'MarkerSize', 3);
h(4) = fill([f(:); flipud(f(:))], [nl_bot(:); flipud(nl_top(:))], 'b', ...
    'FaceAlpha', 0.2, 'EdgeColor', 'none');
h(3) = plot(f, nl_avg, 'b', 'LineWidth', 2, 'Marker', 'o', ...
    'MarkerFaceColor','b', 'MarkerSize', 3);
xlabel('Frequency [Hz]')
ylabel('Sound Level [dB re 1\muPa]')
set(gca, 'XScale', 'log')
grid on
box on
main_title = sprintf('\\fontsize{%d}Sound Level in Third Octave Bands', ...
    fontSize + 1);
full_title = {main_title; sub_title};
title(full_title)
legend(h, {'SL (\mu)', 'SL (+/- \sigma)', 'NL (\mu)', ...
    'NL (+/- \sigma)'}, 'Location', 'northeast')
xlim(xlims)
ylim([40 180])

% Set dimensions
set(gca, 'FontSize', fontSize)
pbaspect([1 1 1])
set(gcf, 'units', 'normalized', 'outerposition', [0 0.05 1 0.95])

% Save
figName = 'sl_nl_spectrum';
figPath = fullfile(outDir, figName);
savefig(hfig, figPath, 'compact')
print(figPath, '-dpng', '-r300')


