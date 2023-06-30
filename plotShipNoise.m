% Input
f = 10.^((-20:10)/10)*1000; % TOB from 10 Hz to 10 kHz
l = 268 * meterToFoot; % vessel length [ft]
V = 15; % vessel speed [kn]
vesselClass = 'cruise'; % vessel class

% Constants
meterToFoot = 3.280839895;

% Randi model
[Ls_avg_rd, Ls_std_rd] = shipNoise_randi(f, l, V);
Ls_avg_rd = Ls_avg_rd(:) + 10*log10(0.231*f(:)); % integrate over TOB
Ls_top_rd = Ls_avg_rd(:) + Ls_std_rd(:);
Ls_bot_rd = Ls_avg_rd(:) - Ls_std_rd(:);

% Wales & Heitmeyer model (30 Hz to 1.2 kHz)
[Ls_avg_wh, Ls_std_wh] = shipNoise_WalesHeitmeyer(f);
Ls_avg_wh = Ls_avg_wh(:) + 10*log10(0.231*f(:)); % integrate over TOB
Ls_top_wh = Ls_avg_wh(:) + Ls_std_wh(:);
Ls_bot_wh = Ls_avg_wh(:) - Ls_std_wh(:);

% Jomopans-Echo model (10 Hz to 31.5 kHz)
[Ls_avg_je, Ls_std_je] = shipNoise_JomopansEcho(f, l, V, vesselClass);
Ls_avg_je = Ls_avg_je(:) + 10*log10(0.231*f(:)); % integrate over TOB
Ls_top_je = Ls_avg_je(:) + Ls_std_je(:);
Ls_bot_je = Ls_avg_je(:) - Ls_std_je(:);

% Plot
figure
hold on
fill([f(:); flipud(f(:))], [Ls_bot_rd(:); flipud(Ls_top_rd(:))], 'r', ...
    'FaceAlpha', 0.2, 'EdgeColor', 'none')
h(1) = plot(f, Ls_avg_rd, 'r', 'LineWidth', 1.5);
fill([f(:); flipud(f(:))], [Ls_bot_wh(:); flipud(Ls_top_wh(:))], ...
    'g', 'FaceAlpha', 0.2, 'EdgeColor', 'none')
h(2) = plot(f, Ls_avg_wh(:), 'g', 'LineWidth', 1.5);
fill([f(:); flipud(f(:))], [Ls_bot_je(:); flipud(Ls_top_je(:))], ...
    'b', 'FaceAlpha', 0.2, 'EdgeColor', 'none')
h(3) = plot(f, Ls_avg_je(:), 'b', 'LineWidth', 1.5);
set(gca,'XScale','log')
grid on
box on
xlabel('Frequency [Hz]')
ylabel('Source Level [dB re 1\muPa]')
title(sprintf('Source Level per Third-Octave Band \\rm(%s)\n', vesselClass))
legend(h, {'RANDI', 'Wales & Heitmeyer', 'JOMOPANS-ECHO'})






