# Frequency Shift Keying (FSK) Modulation and Demodulation

![Experiment](https://img.shields.io/badge/Experiment-07-blue)
![Modulation](https://img.shields.io/badge/Modulation-FSK-green)
![Tool](https://img.shields.io/badge/Simulation-Proteus-orange)

## 1. Aim

To study the generation and detection of a binary Frequency Shift Keying (BFSK) signal and observe how binary information is represented by switching the carrier between two frequencies.

## 2. Introduction

Frequency Shift Keying is a digital modulation technique in which the frequency of a carrier signal changes according to the digital input data. In Binary FSK, two distinct frequencies represent the two binary symbols.

- **Mark frequency (\(f_1\))** represents binary 1.
- **Space frequency (\(f_0\))** represents binary 0.

The carrier amplitude is ideally constant, while its frequency changes with the input data.

## 3. Mathematical Representation

For binary FSK:

\[
s(t)=
\begin{cases}
A_c\cos(2\pi f_1t), & \text{bit 1}\\
A_c\cos(2\pi f_0t), & \text{bit 0}
\end{cases}
\]

where:
- \(A_c\) = carrier amplitude
- \(f_1\) = mark frequency
- \(f_0\) = space frequency

The frequency separation is:

\[
\Delta f = |f_1-f_0|
\]

The exact frequency values and whether the implementation is phase-continuous depend on the modulator design and its settings.

## 4. Working Principle

**FSK Modulator**
1. A binary data signal is applied to the modulator.
2. The modulator selects one of two carrier frequencies based on the current bit.
3. For bit 1, the output uses the mark frequency.
4. For bit 0, the output uses the space frequency.
5. The resulting waveform carries the binary information in its frequency changes.

**FSK Demodulator**
1. The received FSK waveform is applied to a detector.
2. The detector determines which of the two frequency conditions is present.
3. A decision circuit maps the detected frequency to binary 1 or 0.
4. The recovered data is compared with the original message.

FSK can be detected using non-coherent methods such as frequency-selective filters or coherent methods using reference signals. Refer to the included demodulator circuit for the implementation used here.

## 5. Circuit and Simulation

### FSK Modulator Circuit

![FSK Modulator Circuit](images/FSK%20mod%20ckt.png)

**FSK modulation waveform**

![FSK Modulation](images/FSK%20modulation.png)

### FSK Demodulator Circuit

![FSK Demodulator Circuit](images/FSK%20demod%20ckt.png)

**FSK demodulation waveform**

![FSK Demodulation](images/FSK%20demodulation.png)

> The images are the experiment's available circuit and simulation records. Refer to them for exact connections and component/settings information.

## 6. Experimental Procedure

1. Identify the binary data input and the two frequency conditions in the modulator.
2. Configure the circuit according to the provided FSK modulator diagram.
3. Apply a binary message signal.
4. Observe the FSK output on the oscilloscope.
5. Check that one bit condition produces the mark frequency and the other produces the space frequency.
6. Apply the modulated signal to the demodulator.
7. Observe the detected binary output.
8. Compare the recovered bit sequence with the original input and record any errors or distortion.

## 7. Observations

Fill in the actual measured or simulated values.

| Parameter | Observation |
|---|---|
| Binary input pattern | [Record pattern] |
| Bit rate | [Record value] |
| Mark frequency (\(f_1\)) | [Record value] |
| Space frequency (\(f_0\)) | [Record value] |
| Carrier amplitude | [Record value] |
| Frequency separation (\(\Delta f\)) | [Calculate from measured values] |
| Demodulated output | [Record waveform] |
| Difference from input | [Record observation] |

## 8. Expected Result

The modulator generates a waveform that switches between two frequencies according to the binary data. The demodulator identifies the frequency corresponding to each bit and reconstructs the original binary sequence.

## 9. Advantages

- Less directly sensitive to amplitude variations than ASK when the receiver uses suitable limiting/detection.
- Can provide reliable digital communication in noisy amplitude environments.
- Constant-envelope forms are suitable for efficient nonlinear power amplifiers.

## 10. Limitations

- Generally requires more bandwidth than a comparable binary ASK or PSK scheme, depending on the design.
- Frequency discrimination and filtering add receiver complexity.
- Poor frequency separation or synchronization can increase detection errors.

## 11. Applications

- Digital radio communication
- Low-power telemetry and remote-control links
- Caller ID and legacy modem systems
- Wireless sensor and data transmission systems

## 12. Conclusion

Binary Frequency Shift Keying was studied by representing binary data with two distinct carrier frequencies. The demodulator detects the frequency changes and recovers the transmitted binary information.

## 13. Repository Contents

- \`README.md\` — theory, equations, procedure and experiment documentation.
- \`images/\` — FSK modulator/demodulator circuits and simulation waveforms.

---
**Course:** Communication Systems Laboratory (25EECP304)  
**Department:** Electronics and Communication Engineering  
**Academic Year:** 2026–27
