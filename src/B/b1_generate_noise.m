% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : b1_generate_noise.m
% Description : Generate white and pink noise with unit power. Input: 01_clean.wav, Output: data/noise.mat

clear; clc; close all;

[x, fs] = audioread('../../audios/01_clean.wav');
N = length(x);

rng(1);                      % same noise on every run
white = randn(N, 1);
pink  = pinknoise(N, 1);

white = white / sqrt(mean(white.^2));   % normalize to unit power
pink  = pink  / sqrt(mean(pink.^2));

subplot(2, 1, 1); spectrogram(white, hann(512), 256, 1024, fs, 'yaxis'); title('White noise');
subplot(2, 1, 2); spectrogram(pink,  hann(512), 256, 1024, fs, 'yaxis'); title('Pink noise');
saveas(gcf, '../../docs/figures/b1_white_vs_pink.png');

save('../../data/noise.mat', 'white', 'pink');