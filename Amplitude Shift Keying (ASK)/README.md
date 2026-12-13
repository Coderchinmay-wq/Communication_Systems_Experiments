# Amplitude Shift Keying (ASK) Modulation and Demodulation

![Experiment](https://img.shields.io/badge/Experiment-06-blue)
![Modulation](https://img.shields.io/badge/Modulation-ASK-green)
![Tool](https://img.shields.io/badge/Simulation-Proteus-orange)

## 1. Aim

To study the generation and detection of an Amplitude Shift Keying (ASK) signal and observe how binary information is represented by changing the amplitude of a carrier signal.

## 2. Introduction

Amplitude Shift Keying is a digital modulation technique in which the amplitude of a sinusoidal carrier is varied according to the binary input data. In binary ASK, two amplitude conditions represent the two binary symbols.

In the common On-Off Keying (OOK) form:
- Binary **1** is represented by a carrier with a specified non-zero amplitude.
- Binary **0** is represented by no carrier (zero amplitude).

Other ASK implementations may use two different non-zero amplitudes.

## 3. Mathematical Representation

Let:
- $A_c$ = carrier amplitude
- $f_c$ = carrier frequency
- $m(t)$ = binary message signal, taking values $0$ or $1$

For ideal OOK:

```math
s(t) = A_c m(t)\cos(2\pi f_c t)
```

Therefore:

```math
s(t) = \begin{cases} A_c\cos(2\pi f_c t), & \text{bit 1} \\ 0, & \text{bit 0} \end{cases}
```

The carrier frequency remains constant; the transmitted amplitude changes with the data.

## 4. Block-Level Operation

**Transmitter**
1. A binary data signal is generated.
2. A carrier signal is generated.
3. The data controls the carrier amplitude through the ASK modulator.
4. The resulting ASK waveform is transmitted.

**Receiver**
1. The received ASK waveform is applied to a detector.
2. The detector extracts the amplitude/envelope information.
3. A filtering and decision stage recovers the binary data.
4. The recovered bit stream is compared with the transmitted data.

A simple envelope detector is commonly used for OOK/ASK, while coherent detection uses a synchronized carrier reference. The exact detector implementation depends on the circuit used.

## 5. Circuit and Simulation

### ASK Modulator Circuit

![ASK Modulator Circuit](images/ASK%20mod%20ckt.png)

**ASK modulation waveform**

![ASK Modulation](images/ASK%20modulation.png)

### ASK Demodulator Circuit

![ASK Demodulator Circuit](images/ASK%20demod%20ckt.png)

**ASK demodulation waveform**

![ASK Demodulation](images/ASK%20demodulation.png)

> Use the circuit diagrams in this folder for the exact component values, connections and instrument settings used in the experiment.

## 6. Experimental Procedure

1. Identify the message/data input and carrier input of the modulator.
2. Configure the circuit according to the provided ASK modulator diagram.
3. Apply a binary message signal and a higher-frequency carrier signal.
4. Observe both input signals and the ASK output on the oscilloscope.
5. Verify that the carrier amplitude follows the binary data.
6. Apply the ASK signal to the demodulator.
7. Observe the detected output and compare it with the original binary message.
8. Record the carrier frequency, message frequency, amplitudes and recovered waveform.

## 7. Observations

Enter the measured values from the actual simulation or laboratory setup.

| Parameter | Observation |
|---|---|
| Binary input pattern | [Record pattern] |
| Message bit rate | [Record value] |
| Carrier frequency | [Record value] |
| Carrier amplitude | [Record value] |
| ASK output for bit 1 | [Record amplitude / waveform] |
| ASK output for bit 0 | [Record amplitude / waveform] |
| Demodulated output | [Record waveform] |
| Difference from input | [Record observation] |

## 8. Expected Result

The modulator produces an output whose carrier amplitude changes according to the binary input. The demodulator detects these amplitude changes and reconstructs a binary waveform corresponding to the transmitted data.

## 9. Advantages

- Simple modulation and demodulation concepts.
- Relatively straightforward transmitter implementation.
- Suitable for low-complexity, low-data-rate applications.

## 10. Limitations

- ASK is sensitive to amplitude noise and fading.
- Changes in channel gain can affect detection.
- OOK may be less power-efficient than some alternative schemes for a given error performance.

## 11. Applications

- Optical communication using intensity modulation
- Simple radio-frequency identification systems
- Remote control and low-data-rate wireless links
- Short-range digital communication systems

## 12. Conclusion

Amplitude Shift Keying was studied by generating a carrier whose amplitude is controlled by binary data. The received ASK waveform was demodulated to recover the transmitted binary information. The experiment demonstrates digital data transmission through amplitude variations of a carrier.

## 13. Repository Contents

- \`README.md\` — theory, equations, procedure and experiment documentation.
- \`images/\` — ASK modulator/demodulator circuits and simulation waveforms.

---
**Course:** Communication Systems Laboratory (25EECP304)  
**Department:** Electronics and Communication Engineering  
**Academic Year:** 2026–27
