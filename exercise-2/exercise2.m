clear; close all; clc;

fs = 200;
T = 1;
t = 0:1/fs:T-1/fs;
x = 0.8*sin(2*pi*15*t) + 0.4*sin(2*pi*40*t);

figure('Name', 'Time-Domain Signal');
plot(t, x, 'LineWidth', 1.2);
title('Two-Frequency Time-Domain Signal');
xlabel('Time (s)');
ylabel('Amplitude');
xlim([0 0.25]);
grid on;
scriptFolder = fileparts(mfilename('fullpath'));
print(fullfile(scriptFolder, 'time-domain-signal.png'), '-dpng', '-r300');

N = length(x);
Y = fft(x);
P2 = abs(Y/N);
P1 = P2(1:N/2+1);
P1(2:end-1) = 2*P1(2:end-1);
f = fs*(0:N/2)/N;

figure('Name', 'Single-Sided Amplitude Spectrum');
plot(f, P1, 'LineWidth', 1.2);
title('Single-Sided Amplitude Spectrum');
xlabel('Frequency (Hz)');
ylabel('Amplitude');
xlim([0 100]);
grid on;

fprintf('Number of samples N = %d\n', N);
fprintf('Frequency-bin spacing = fs/N = %.2f Hz\n', fs/N);

[peakValues, peakIndices] = findpeaks(P1, 'SortStr', 'descend', 'NPeaks', 2);
for i = 1:length(peakIndices)
    fprintf('Peak %d: %.2f Hz, amplitude %.4f\n', i, f(peakIndices(i)), peakValues(i));
end

scriptFolder = fileparts(mfilename('fullpath'));
print(fullfile(scriptFolder, 'two-frequency-spectrum.png'), '-dpng', '-r300');
