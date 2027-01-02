# Frequency Modulation and Demodulation

![Experiment](https://img.shields.io/badge/Experiment-03-blue)
![Topic](https://img.shields.io/badge/Topic-Analog%20Communication-green)
![IC](https://img.shields.io/badge/Modulator-IC%208038-orange)

## 1. Aim

To generate a Frequency Modulated (FM) signal, study its frequency variation with the message signal, measure frequency deviation and modulation index, and observe the demodulated output.

## 2. Objectives

- Understand the principle of frequency modulation.
- Generate an FM signal using the IC 8038-based arrangement described in the laboratory notes.
- Observe the message, carrier and FM waveforms.
- Determine the maximum and minimum instantaneous frequencies.
- Calculate frequency deviation, modulation index and bandwidth.
- Study FM demodulation and compare the recovered message with the input.

## 3. Theory

Frequency Modulation is an angle-modulation technique in which the instantaneous frequency of a carrier varies according to the instantaneous amplitude of the message signal. Ideally, the carrier amplitude remains constant.

For a sinusoidal message:

\[
m(t)=A_m\cos(2\pi f_m t)
\]

the FM signal can be represented as:

\[
s(t)=A_c\cos\left(2\pi f_c t+\beta\sin(2\pi f_m t)\right)
\]

where:
- \(A_c\) is the carrier amplitude.
- \(f_c\) is the unmodulated carrier frequency.
- \(f_m\) is the message frequency.
- \(\beta\) is the FM modulation index.

The instantaneous frequency changes around the carrier frequency. Larger message amplitude produces greater frequency deviation when the modulator sensitivity is fixed.

## 4. Important FM Parameters

### 4.1 Frequency Deviation

Peak frequency deviation is the maximum departure of the instantaneous frequency from the unmodulated carrier frequency:

\[
\Delta f = f_{\max}-f_c = f_c-f_{\min}
\]

For a symmetric single-tone FM signal:

\[
\Delta f=\frac{f_{\max}-f_{\min}}{2}
\]

Do not confuse the full frequency swing \(f_{\max}-f_{\min}\) with the peak deviation \(\Delta f\).

### 4.2 Modulation Index

\[
\beta=\frac{\Delta f}{f_m}
\]

### 4.3 Frequency Sensitivity

For a linear frequency modulator:

\[
\Delta f=K_f A_m
\]

Therefore:

\[
K_f=\frac{\Delta f}{A_m}
\]

where \(K_f\) is frequency sensitivity, usually expressed in Hz/V when \(A_m\) is in volts.

### 4.4 Bandwidth – Carson's Rule

For a single-tone FM signal, the approximate transmission bandwidth is:

\[
BW\approx2(\Delta f+f_m)
\]

This is Carson's rule. It is an estimate of the significant occupied bandwidth, not an exact spectral boundary.

## 5. Modulation and Demodulation

### FM Modulator

The laboratory notes identify an IC 8038-based FM generation arrangement. The message signal controls the oscillator frequency, causing the instantaneous carrier frequency to vary while its amplitude remains approximately constant.

### FM Demodulator

The demodulator converts frequency variations into a voltage that follows the original message. The exact detector topology and component connections should be taken from the circuit image in this repository.

## 6. Circuit and Experimental Record

![FM modulator and demodulator circuit](images/frequency%20modulation%20and%20demodulation.jpg)

The image above is the currently available combined circuit/experiment record. Refer to it for the actual implementation. The repository's image folder currently contains this one image.

## 7. Components and Equipment

The existing experiment notes list:

| Component / Equipment | Recorded specification |
|---|---|
| Waveform generator | IC 8038 |
| DC power supply | ±12 V |
| Resistors | 100 kΩ, 82 kΩ, 10 kΩ, 1 kΩ |
| Capacitors | 0.1 µF, 100 pF, 1 µF |
| Diode | OA79 |
| CRO / DSO | Oscilloscope |
| Function generator | Laboratory function generator |
| Centre-tapped transformer | 10.7 MHz (as recorded; verify suitability and actual use against the lab circuit) |
| Breadboard | For hardware implementation |

The list is transcribed from the existing notes. Verify every value and component against the circuit actually assembled before using it as a build specification.

## 8. Experimental Procedure

1. Assemble the modulator according to the laboratory circuit diagram.
2. Check the supply connections and component orientation.
3. Apply the required message signal to the modulator.
4. Observe the unmodulated carrier and record its frequency and amplitude.
5. Enable the message input and observe the FM waveform.
6. Measure the maximum and minimum instantaneous frequencies from the waveform.
7. Determine the carrier frequency and calculate the peak frequency deviation.
8. Calculate the FM modulation index and approximate bandwidth.
9. Apply the FM signal to the demodulator.
10. Observe the recovered output and compare it with the original message.
11. Record the measured values and any visible distortion.

## 9. Observation Tables

### Input Signals

| Parameter | Measured value |
|---|---|
| Message amplitude \(A_m\) | ___ V |
| Message frequency \(f_m\) | ___ Hz |
| Carrier amplitude \(A_c\) | ___ V |
| Unmodulated carrier frequency \(f_c\) | ___ Hz |

### FM Measurements

| Parameter | Measured / calculated value |
|---|---:|
| Maximum frequency \(f_{\max}\) | ___ Hz |
| Minimum frequency \(f_{\min}\) | ___ Hz |
| Carrier frequency \(f_c\) | ___ Hz |
| Peak frequency deviation \(\Delta f\) | ___ Hz |
| Modulation index \(\beta\) | ___ |
| Frequency sensitivity \(K_f\) | ___ Hz/V |
| Approximate bandwidth | ___ Hz |

Use the symmetric-deviation relationship only when the measured FM waveform supports it. The earlier numerical entries in the repository do not consistently agree with the stated equations, so they should be re-measured rather than copied as verified results.

## 10. Expected Waveforms

- **Message signal:** low-frequency information waveform.
- **Carrier signal:** sinusoidal signal at the unmodulated carrier frequency.
- **FM signal:** approximately constant amplitude with cycle spacing that changes according to the message.
- **Demodulated signal:** recovered waveform that follows the original message.

## 11. Applications

- VHF FM radio broadcasting
- Two-way radio communication
- Wireless audio transmission
- Telemetry and remote-control systems
- Analog communication links

## 12. Advantages and Limitations

**Advantages**
- Less sensitive to amplitude noise than conventional AM when suitable limiting and detection are used.
- Constant-envelope FM can support efficient nonlinear power amplification.
- Provides good audio quality in appropriately designed broadcast systems.

**Limitations**
- Requires more bandwidth than some amplitude-modulation schemes.
- FM generation and detection can require more complex circuits.
- Frequency deviation and receiver bandwidth must be selected appropriately.

## 13. Conclusion

Frequency modulation and demodulation were studied. The carrier frequency varies in accordance with the message amplitude while the carrier amplitude remains approximately constant. Frequency deviation and modulation index can be determined from measured waveform parameters, and the demodulator recovers the original message.

## 14. Repository Contents

- \`images/\` — available FM circuit/experiment image.
- \`modulator.log\` — existing simulation log.
- \`readme.md\` — experiment documentation.

---
**Course:** Communication Systems Laboratory  
**Department:** Electronics and Communication Engineering
