% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : c2_apply_filter.m
% Description : Filter all noisy signals with filter(). Input: noisy wav files + filter.mat, Output: 04_, 05_, 07_ wav files

clear; clc; close all;

load('../../data/filter.mat');   % b, a

% noisy file -> enhanced file
files = {'../../audios/02_noisy_white_SNR0dB.wav',   '../../audios/04_enhanced_white_SNR0dB.wav'
         '../../audios/03_noisy_color_SNR0dB.wav',   '../../audios/05_enhanced_color_SNR0dB.wav'
         '../../audios/06_noisy_natural_SNR0dB.wav', '../../audios/07_enhanced_natural_SNR0dB.wav'
         '../../data/02_noisy_white_SNR6dB.wav',     '../../data/04_enhanced_white_SNR6dB.wav'
         '../../data/03_noisy_color_SNR6dB.wav',     '../../data/05_enhanced_color_SNR6dB.wav'};

for k = 1:size(files, 1)
    [x, fs] = audioread(files{k, 1});
    y = filter(b, a, x);
    audiowrite(files{k, 2}, y, fs);
end