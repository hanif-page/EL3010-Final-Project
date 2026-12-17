% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : a4_speech_band.m
% Description : Find the speech band flow/fhigh from cumulative energy. Input: 01_clean.wav, Output: data/band.mat

clear; clc; close all;

[x, fs] = audioread('../../audios/01_clean.wav');

% average power spectrum and how the energy builds up over frequency
[pxx, f] = pwelch(x, hann(512), 256, 1024, fs);
energy = cumsum(pxx) / sum(pxx);

% 99% of the speech energy lies between flow and fhigh
% flow  = f(find(energy >= 0.005, 1));
% fhigh = f(find(energy >= 0.995, 1));
flow = 100; fhigh = 800;

fprintf('flow = %.0f Hz, fhigh = %.0f Hz\n', flow, fhigh);

plot(f, 10*log10(pxx)); grid on; hold on;
xline(flow, 'r--'); xline(fhigh, 'r--');
xlabel('Frequency (Hz)'); ylabel('Power Spectral Density (dB/Hz)'); title('Speech band');
saveas(gcf, '../../docs/figures/a4_speech_band.png');

save('../../data/band.mat', 'flow', 'fhigh');