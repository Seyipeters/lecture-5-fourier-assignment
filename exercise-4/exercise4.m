clear; close all; clc;

x = [1 1 1 1];
n = 0:length(x)-1;

w = linspace(-pi, pi, 1000);
X = x * exp(-1j * (n.' * w));

X4 = fft(x, 4);
X64 = fft(x, 64);
wdft4 = fftshift((-pi): (2*pi/4):(pi-(2*pi/4)));
wdft64 = fftshift((-pi): (2*pi/64):(pi-(2*pi/64)));

figure('Name', 'DTFT and DFT Comparison', 'Position', [100 100 900 800]);

subplot(3,1,1);
plot(w, abs(X), 'LineWidth', 1.5);
title('DTFT Magnitude'); xlabel('Angular frequency (rad/sample)'); ylabel('Magnitude'); grid on;

subplot(3,1,2);
stem(wdft4, abs(fftshift(X4)), 'filled', 'LineWidth', 1.2);
title('4-Point DFT Magnitude'); xlabel('Angular frequency (rad/sample)'); ylabel('Magnitude'); grid on;
xlim([-pi pi]);

subplot(3,1,3);
plot(wdft64, abs(fftshift(X64)), 'o-', 'LineWidth', 1.2, 'MarkerSize', 3);
title('64-Point DFT Magnitude'); xlabel('Angular frequency (rad/sample)'); ylabel('Magnitude'); grid on;
xlim([-pi pi]);

scriptFolder = fileparts(mfilename('fullpath'));
print(fullfile(scriptFolder, 'dtft-dft-comparison.png'), '-dpng', '-r300');
