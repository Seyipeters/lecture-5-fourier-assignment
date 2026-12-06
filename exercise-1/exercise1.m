clear; close all; clc;

T = 2;
t = linspace(-T/2, T/2, 4000);
highestHarmonics = [1, 3, 9, 25];

figure('Name', 'Square-Wave Harmonic Comparison', 'Position', [100 100 900 700]);

for i = 1:length(highestHarmonics)
    H = highestHarmonics(i);
    x = zeros(size(t));

    for k = 1:2:H
        x = x + (4/pi) * sin(2*pi*k*t) / k;
    end

    subplot(2, 2, i);
    plot(t, x, 'LineWidth', 1.2);
    title(sprintf('Odd harmonics through H = %d', H));
    xlabel('Time (s)');
    ylabel('Amplitude');
    ylim([-1.5 1.5]);
    grid on;
end

scriptFolder = fileparts(mfilename('fullpath'));
print(fullfile(scriptFolder, 'square-wave-comparison.png'), '-dpng', '-r300');
