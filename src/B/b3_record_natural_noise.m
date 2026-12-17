% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : b3_record_natural_noise.m
% Description : Record speech together with natural noise (rain). Output: audios/06_noisy_natural_SNR0dB.wav

clear; clc; close all;

fs = 16000;        % sampling rate (Hz)
duration = 12;     % recording length (s)

disp('Recording... say say "Hi, perkenalkan, nama saya Muhammad Ammar Hanif NIM saya 13224087. Saya sangat menyukai mata kuliah pengolahan sinyal digital"');
rec = audiorecorder(fs, 16, 1);
recordblocking(rec, duration);
x = getaudiodata(rec);

x = x - mean(x);             % remove DC offset
x = 0.6 * x / max(abs(x));   % normalize, leave headroom for the noise

sound(x, fs);
audiowrite('../../audios/06_noisy_natural_SNR0dB.wav', x, fs);