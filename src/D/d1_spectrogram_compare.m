% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : d1_spectrogram_compare.m
% Description : Compare spectrograms of noisy vs enhanced speech. Input: noisy/enhanced wav files

clear; clc; close all;

load('../../data/filter.mat');
names = {'white', 'color', 'natural'};
noisy = {'02_noisy_white', '03_noisy_color', '06_noisy_natural'};
enh   = {'04_enhanced_white', '05_enhanced_color', '07_enhanced_natural'};

for k = 1:3
    [x, fs] = audioread(['../../audios/' noisy{k} '_SNR0dB.wav']);
    y = audioread(['../../audios/' enh{k} '_SNR0dB.wav']);

    figure;
    subplot(2, 1, 1); spectrogram(x, hann(512), 256, 1024, fs, 'yaxis');
    title(['Noisy - ' names{k}]);
    scale = caxis;                          % same color scale for both
    yline(flow/1000, 'w--'); yline(fhigh/1000, 'w--');

    subplot(2, 1, 2); spectrogram(y, hann(512), 256, 1024, fs, 'yaxis');
    title(['Enhanced - ' names{k}]);
    caxis(scale);
    yline(flow/1000, 'w--'); yline(fhigh/1000, 'w--');

    saveas(gcf, ['../../docs/figures/d1_compare_' names{k} '.png']);
end