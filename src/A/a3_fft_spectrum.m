% Name        : Muhammad Ammar Hanif
% NIM         : 13224087
% File        : a3_fft_spectrum.m
% Description : FFT magnitude spectrum (dB), 0 Hz centered with fftshift. Input: 01_clean.wav

clear; clc; close all;

[x, fs] = audioread('../../audios/01_clean.wav');
N = length(x);

X = fftshift(fft(x)) / N;                  % put 0 Hz in the middle
f = (-floor(N/2) : ceil(N/2)-1) * fs / N;  % frequency axis: -fs/2 ... +fs/2

plot(f, 20*log10(abs(X) + eps)); grid on;
xlabel('Frequency (Hz)'); ylabel('Magnitude (dB)'); title('Spectrum of clean speech');
saveas(gcf, '../../docs/figures/a3_fft_spectrum.png');