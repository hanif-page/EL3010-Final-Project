% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : a1_record_speech.m
% Description : Record the clean speech sentence. Output: audios/01_clean.wav

clear; clc; close all;

fs = 16000;        % sampling rate (Hz)
duration = 13;     % recording length (s)

disp('Recording... say "Hi, perkenalkan, nama saya Muhammad Ammar Hanif NIM saya 13224087. Saya sangat menyukai mata kuliah pengolahan sinyal digital"');
rec = audiorecorder(fs, 16, 1);
recordblocking(rec, duration);
x = getaudiodata(rec);

x = x - mean(x);             % remove DC offset
x = 0.6 * x / max(abs(x));   % normalize, leave headroom for the noise

sound(x, fs);
audiowrite('../../audios/01_clean.wav', x, fs);