% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : d4_time_domain_white.m
% Description : Time-domain plot of noisy vs enhanced white noise speech. Input: 02_, 04_ wav files

clear; clc; close all;

[x, fs] = audioread('../../audios/02_noisy_white_SNR0dB.wav');
[y, ~]  = audioread('../../audios/04_enhanced_white_SNR0dB.wav');
t = (0:length(x)-1) / fs;

subplot(2, 1, 1);
plot(t, x); grid on;
xlabel('Time (s)'); ylabel('Amplitude'); title('Noisy speech - white noise (0 dB)');

subplot(2, 1, 2);
plot(t, y); grid on;
xlabel('Time (s)'); ylabel('Amplitude'); title('Enhanced speech - white noise (0 dB)');

saveas(gcf, '../../docs/figures/d4_time_domain_white.png');
