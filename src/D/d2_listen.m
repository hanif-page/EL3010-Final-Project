% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : d2_listen.m
% Description : Play the 7 deliverables for the subjective quality assessment. Input: audios/*.wav

clear; clc; close all;

% play the 7 deliverables one by one, write your impressions in the report
files = {'01_clean', ...
         '02_noisy_white_SNR0dB', '04_enhanced_white_SNR0dB', ...
         '03_noisy_color_SNR0dB', '05_enhanced_color_SNR0dB', ...
         '06_noisy_natural_SNR0dB', '07_enhanced_natural_SNR0dB'};

for k = 1:length(files)
    [x, fs] = audioread(['../../audios/' files{k} '.wav']);
    disp(files{k});
    soundsc(x, fs);
    pause(length(x)/fs + 1);
end