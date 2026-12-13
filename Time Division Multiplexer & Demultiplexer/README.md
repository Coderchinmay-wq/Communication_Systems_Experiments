# Time Division Multiplexer (TDM) and Demultiplexer

![Experiment](https://img.shields.io/badge/Experiment-05-blue)
![Domain](https://img.shields.io/badge/Domain-Digital%20Communication-green)
![Tool](https://img.shields.io/badge/Simulation-Proteus-orange)

## 1. Aim

To study and implement a Time Division Multiplexer (TDM) and its corresponding Demultiplexer (DEMUX), and to observe how multiple input signals are combined into a single transmission channel and separated again at the receiver.

## 2. Introduction

Time Division Multiplexing is a communication technique in which two or more signals share the same communication channel by transmitting in different, non-overlapping time slots.

Instead of assigning a separate physical channel to every input, the multiplexer samples or selects each input in sequence. The receiver uses synchronized timing information to route the received samples to their respective output channels.

- **Multiplexer (MUX):** combines multiple input signals into one composite signal.
- **Demultiplexer (DEMUX):** separates the composite signal and directs each time slot to its corresponding output.
- **Time slot:** the interval allocated to one input channel.
- **Frame:** one complete sequence of time slots for all channels.

## 3. Working Principle

For a two-channel example:

1. The MUX selects input channel 1 during its assigned time slot.
2. It then selects input channel 2 during the next time slot.
3. This sequence repeats, forming a continuous multiplexed signal.
4. The DEMUX operates with the same timing and channel sequence.
5. It directs each received time slot to the appropriate output.
6. A reconstruction/low-pass filter may be used where required to smooth the recovered sampled signals.

**Conceptual signal flow**

\`\`\`text
Input 1 ──┐                         ┌── Output 1
          ├──> TDM MUX ── Channel ──> TDM DEMUX ──┤
Input 2 ──┘                         └── Output 2
             Timing / Synchronization
\`\`\`

The MUX and DEMUX must maintain the same slot order and timing. Loss of synchronization can cause samples to be delivered to the wrong output.

## 4. Theory and Important Equations

For \(N\) input channels, one frame contains \(N\) time slots when one slot is allocated to each channel.

- Frame duration: \(T_f\)
- Number of channels: \(N\)
- Slot duration (equal slots): \(T_s = T_f/N\)
- Frame frequency: \(f_f = 1/T_f\)

For synchronous sampling, each channel must be sampled sufficiently fast to preserve its information. For a band-limited signal with maximum frequency \(f_m\), the ideal Nyquist condition is:

\[
f_{\text{sampling}} \geq 2f_m
\]

For \(N\) equal-rate channels, the aggregate sampling rate is approximately \(N\) times the per-channel sampling rate (ignoring framing and synchronization overhead).

## 5. Circuit and Simulation

The following images are included in this experiment folder.

### Transmitter / Multiplexer

![TDM Modulator Circuit](images/TDM%20mod%20ckt.png)

**TDM modulation waveform**

![TDM Modulation](images/TDM%20modulation.png)

### Receiver / Demultiplexer

![TDM Demodulator Circuit](images/TDM%20demod%20ckt.png)

**TDM demodulation waveform**

![TDM Demodulation](images/TDM%20demodulation.png)

> The diagrams above are the experiment's available circuit and simulation records. Refer to the actual circuit image for component connections and instrument settings.

## 6. Experimental Procedure

1. Identify the input channels, MUX section, DEMUX section and timing/control connections in the circuit.
2. Assemble or open the circuit according to the circuit diagram.
3. Apply the required input signals using the function generator.
4. Set the timing/control signal so that the input channels are selected sequentially.
5. Observe the individual input signals and the multiplexed output using the oscilloscope.
6. Connect the multiplexed output to the DEMUX input.
7. Ensure that the DEMUX timing is synchronized with the MUX.
8. Observe the recovered output channels.
9. Compare the recovered outputs with the original inputs and record any amplitude, timing or distortion differences.

## 7. Observations

Record actual laboratory readings; do not substitute assumed values.

| Parameter | Observation |
|---|---|
| Number of input channels | [Record value] |
| Input signal type | [Record value] |
| Input frequency / amplitude | [Record values] |
| MUX timing / clock frequency | [Record value] |
| Multiplexed output | [Describe waveform] |
| Recovered output 1 | [Describe waveform] |
| Recovered output 2 | [Describe waveform] |
| Synchronization condition | [Record observation] |

## 8. Expected Result

The input channels are transmitted sequentially through a shared channel as separate time slots. With correct timing and synchronization, the DEMUX recovers the corresponding signals at their respective outputs.

## 9. Applications

- Digital telephony and digital communication systems
- Data acquisition systems
- Telemetry and remote monitoring
- Communication links that share a common transmission medium
- Digital transmission systems

## 10. Advantages and Limitations

**Advantages**
- Multiple signals share one physical channel.
- Efficient use of transmission resources.
- Channel separation is achieved through timing rather than separate frequency bands.

**Limitations**
- Accurate timing and synchronization are essential.
- Timing errors can cause channel crosstalk or incorrect routing.
- Additional framing and synchronization information may be required.

## 11. Conclusion

The operation of a Time Division Multiplexer and Demultiplexer was studied. Multiple input signals can share a common channel by occupying different time slots. The receiver separates the time-multiplexed signal when its timing is synchronized with the transmitter.

## 12. Repository Contents

- \`README.md\` — theory, procedure and experiment documentation.
- \`images/\` — MUX/DEMUX circuit diagrams and observed simulation waveforms.

---
**Course:** Communication Systems Laboratory (25EECP304)  
**Department:** Electronics and Communication Engineering  
**Academic Year:** 2026–27
