# Pulse Width Modulation (PWM)

![Experiment](https://img.shields.io/badge/Experiment-PWM-blue)
![Topic](https://img.shields.io/badge/Topic-Pulse%20Modulation-green)
![Records](https://img.shields.io/badge/Documentation-Experiment%20Images-orange)

## 1. Aim

To study Pulse Width Modulation (PWM) and understand how the width or duration of pulses is varied according to the instantaneous amplitude of a message signal.

## 2. Objectives

- Understand the principle of pulse width modulation.
- Identify the message and periodic reference/carrier signals used to generate PWM.
- Observe how the pulse width changes with the message amplitude.
- Study duty cycle and its relationship to pulse width.
- Examine the PWM waveform and its applications.

## 3. Theory

Pulse Width Modulation is a pulse modulation technique in which the duration of each pulse is varied according to the instantaneous amplitude of the message signal. In a basic PWM system, the pulse repetition frequency is kept constant while the pulse width changes.

The pulse amplitude is ideally constant. Information is represented by the duration of the high or active portion of each pulse.

### Duty Cycle

The duty cycle is the ratio of pulse ON time to the total period:

\[
D=\frac{T_{\mathrm{ON}}}{T}\times100\%
\]

where:
- \(T_{\mathrm{ON}}\) is the pulse ON time.
- \(T\) is the pulse period.

The pulse repetition frequency is:

\[
f_p=\frac{1}{T}
\]

For a fixed period, increasing the ON time increases the duty cycle; decreasing the ON time decreases it.

## 4. Working Principle

A common PWM generator compares a message signal with a periodic ramp or triangular carrier.

1. Apply the message signal to one input of a comparator.
2. Apply a periodic ramp or triangular waveform to the other input.
3. The comparator output changes state when the two input levels cross.
4. As the message amplitude varies, the crossing instant changes.
5. The resulting pulse width varies in accordance with the message signal.

The exact comparator polarity and waveform orientation determine whether a higher message amplitude produces a wider or narrower pulse. The key PWM property is that pulse duration changes with the message while the pulse repetition period remains approximately constant.

## 5. Circuit / Experiment Records

The experiment folder contains two supplied structured-enquiry images:

### Experiment Record 1

![PWM structured enquiry image 1](images/Structured%20enquiry1.jpeg)

### Experiment Record 2

![PWM structured enquiry image 2](images/Structured%20enquiry2.jpeg)

Refer to these original records for the specific circuit, questions, component details and observed waveforms. No component values or instrument settings have been assumed in this README.

## 6. Experimental Procedure

Use the circuit and instructions shown in the supplied experiment records.

1. Identify the message input and periodic reference/carrier input.
2. Identify the PWM generation stage and output measurement point.
3. Set up the circuit as specified in the laboratory record.
4. Apply the message and reference signals.
5. Observe the PWM output using the oscilloscope.
6. Check whether the pulse repetition period remains approximately constant.
7. Observe how the ON time changes as the message signal varies.
8. Measure the pulse period and ON time at selected points.
9. Calculate the duty cycle for each measurement.
10. Record the waveforms and compare the pulse widths with the message amplitude.

## 7. Observation Table

Enter values measured from the actual experiment.

| Observation | Period \(T\) | ON time \(T_{\mathrm{ON}}\) | Duty cycle \(D\) |
|---|---:|---:|---:|
| 1 | ___ | ___ | ___ % |
| 2 | ___ | ___ | ___ % |
| 3 | ___ | ___ | ___ % |

Additional observations:

| Parameter | Value |
|---|---|
| Message signal type | ___ |
| Message frequency | ___ Hz |
| Message amplitude | ___ V |
| Reference / carrier waveform | ___ |
| Pulse repetition frequency | ___ Hz |
| PWM output amplitude | ___ V |
| Relationship between message and pulse width | ___ |

## 8. Expected Result

A PWM waveform is obtained in which pulse duration varies according to the message signal. The pulse repetition period and ideal pulse amplitude remain approximately constant.

## 9. Applications

- Motor speed control
- LED brightness control
- DC-DC converters and switching power supplies
- Servo control systems
- Digital power and embedded control systems
- Power regulation and inverter control

## 10. Advantages and Limitations

**Advantages**
- Efficient control of average power in switching systems.
- Good compatibility with digital control hardware.
- Information can be represented by pulse duration.
- Useful for controlling motors, LEDs and power converters.

**Limitations**
- Switching introduces electromagnetic interference.
- Filtering may be required to recover an analog representation.
- Resolution depends on timer or carrier frequency and control precision.
- Switching losses increase with switching frequency.

## 11. Conclusion

Pulse Width Modulation was studied as a pulse modulation method in which the pulse duration changes according to the message signal. The duty cycle provides a quantitative measure of the pulse width relative to the pulse period.

## 12. Repository Contents

- \`images/Structured enquiry1.jpeg\` — first supplied experiment record.
- \`images/Structured enquiry2.jpeg\` — second supplied experiment record.
- \`README.md\` — theory, working principle, procedure and observation format.

---
**Course:** Communication Systems Laboratory  
**Department:** Electronics and Communication Engineering
