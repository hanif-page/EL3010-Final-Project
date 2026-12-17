% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : a4_spectrogram.m
% Description : Spectrogram (window from 50 Hz, 50% overlap) and window length/type study. Input: 01_clean.wav

clear; clc; close all;

[x, fs] = audioread('../../audios/01_clean.wav');

% window must hold at least one period of the lowest frequency (50 Hz)
L = 2^nextpow2(fs / 50);      % 320 samples -> 512

% main spectrogram: Hann windowing technique, 50% overlap
spectrogram(x, hann(L), L/2, 2*L, fs, 'yaxis');
title(sprintf('Spectrogram, Hann window, L = %d', L));
saveas(gcf, '../../docs/figures/a4_spectrogram.png');

% try other window lengths (top row) and window types (bottom row)
figure;
lengths = [128 512 2048];
for k = 1:3
    subplot(2, 3, k);
    spectrogram(x, hann(lengths(k)), lengths(k)/2, 2*lengths(k), fs, 'yaxis');
    title(sprintf('Hann, L = %d', lengths(k)));
end
types = {@hann, @hamming, @rectwin};
for k = 1:3
    subplot(2, 3, k+3);
    spectrogram(x, types{k}(L), L/2, 2*L, fs, 'yaxis');
    title(sprintf('%s, L = %d', func2str(types{k}), L));
end
saveas(gcf, '../../docs/figures/a4_window_study.png');