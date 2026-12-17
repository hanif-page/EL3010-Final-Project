# EL3010 Tugas Besar | Peningkatan Kualitas Suara (Analisis Spektral + Filter Digital)

**Name:** Muhammad Ammar Hanif  

**NIM:** 13224087

![Clean Speech Signal in Frequency Domain](./docs/figures/a3_fft_spectrum.png)

![White Noise Signal in Time Domain](./docs/figures/d4_time_domain_white.png)

![Noisy White Noise and Filtered Comparison with Spectogram](./docs/figures/d1_compare_white.png)

## Structure
```
README.md
docs/      report PDF + figures/ 
audios/    the 7 deliverable .wav files
src/A..D/  self-contained MATLAB scripts
data/      intermediate files (band.mat, noise.mat, filter.mat) + 6 dB extras (not part of audios/)
```

## Audio Name Format
| File | Content |
|------|---------|
| `01_clean.wav` | clean speech |
| `02_noisy_white_SNR0dB.wav` | clean + white noise (program) |
| `03_noisy_color_SNR0dB.wav` | clean + color (pink) noise (program) |
| `04_enhanced_white_SNR0dB.wav` | filtered 02 |
| `05_enhanced_color_SNR0dB.wav` | filtered 03 |
| `06_noisy_natural_SNR0dB.wav` | speech recorded together with rain noise |
| `07_enhanced_natural_SNR0dB.wav` | filtered 06 |
