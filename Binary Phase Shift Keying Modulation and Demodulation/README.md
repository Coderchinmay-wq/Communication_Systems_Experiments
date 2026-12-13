# Binary Phase Shift Keying (BPSK) Modulation and Demodulation

![Experiment](https://img.shields.io/badge/Experiment-08-blue)
![Modulation](https://img.shields.io/badge/Modulation-BPSK-green)
![Tool](https://img.shields.io/badge/Simulation-Proteus-orange)

## 1. Aim

To study Binary Phase Shift Keying (BPSK), generate a BPSK signal from a binary data sequence, and recover the transmitted data using a demodulator.

## 2. Introduction

Binary Phase Shift Keying is a digital modulation technique in which the phase of a sinusoidal carrier is changed according to the binary input. The two binary symbols are represented by two carrier phases separated by 180° (or \(\pi\) radians).

In a common convention:
- Binary **1** is represented by a carrier with phase \(0^\circ\).
- Binary **0** is represented by a carrier with phase \(180^\circ\).

The assignment of 0° and 180° to the bit values may be reversed by a particular implementation. The essential feature is the 180° phase difference.

## 3. Mathematical Representation

A BPSK signal can be written as:

\[
s(t)=A_c\cos(2\pi f_ct+\phi)
\]

where:
- \(A_c\) = carrier amplitude
- \(f_c\) = carrier frequency
- \(\phi\) = carrier phase

Using polar data \(m(t)\in\{+1,-1\}\):

\[
s(t)=A_c\,m(t)\cos(2\pi f_ct)
\]

Thus:
- For \(m(t)=+1\), the carrier phase is \(0^\circ\).
- For \(m(t)=-1\), the carrier phase is \(180^\circ\).

The carrier frequency and ideal amplitude remain constant; the phase changes with the data.

## 4. Working Principle

### BPSK Modulation

1. A binary data sequence is generated.
2. The data is mapped to two polar levels, +1 and -1.
3. The mapped data controls the phase of the carrier.
4. A binary 1 and binary 0 produce carrier waveforms with opposite phase.
5. The resulting BPSK signal is transmitted.

### BPSK Demodulation

A coherent BPSK receiver requires a carrier reference synchronized in frequency and phase with the received signal.

1. The received BPSK signal is multiplied or correlated with a synchronized reference carrier.
2. The resulting signal is integrated or low-pass filtered over the bit interval.
3. A decision device compares the result with a threshold (typically zero in an ideal symmetric receiver).
4. The sign of the decision variable determines the recovered bit.
5. The recovered bit sequence is compared with the transmitted data.

A practical receiver also needs carrier/timing recovery. The exact circuit implementation should be taken from the circuit diagram in this folder.

## 5. Circuit and Simulation

### BPSK Modulation Output

![BPSK Modulation](images/BPSK%20Modulation.png)

### BPSK Demodulator Circuit

![BPSK Demodulation Circuit](images/BPSK%20Demodulation%20ckt.png)

### BPSK Demodulation Simulation

![BPSK Demodulation Simulation](images/BPSK%20Demodulation%20Simulation.png)

> The available image set includes a modulation waveform, demodulator circuit and demodulation simulation. Use the circuit image for the exact connections and settings.

## 6. Experimental Procedure

1. Identify the binary data source, carrier source and modulator section.
2. Configure the circuit according to the available experiment diagram.
3. Apply the binary message sequence and carrier.
4. Observe the BPSK output on the oscilloscope.
5. Verify that the carrier undergoes a phase reversal when the input bit changes between the two states.
6. Apply the BPSK signal to the demodulator.
7. Observe the demodulated waveform and identify the recovered bit sequence.
8. Compare the recovered data with the original message and record any differences.

## 7. Observations

Record actual simulation or laboratory measurements.

| Parameter | Observation |
|---|---|
| Binary input pattern | [Record pattern] |
| Bit rate | [Record value] |
| Carrier frequency | [Record value] |
| Carrier amplitude | [Record value] |
| Phase for bit 1 | [Record value / observation] |
| Phase for bit 0 | [Record value / observation] |
| Phase difference | [Verify approximately 180°] |
| Demodulated output | [Record waveform] |
| Difference from input | [Record observation] |

## 8. Expected Result

The modulator generates a carrier whose phase switches between two states separated by 180° according to the binary input. The demodulator recovers a binary sequence corresponding to the transmitted data when carrier and timing synchronization are adequate.

## 9. Advantages

- Better noise performance than ASK for many comparable binary signalling conditions.
- Constant-envelope modulation, allowing efficient power amplification.
- Good bandwidth efficiency compared with many orthogonal binary modulation schemes.

## 10. Limitations

- Coherent detection requires carrier phase and frequency synchronization.
- Carrier recovery increases receiver complexity.
- A phase ambiguity of 180° can invert the recovered data unless differential encoding or ambiguity resolution is used.

## 11. Applications

- Satellite and deep-space communication links
- Digital microwave and radio links
- Wireless communication systems
- Modems and digital telemetry

## 12. Conclusion

Binary Phase Shift Keying was studied by encoding binary information in two carrier phase states separated by 180°. The demodulation process detects the phase state and reconstructs the transmitted binary data.

## 13. Repository Contents

- \`README.md\` — theory, equations, procedure and experiment documentation.
- \`images/\` — BPSK modulation waveform, demodulator circuit and demodulation simulation.

---
**Course:** Communication Systems Laboratory (25EECP304)  
**Department:** Electronics and Communication Engineering  
**Academic Year:** 2026–27
