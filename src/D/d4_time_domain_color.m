% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : d4_time_domain_color.m
% Description : Time-domain plot of noisy vs enhanced pink (color) noise speech. Input: 03_, 05_ wav files

clear; clc; close all;

[x, fs] = audioread('../../audios/03_noisy_color_SNR0dB.wav');
[y, ~]  = audioread('../../audios/05_enhanced_color_SNR0dB.wav');
t = (0:length(x)-1) / fs;

subplot(2, 1, 1);
plot(t, x); grid on;
xlabel('Time (s)'); ylabel('Amplitude'); title('Noisy speech - pink noise (0 dB)');

subplot(2, 1, 2);
plot(t, y); grid on;
xlabel('Time (s)'); ylabel('Amplitude'); title('Enhanced speech - pink noise (0 dB)');

saveas(gcf, '../../docs/figures/d4_time_domain_color.png');
