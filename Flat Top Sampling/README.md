# Flat-Top Sampling

![Experiment](https://img.shields.io/badge/Experiment-Sampling-blue)
![Topic](https://img.shields.io/badge/Topic-Pulse%20Modulation-green)
![Simulation](https://img.shields.io/badge/Simulation-Proteus-orange)

## 1. Aim

To design and simulate a flat-top sampling circuit and observe how a continuous-time message signal is sampled and held at discrete time intervals.

## 2. Objectives

- Understand the sampling process in analog communication.
- Study the operation of a sample-and-hold circuit.
- Observe the message signal, sampling pulses and flat-top sampled output.
- Examine the relationship between message frequency and sampling frequency.
- Understand the effect of sampling and hold duration on the sampled waveform.

## 3. Theory

Sampling converts a continuous-time signal into a sequence of values measured at discrete instants. In flat-top sampling, each sampled value is held constant for a finite duration, producing pulses with flat tops.

If the message signal is \(m(t)\), the ideal sampled values are:

\[
m(nT_s)
\]

where \(T_s\) is the sampling period and \(n\) is an integer.

The sampling frequency is:

\[
f_s=\frac{1}{T_s}
\]

In flat-top sampling, the sample-and-hold circuit captures the message amplitude at each sampling instant and maintains that value during the hold interval.

### Nyquist Sampling Criterion

For a band-limited message with maximum frequency component \(f_m\), the theoretical minimum sampling frequency for perfect reconstruction is:

\[
f_s\geq2f_m
\]

In practical systems, a sampling frequency greater than the Nyquist minimum is often selected to provide a reconstruction and filter-design margin.

## 4. Working Principle

1. A continuous-time message signal is applied to the sampling circuit.
2. A periodic sampling/control signal determines when samples are taken.
3. During the sampling interval, the circuit captures the instantaneous message amplitude.
4. The sample-and-hold stage maintains the captured value for the hold duration.
5. The output consists of flat-topped pulses whose heights follow the message signal at the sampling instants.

### Important Parameters

| Parameter | Meaning |
|---|---|
| Message signal | Analog signal being sampled |
| Sampling signal | Periodic control signal |
| Sampling frequency \(f_s\) | Number of samples taken per second |
| Sampling period \(T_s\) | Time between successive samples |
| Hold duration | Time for which a sample is held constant |
| Aperture time | Effective time taken to acquire a sample |

## 5. Circuit and Simulation

The experiment folder contains a Proteus project and two recorded images.

### Proteus Circuit

![Flat-top sampling circuit](images/Proteus%20circuit.png)

### Oscilloscope Output

![Flat-top sampling oscilloscope output](images/oscillosocpe%20output.png)

The oscilloscope record should be used to identify the message, sampling/control and sampled output traces. Confirm the trace labels and instrument scales directly in the image and Proteus project.

## 6. Software and Project Files

- Proteus Design Suite — circuit design and simulation.
- Virtual oscilloscope / graph instruments — waveform observation.
- \`Top Flat Sampling.pdsprj\` — Proteus project.
- \`images/\` — circuit and oscilloscope screenshots.

The project backup and workspace files are also present in the folder. The main project file is the starting point for opening the experiment.

## 7. Experimental Procedure

1. Open the Proteus project \`Top Flat Sampling.pdsprj\`.
2. Inspect the circuit and identify the message source, sampling/control source and sample-and-hold section.
3. Check the source amplitudes, frequencies and pulse settings in the project.
4. Connect or inspect the oscilloscope channels used to monitor the input and output signals.
5. Run the simulation.
6. Observe the message signal and periodic sampling signal.
7. Observe the sampled output and verify that each sample is held approximately constant during its hold interval.
8. Change a sampling parameter only if required by the experiment instructions, then compare the resulting waveform.
9. Record the actual frequencies, amplitudes and observed behaviour.

## 8. Observation Table

Record values from the Proteus project or the laboratory setup.

| Parameter | Observation |
|---|---|
| Message waveform | ___ |
| Message frequency \(f_m\) | ___ Hz |
| Message amplitude | ___ V |
| Sampling waveform | ___ |
| Sampling frequency \(f_s\) | ___ Hz |
| Sampling period \(T_s\) | ___ s |
| Hold duration | ___ s |
| Sampled output | ___ |
| Flat-top behaviour observed | Yes / No |

## 9. Expected Result

The circuit produces a flat-top sampled waveform. Each output pulse represents the message amplitude captured at a sampling instant and holds that amplitude for a finite duration.

## 10. Applications

- Analog-to-digital conversion front ends
- Data acquisition systems
- Digital communication systems
- Measurement and instrumentation
- Sample-and-hold circuits in mixed-signal systems

## 11. Advantages and Limitations

**Advantages**
- Holds each sampled amplitude for downstream processing.
- Provides a stable input during part of the conversion interval in suitable ADC systems.
- Demonstrates the practical sample-and-hold principle.

**Limitations**
- Finite aperture and hold times introduce sampling errors.
- Hold circuits can exhibit droop and switching transients.
- Sampling below the Nyquist rate can cause aliasing.
- Practical circuits may introduce acquisition and settling errors.

## 12. Conclusion

The flat-top sampling process was studied using a Proteus simulation. The message signal is sampled at periodic intervals, and each captured amplitude is held constant for a finite duration, producing the flat-top sampled waveform.

## 13. Repository Contents

- \`Top Flat Sampling.pdsprj\` — Proteus simulation project.
- \`images/Proteus circuit.png\` — circuit screenshot.
- \`images/oscillosocpe output.png\` — oscilloscope output screenshot.
- \`Last Loaded Top Flat Sampling.pdsbak\` — project backup.
- \`README.md\` — experiment documentation.

---
**Course:** Communication Systems Laboratory  
**Department:** Electronics and Communication Engineering
