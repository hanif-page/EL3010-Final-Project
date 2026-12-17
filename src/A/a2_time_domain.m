% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : a2_time_domain.m
% Description : Time-domain plot of the clean speech. Input: 01_clean.wav

clear; clc; close all;

[x, fs] = audioread('../../audios/01_clean.wav');
t = (0:length(x)-1) / fs;

plot(t, x); grid on;
xlabel('Time (s)'); ylabel('Amplitude'); title('Clean speech');
saveas(gcf, '../../docs/figures/a2_time_domain.png');