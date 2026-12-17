% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : c1_design_filter.m
% Description : Design the Butterworth bandpass filter and plot its response. Input: data/band.mat, Output: data/filter.mat

clear; clc; close all;

load('../../data/band.mat');     % flow, fhigh from a4_speech_band.m
fs = 16000;
N = 4;                           % lowpass prototype order -> bandpass order 2N

[b, a] = butter(N, [flow fhigh] / (fs/2), 'bandpass');

freqz(b, a, 4096, fs);           % magnitude and phase
saveas(gcf, '../../docs/figures/c1_freqz.png');

% effect of the order (with N = n = 1, 2, 3)
figure; hold on; grid on;
for n = 1:4
    [bn, an] = butter(n, [flow fhigh] / (fs/2), 'bandpass');
    [h, f] = freqz(bn, an, 4096, fs);
    plot(f, 20*log10(abs(h)));
end
ylim([-80 5]); xlabel('Frequency (Hz)'); ylabel('Magnitude (dB)');
legend('N = 1', 'N = 2', 'N = 3', 'N = 4');
saveas(gcf, '../../docs/figures/c1_order_comparison.png');

save('../../data/filter.mat', 'b', 'a', 'flow', 'fhigh');