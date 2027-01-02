# Amplitude Modulation and Demodulation

![Experiment](https://img.shields.io/badge/Experiment-02-blue)
![Topic](https://img.shields.io/badge/Topic-Analog%20Communication-green)
![Simulation](https://img.shields.io/badge/Simulation-LTspice%20%2F%20Lab-orange)

## 1. Aim

To study amplitude modulation and demodulation, observe the modulated and recovered waveforms, and determine the modulation index from the AM envelope.

## 2. Objectives

- Understand the principle of conventional amplitude modulation.
- Generate an amplitude-modulated carrier using a transistor-based circuit.
- Observe the message, carrier and AM waveforms.
- Determine the modulation index using the envelope amplitudes.
- Study envelope detection using a diode and RC network.
- Compare the recovered message with the original modulating signal.

## 3. Theory

Amplitude Modulation (AM) is an analog modulation technique in which the instantaneous amplitude of a high-frequency carrier is varied in proportion to the instantaneous value of the message signal. Ideally, the carrier frequency and phase remain constant.

For a sinusoidal message and carrier:

\[
m(t)=A_m\cos(2\pi f_m t)
\]

\[
c(t)=A_c\cos(2\pi f_c t)
\]

The conventional AM signal is:

\[
s(t)=A_c[1+\mu\cos(2\pi f_m t)]\cos(2\pi f_c t)
\]

where \(A_m\) and \(A_c\) are the message and carrier amplitudes, \(f_m\) and \(f_c\) are their frequencies, and \(\mu\) is the modulation index.

The carrier frequency is normally much greater than the message frequency so that the envelope follows the message waveform.

## 4. Modulation Index

The modulation index indicates the extent to which the carrier amplitude is varied by the message signal.

Using the measured envelope:

\[
\mu=\frac{V_{\max}-V_{\min}}{V_{\max}+V_{\min}}
\]

Alternatively, for a single-tone message in the ideal AM model:

\[
\mu=\frac{A_m}{A_c}
\]

The modulation percentage is:

\[
\text{Modulation percentage}=\mu\times100\%
\]

| Condition | Modulation index | Description |
|---|---:|---|
| Under-modulation | \(0\leq\mu<1\) | Envelope does not cross zero |
| 100% modulation | \(\mu=1\) | Maximum undistorted envelope modulation |
| Over-modulation | \(\mu>1\) | Envelope distortion; ordinary envelope detection becomes unreliable |

**Important measurement note:** Use amplitudes measured from the same envelope reference and in consistent units. The older observation entries in this repository contain inconsistent units and do not agree between the two modulation-index methods. Re-measure and verify them before treating them as final laboratory results.

## 5. Circuit Implementation

The repository contains LTspice schematic files for the transistor-based modulator and diode-envelope demodulator.

### AM Modulator

The modulator schematic uses a BC107 NPN transistor and associated biasing, coupling and load components. The source definitions and component values are available in the schematic file.

![AM modulation simulation](Images/modulation%20simulation.png)

### AM Demodulator

The demodulator schematic includes an OA79 diode detector and an RC network. The diode rectifies the AM waveform, while the RC network filters the carrier-frequency components to recover the message envelope.

![AM demodulator circuit](Images/demodulation%20ckt.png)

### Demodulation Simulation

![AM demodulation simulation](Images/demodulation%20simulation.png)

### Additional Simulation and Implementation Records

![AM in Proteus](Images/AM%20in%20proteus.png)

The folder also contains hardware implementation photographs. These records should be used to document the actual laboratory setup; component connections should be verified against the circuit before reproducing it.

## 6. Components and Equipment

The existing experiment notes list the following equipment and components:

| Component / Equipment | Recorded specification |
|---|---|
| Transistor | BC107 |
| Diode | OA79 |
| Resistors | 470 kΩ, 22 kΩ, 10 kΩ, 1.2 kΩ, 1 kΩ (listed in notes; verify against the relevant circuit) |
| Capacitors | 0.1 µF, 0.01 µF (listed in notes; verify against the relevant circuit) |
| Potentiometer | 1 kΩ |
| DC supply | ±12 V (as recorded in the notes) |
| Function generator | Laboratory function generator |
| CRO / DSO | Oscilloscope for waveform observation |
| Breadboard | For hardware implementation |

The LTspice schematic files are the authoritative reference for the component values used in those simulation circuits.

## 7. Working Principle

### 7.1 Modulation

1. Generate the message and carrier signals.
2. Apply the signals to the modulator circuit.
3. The transistor circuit varies the carrier amplitude according to the message signal.
4. Observe the AM waveform and identify its upper and lower envelopes.
5. Measure the maximum and minimum envelope amplitudes.

### 7.2 Demodulation

1. Apply the AM waveform to the diode detector.
2. The diode rectifies the incoming AM signal.
3. The RC network filters the high-frequency carrier component.
4. The remaining envelope follows the original message signal.
5. Compare the recovered waveform with the original message.

The RC time constant must be selected to reduce carrier ripple without excessively distorting the message envelope.

## 8. Experimental Procedure

1. Inspect the modulator schematic and identify the transistor, bias network, input sources and output node.
2. Open the schematic in LTspice and check the source definitions and transient-analysis command.
3. Run the transient simulation.
4. Observe the message, carrier and AM output waveforms.
5. Measure \(V_{\max}\) and \(V_{\min}\) from the AM envelope.
6. Calculate the modulation index using the envelope formula.
7. Open and simulate the demodulator schematic.
8. Observe the detector output after the diode and RC network.
9. Compare the recovered signal with the original message.
10. Record actual readings and note any distortion or ripple.

For hardware implementation, use the laboratory circuit diagram and approved supply settings. Do not assume that simulation source values are interchangeable with hardware generator settings.

## 9. Observation Table

Fill this table using verified measurements from the current simulation or laboratory setup.

| No. | \(V_{\max}\) | \(V_{\min}\) | Modulation index \(\mu\) | Modulation percentage |
|---:|---:|---:|---:|---:|
| 1 | ___ | ___ | ___ | ___ |
| 2 | ___ | ___ | ___ | ___ |
| 3 | ___ | ___ | ___ | ___ |

Additional observations:

| Parameter | Measured value |
|---|---|
| Message frequency \(f_m\) | ___ |
| Carrier frequency \(f_c\) | ___ |
| Carrier amplitude \(A_c\) | ___ |
| Message amplitude \(A_m\) | ___ |
| Recovered message waveform | ___ |
| Envelope distortion / ripple | ___ |

## 10. Expected Result

An AM waveform is generated in which the carrier amplitude follows the message signal. The diode-envelope detector recovers a waveform corresponding to the original message, subject to detector ripple and distortion.

## 11. Applications

- Medium-wave and short-wave radio broadcasting
- Analog radio communication
- Aviation communication
- Telemetry and instrumentation
- Carrier-based analog communication links

## 12. Advantages and Limitations

**Advantages**
- Simple modulation concept and implementation.
- Relatively simple envelope-detection receiver.
- AM signals are easy to observe and analyse in the time domain.

**Limitations**
- Conventional AM uses transmitted power in the carrier and sidebands.
- Amplitude noise and fading directly affect the received envelope.
- Over-modulation causes envelope distortion.
- The envelope detector requires an appropriate RC time constant.

## 13. Conclusion

Amplitude modulation and demodulation were studied using transistor-based modulation and diode-envelope detection. The AM envelope was used to determine the modulation index, and the demodulated output was compared with the original message signal.

## 14. Repository Contents

- \`modulator.asc\` — LTspice AM modulator schematic.
- \`Demodulator.asc\` — LTspice AM demodulator schematic.
- \`Images/\` — circuit, simulation and hardware implementation records.
- \`readme.md\` — experiment theory, procedure and documentation.

---
**Course:** Communication Systems Laboratory  
**Department:** Electronics and Communication Engineering
