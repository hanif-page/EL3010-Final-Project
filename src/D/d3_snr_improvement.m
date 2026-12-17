% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : d3_snr_improvement.m
% Description : SNR improvement from speech and pause segments. Input: noisy/enhanced wav files

clear; clc; close all;

% noisy file, enhanced file, file used to find where the speech is
files = {'../../audios/02_noisy_white_SNR0dB.wav',   '../../audios/04_enhanced_white_SNR0dB.wav',   '../../audios/01_clean.wav'
         '../../audios/03_noisy_color_SNR0dB.wav',   '../../audios/05_enhanced_color_SNR0dB.wav',   '../../audios/01_clean.wav'
         '../../audios/06_noisy_natural_SNR0dB.wav', '../../audios/07_enhanced_natural_SNR0dB.wav', '../../audios/06_noisy_natural_SNR0dB.wav'
         '../../data/02_noisy_white_SNR6dB.wav',     '../../data/04_enhanced_white_SNR6dB.wav',     '../../audios/01_clean.wav'
         '../../data/03_noisy_color_SNR6dB.wav',     '../../data/05_enhanced_color_SNR6dB.wav',     '../../audios/01_clean.wav'};

for k = 1:size(files, 1)
    [noisy, fs] = audioread(files{k, 1});
    enhanced = audioread(files{k, 2});
    ref = audioread(files{k, 3});

    % cut into 20 ms frames, frames well above the quietest ones = speech
    len = 0.02 * fs;
    nF = floor(length(ref) / len);
    e = 10*log10(mean(reshape(ref(1:nF*len), len, nF).^2));
    sorted = sort(e);
    speech = e > sorted(ceil(0.1*nF)) + 6;

    snr_noisy    = frameSNR(noisy,    speech, len);
    snr_enhanced = frameSNR(enhanced, speech, len);
    [~, name] = fileparts(files{k, 1});
    fprintf('%s: noisy %.1f dB, enhanced %.1f dB, improvement %.1f dB\n', ...
        name, snr_noisy, snr_enhanced, snr_enhanced - snr_noisy);
end

% power in the pauses = noise only, power while talking = speech + noise
function s = frameSNR(x, speech, len)
    p = mean(reshape(x(1:length(speech)*len), len, length(speech)).^2);
    Pn = mean(p(~speech));
    Pa = mean(p(speech));
    s = 10*log10((Pa - Pn) / Pn);
end