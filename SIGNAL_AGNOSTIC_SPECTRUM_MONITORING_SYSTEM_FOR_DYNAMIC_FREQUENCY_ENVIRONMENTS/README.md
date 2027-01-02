# Signal-Agnostic Spectrum Monitoring System for Dynamic Frequency Environments

![Experiment](https://img.shields.io/badge/Experiment-11A-blue)
![Domain](https://img.shields.io/badge/Domain-Digital%20Signal%20Processing-green)
![Platform](https://img.shields.io/badge/Platform-MATLAB-orange)

## 1. Aim

To design and evaluate a MATLAB-based spectrum monitoring system that detects signal activity within a specified frequency band without requiring the detection stage to know the transmitted carrier frequencies in advance.

## 2. Objectives

- Generate multiple digital transmissions at different carrier frequencies.
- Combine the transmissions with background Gaussian noise.
- Analyse the received signal in the time and frequency domains.
- Estimate the noise floor adaptively using a moving median.
- Detect active frequency regions using a threshold above the estimated noise floor.
- Examine dynamic signal activity using a spectrogram.
- Evaluate detection probability, false-alarm probability, detection latency and frequency resolution.

## 3. Project Overview

A spectrum monitoring receiver observes a frequency band and attempts to identify portions of the spectrum containing transmissions. In a signal-agnostic or blind detection approach, the detection algorithm does not rely on prior knowledge of the exact carrier frequencies used to generate the test signals.

This MATLAB experiment generates test transmissions, adds noise, estimates the power spectral density (PSD), estimates the noise floor and identifies frequency regions whose measured power exceeds an adaptive threshold.

**Important distinction:** The signal-generation section uses known test parameters to create the simulated transmissions. The initial blind detection stage does not use those carrier values to locate the active bands. The later probability-of-detection evaluation uses expected test frequencies to score whether the generated transmissions were detected.

## 4. Simulation Configuration

The main script defines the following simulation settings:

| Parameter | Value in code |
|---|---:|
| Sampling frequency \(F_s\) | 500 kHz |
| Simulation duration \(T\) | 0.1 s |
| Monitoring band | 50–100 kHz |
| Test carrier frequencies | 60, 75 and 90 kHz |
| Test symbol rates | 2, 2.5 and 3 ksymbols/s |
| Test signal amplitudes | 0.8, 0.6 and 0.7 |
| Initial signal-to-noise ratio | 5 dB |
| Detection threshold offset | 6 dB above estimated noise floor |
| Welch window length | 4096 samples |
| Welch overlap | 2048 samples |
| Welch FFT length | 8192 |

These are simulation parameters in the MATLAB file, not measured RF hardware specifications.

## 5. System Processing Stages

### Stage 1 – Simulation Setup

The script defines the sampling frequency, duration, time vector and monitoring frequency range. These values determine the discrete-time simulation and the frequency region to be analysed.

### Stage 2 – Test Signal Generation

Three random BPSK data streams are generated. Each binary sequence is mapped to polar symbols:

\[
a_n=2b_n-1
\]

where \(b_n\in\{0,1\}\) and \(a_n\in\{-1,+1\}\).

The symbol sequences are represented using rectangular baseband pulses and modulated onto separate cosine carriers. The resulting transmissions are added to form a composite received signal.

Gaussian noise is added to the composite signal to model a noisy observation environment.

### Stage 3 – Spectrum and Noise-Floor Estimation

The script first plots the received signal in the time domain and its initial frequency spectrum.

It then estimates the power spectral density using Welch's method. The monitoring band is selected and a moving median is applied to the PSD in decibels to estimate the local noise floor.

The detection threshold is defined as:

\[
P_{\mathrm{threshold}}(f)=P_{\mathrm{noise}}(f)+6\text{ dB}
\]

where \(P_{\mathrm{noise}}(f)\) is the estimated noise floor.

### Stage 4 – Blind Spectrum Activity Detection

A frequency bin is marked active when its measured PSD exceeds the adaptive threshold:

\[
\text{Activity}(f)=
\begin{cases}
1,&P_{\mathrm{PSD}}(f)>P_{\mathrm{threshold}}(f)\\
0,&\text{otherwise}
\end{cases}
\]

The code fills short gaps between neighbouring active bins, groups contiguous active bins into frequency regions and removes regions shorter than the configured minimum bin count.

For each detected region, the program calculates:

- Start frequency
- End frequency
- Centre frequency
- Detected bandwidth

### Stage 5 – Dynamic Spectrum Monitoring

The later section generates transmissions that are active over different time intervals. It adds noise and uses a spectrogram to show how activity changes with time and frequency.

A spectrogram provides a time-frequency representation of the received signal, allowing frequency occupancy to be examined as transmissions start and stop.

### Stage 6 – Performance Evaluation

The script evaluates several performance measures:

- **Probability of detection (\(P_d\)):** fraction of trials in which the expected test transmissions are detected.
- **Probability of false alarm (\(P_{fa}\)):** fraction of noise-only trials in which activity is incorrectly declared.
- **Detection latency:** estimated time between the assumed signal start and the first detected spectrogram frame.
- **Frequency resolution:** calculated from sampling frequency and FFT size.

The frequency resolution calculation is:

\[
\Delta f_{\mathrm{bin}}=\frac{F_s}{N_{\mathrm{FFT}}}
\]

For the configured \(F_s=500\text{ kHz}\) and \(N_{\mathrm{FFT}}=8192\), the nominal FFT-bin spacing is approximately 61.04 Hz.

## 6. Software Requirements

- MATLAB
- Signal Processing Toolbox functions used by the script, including \`pwelch\`, \`hann\` and \`spectrogram\`
- A computer capable of running the simulation and plotting the results

## 7. How to Run

1. Clone or download this repository.
2. Open MATLAB.
3. Navigate to the experiment folder.
4. Open \`code.m\`.
5. Ensure the required Signal Processing Toolbox functions are available.
6. Run the script.
7. Observe the generated time-domain, spectrum, noise-floor, detection and spectrogram figures.
8. Read the command-window detection table and performance results.
9. Save the generated figures and numerical results when preparing the experiment report.

The script clears the MATLAB workspace and closes existing figures at the beginning. Save any unrelated work before running it.

## 8. Expected Outputs

The script is designed to generate:

1. Received signal in the time domain.
2. Initial received-signal frequency spectrum.
3. Adaptive noise-floor estimate and detection threshold.
4. Blind spectrum activity detection plot with detected band boundaries.
5. Dynamic spectrum spectrogram.
6. Probability of detection versus SNR plot.
7. Probability of false alarm versus SNR plot.
8. Detection-latency output in the command window.
9. Frequency-resolution output in the command window.

The exact numerical detections and performance curves depend on the random data and noise generated during each run.

## 9. Observation Table

Record the outputs from the actual MATLAB execution.

| Measurement | Observed value |
|---|---|
| Monitoring frequency range | 50–100 kHz |
| Number of detected regions | ___ |
| Detected start frequencies | ___ |
| Detected end frequencies | ___ |
| Detected centre frequencies | ___ |
| Detected bandwidths | ___ |
| Detection latency | ___ |
| Frequency-bin spacing | Approximately 61.04 Hz |
| \(P_d\) at selected SNR | ___ |
| \(P_{fa}\) at selected SNR | ___ |

## 10. Interpretation and Limitations

- The moving-median noise-floor estimator adapts to changes in the measured spectrum, but strong or closely spaced signals can influence the local estimate.
- The fixed 6 dB threshold offset is a design choice in this simulation; it is not universally optimal.
- The gap-filling and minimum-bin settings affect which frequency regions are grouped and retained.
- The detection-latency calculation uses a simplified threshold based on the simulated spectrogram and should not be treated as a general real-time receiver latency measurement.
- The \(P_d\) and \(P_{fa}\) results depend on the implemented trial definitions and noise-generation procedure. They should be interpreted as simulation metrics, not field-test performance.
- The script is a simulation study. It does not by itself implement a calibrated RF receiver or demonstrate live spectrum monitoring.

## 11. Applications

- Cognitive radio research
- Dynamic spectrum access studies
- Spectrum occupancy analysis
- Wireless interference monitoring
- Research on blind signal detection
- Simulation and evaluation of spectrum sensing algorithms

## 12. Conclusion

A MATLAB-based signal-agnostic spectrum monitoring simulation was developed. The script generates multiple BPSK test transmissions, adds Gaussian noise, estimates the power spectrum and adaptive noise floor, and identifies active frequency regions using threshold-based detection. Dynamic occupancy and selected detection-performance metrics are also evaluated.

## 13. Repository Contents

- \`code.m\` — MATLAB implementation of signal generation, PSD estimation, adaptive thresholding, blind detection and performance evaluation.
- \`SIGNAL AGNOSTIC SPECTRUM MONITORING images.pdf\` — supplied experiment images and visual records.
- \`README.md\` — experiment documentation.

---
**Domain:** Digital Communication and Signal Processing  
**Platform:** MATLAB
