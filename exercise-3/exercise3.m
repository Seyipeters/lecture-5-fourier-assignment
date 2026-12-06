clear; close all; clc;

fs = 200;
d = 4;
f2 = 13.2 + 0.17*d;

T1 = 1;
t1 = 0:1/fs:T1-1/fs;
x1 = 0.8*sin(2*pi*15*t1) + 0.4*sin(2*pi*f2*t1);

T4 = 4;
t4 = 0:1/fs:T4-1/fs;
x4 = 0.8*sin(2*pi*15*t4) + 0.4*sin(2*pi*f2*t4);

N1 = length(x1);
P1_1 = abs(fft(x1)/N1);
P1_1 = P1_1(1:N1/2+1);
P1_1(2:end-1) = 2*P1_1(2:end-1);
f1 = fs*(0:N1/2)/N1;

N4 = length(x4);
P1_4 = abs(fft(x4)/N4);
P1_4 = P1_4(1:N4/2+1);
P1_4(2:end-1) = 2*P1_4(2:end-1);
f4 = fs*(0:N4/2)/N4;

Npad = 4*N1;
P1_pad = abs(fft(x1, Npad)/N1);
P1_pad = P1_pad(1:Npad/2+1);
P1_pad(2:end-1) = 2*P1_pad(2:end-1);
fpad = fs*(0:Npad/2)/Npad;

figure('Name', 'Spectral Leakage Comparison', 'Position', [100 100 900 800]);

subplot(3,1,1);
plot(f1, P1_1, 'LineWidth', 1.2);
title(sprintf('One-second recording: d = %d, f2 = %.2f Hz', d, f2));
xlabel('Frequency (Hz)'); ylabel('Amplitude'); xlim([10 18]); grid on;

subplot(3,1,2);
plot(f4, P1_4, 'LineWidth', 1.2);
title('Four-second recording');
xlabel('Frequency (Hz)'); ylabel('Amplitude'); xlim([10 18]); grid on;

subplot(3,1,3);
plot(fpad, P1_pad, 'LineWidth', 1.2);
title('One-second recording with 4x zero-padding');
xlabel('Frequency (Hz)'); ylabel('Amplitude'); xlim([10 18]); grid on;

scriptFolder = fileparts(mfilename('fullpath'));
print(fullfile(scriptFolder, 'leakage-comparison.png'), '-dpng', '-r300');

fprintf('d = %d, f2 = %.2f Hz\n', d, f2);
fprintf('One-second bin spacing = %.2f Hz\n', fs/N1);
fprintf('Four-second bin spacing = %.2f Hz\n', fs/N4);
fprintf('Zero-padded spacing = %.2f Hz\n', fs/Npad);
