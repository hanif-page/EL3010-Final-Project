% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : d4_time_domain_natural.m
% Description : Time-domain plot of noisy vs enhanced natural (rain) noise speech. Input: 06_, 07_ wav files

clear; clc; close all;

[x, fs] = audioread('../../audios/06_noisy_natural_SNR0dB.wav');
[y, ~]  = audioread('../../audios/07_enhanced_natural_SNR0dB.wav');
t = (0:length(x)-1) / fs;

subplot(2, 1, 1);
plot(t, x); grid on;
xlabel('Time (s)'); ylabel('Amplitude'); title('Noisy speech - natural noise (rain)');

subplot(2, 1, 2);
plot(t, y); grid on;
xlabel('Time (s)'); ylabel('Amplitude'); title('Enhanced speech - natural noise (rain)');

saveas(gcf, '../../docs/figures/d4_time_domain_natural.png');
