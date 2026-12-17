% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : b2_mix_noise.m
% Description : Mix clean speech with white/pink noise at SNR 0 and 6 dB. Input: 01_clean.wav, noise.mat, Output: 02_ and 03_ wav files

clear; clc; close all;

[x, fs] = audioread('../../audios/01_clean.wav');
load('../../data/noise.mat');            % white, pink (unit power)

Ps = mean(x.^2);                         % speech power

for snr = [0 6]
    % noise has power 1, so this gain gives SNR = 10*log10(Ps / Pn)
    gain = sqrt(Ps / 10^(snr/10));
    noisy_white = x + gain * white;
    noisy_pink  = x + gain * pink;

    folder = '../../audios/';                  % 0 dB = part of the deliverables
    if snr ~= 0, folder = '../../data/'; end   % 6 dB = extra, not submitted
    audiowrite([folder '02_noisy_white_SNR' num2str(snr) 'dB.wav'], noisy_white, fs);
    audiowrite([folder '03_noisy_color_SNR' num2str(snr) 'dB.wav'], noisy_pink,  fs);
end

% plots of the 0 dB case (the variables hold the 6 dB case after the loop)
gain = sqrt(Ps);
subplot(2, 1, 1); spectrogram(x + gain*white, hann(512), 256, 1024, fs, 'yaxis'); title('Speech + white noise, 0 dB');
subplot(2, 1, 2); spectrogram(x + gain*pink,  hann(512), 256, 1024, fs, 'yaxis'); title('Speech + pink noise, 0 dB');
saveas(gcf, '../../docs/figures/b2_noisy_spectrograms.png');