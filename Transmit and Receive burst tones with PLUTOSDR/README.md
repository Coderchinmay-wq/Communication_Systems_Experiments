# Transmit and Receive Burst Tones with ADALM-PLUTO SDR

![Experiment](https://img.shields.io/badge/Experiment-SDR-blue)
![Platform](https://img.shields.io/badge/Platform-ADALM--PLUTO-green)
![Language](https://img.shields.io/badge/Language-Python-yellow)

## 1. Aim

To generate a two-tone complex baseband burst, transmit it using an ADALM-PLUTO Software Defined Radio (SDR), receive samples through the SDR receiver, and inspect the transmitted and received signals in the time and frequency domains.

## 2. Objectives

- Configure the PlutoSDR using the Python \`adi\` interface.
- Set the transmit and receive local oscillator frequencies.
- Configure sample rate, RF bandwidth and gain.
- Generate two complex baseband tones.
- Form a burst waveform with a zero-valued gap.
- Transmit the burst using the PlutoSDR.
- Capture received IQ samples.
- Plot the I and Q components in the time domain.
- Analyse the received spectrum using the FFT.

## 3. Introduction

Software Defined Radio implements many radio functions using programmable hardware and software. The ADALM-PLUTO SDR provides RF transmit and receive capability with configurable frequency, sample rate and gain.

In this experiment, two complex baseband tones are generated digitally and combined into a burst. The burst is transmitted at the configured RF centre frequency. The receiver captures complex IQ samples, which are plotted and analysed.

The Python program uses the Analog Devices \`pyadi-iio\` interface, imported as \`adi\`.

## 4. System Configuration

The supplied Python program configures the device with the following values:

| Parameter | Value in code |
|---|---:|
| PlutoSDR IP address | 192.168.2.1 |
| RF centre frequency | 915 MHz |
| Sample rate | 1 MSPS |
| TX hardware gain | -20 dB |
| RX hardware gain | 30 dB |
| RF bandwidth | 1 MHz |
| Number of samples per tone burst | 4096 |
| Zero-padding interval | 1024 samples |
| Number of repeated bursts | 10 |
| Baseband tone 1 | 100 kHz |
| Baseband tone 2 | 200 kHz |

These are the values in the supplied script. Actual RF operation depends on device configuration, hardware capability, connection, antenna and local spectrum regulations.

## 5. Two-Tone Burst Generation

The program creates a complex time vector:

\[
t[n]=\frac{n}{F_s}
\]

Two complex exponential tones are generated:

\[
x_1[n]=e^{j2\pi f_1t[n]}
\]

\[
x_2[n]=e^{j2\pi f_2t[n]}
\]

The two tones are combined:

\[
x[n]=0.5(x_1[n]+x_2[n])
\]

A zero-valued sequence is appended to form a gap after the burst. The resulting burst-plus-gap sequence is repeated to create the transmit buffer.

The real part represents the in-phase component \(I\), and the imaginary part represents the quadrature component \(Q\).

## 6. Transmitter and Receiver Operation

### 6.1 Device Configuration

The Python script:
1. Creates a PlutoSDR device object using the configured IP address.
2. Sets the sample rate.
3. Sets the receive and transmit LO frequencies.
4. Sets transmit and receive RF bandwidth.
5. Configures transmit gain.
6. Sets the receive gain-control mode to manual and applies the receive gain.

### 6.2 Transmission

The script disables cyclic-buffer mode, submits the generated complex transmit samples to the SDR and plots the transmit I/Q waveform before transmission.

### 6.3 Reception

The receiver captures a block of IQ samples using the SDR receive interface. The samples are plotted in the time domain and processed using an FFT to inspect their frequency content.

**Practical note:** The script performs a transmit call followed by a receive call. The captured samples should not automatically be interpreted as a perfectly synchronized loopback record. RF path delay, device buffering, gain, tuning, antenna coupling and the receive capture window can affect the result.

## 7. Software and Hardware Requirements

### Hardware

- ADALM-PLUTO SDR
- Suitable host computer
- USB connection and required device/network configuration
- Appropriate RF connection or antenna arrangement for an authorised test setup

### Software

- Python 3
- \`pyadi-iio\` (imported as \`adi\`)
- NumPy
- Matplotlib
- Compatible PlutoSDR firmware and IIO device connectivity

Install the Python packages in an appropriate environment, for example:

\`\`\`bash
python -m pip install numpy matplotlib pyadi-iio
\`\`\`

## 8. How to Run

1. Connect the PlutoSDR to the host computer.
2. Confirm that the device is reachable at the IP address configured in the script, or update the address to match the actual device setup.
3. Confirm that the required firmware and IIO interface are working.
4. Install the Python dependencies.
5. Open the experiment folder in a terminal or Python IDE.
6. Run the supplied program:

\`\`\`bash
python "Optimized Transmit–Receive Code.py"
\`\`\`

7. Observe the transmitted I/Q plot.
8. Inspect the received I/Q time-domain plot and frequency spectrum.
9. Compare the observed spectrum with the expected baseband tone offsets.

## 9. Expected Outputs

The script generates:

- Transmitted signal I/Q plot.
- Received signal I/Q time-domain plot.
- Received signal FFT magnitude spectrum.

The two generated baseband tones are at offsets of 100 kHz and 200 kHz from the configured RF LO in the ideal configured transmit signal. Actual received peaks can differ due to hardware, RF path and frequency-offset effects.

## 10. Observation Table

Record actual values from the device run.

| Parameter | Observation |
|---|---|
| Device connection | ___ |
| Configured RF centre frequency | 915 MHz |
| Sample rate | 1 MSPS |
| Tone 1 baseband offset | 100 kHz |
| Tone 2 baseband offset | 200 kHz |
| TX gain setting | -20 dB |
| RX gain setting | 30 dB |
| Received signal detected | ___ |
| Observed spectral peaks | ___ |
| Received signal quality / notes | ___ |

## 11. Important RF Safety and Regulatory Note

The script is configured for an RF centre frequency of 915 MHz. Frequency allocations and permitted transmit power vary by country and region. Before enabling transmission, verify that the selected frequency, bandwidth, output power, antenna and operating conditions are permitted by the applicable local regulations. Use a conducted test setup with suitable attenuation or shielding where appropriate, and avoid transmitting into an unauthorised or occupied channel.

## 12. Applications

- SDR learning and experimentation
- Digital RF transmitter and receiver prototyping
- IQ signal generation and analysis
- Wireless communication research
- RF spectrum and signal testing
- Laboratory study of baseband and RF frequency translation

## 13. Limitations

- Received amplitude depends on RF gain, antenna, path loss and device configuration.
- Transmitter and receiver buffers may not be time-aligned.
- Frequency offset and sample-clock error can affect the observed spectrum.
- A successful software call does not alone prove that the RF signal was correctly received.
- Reliable performance measurements require a defined RF test setup and repeatable measurement procedure.

## 14. Conclusion

A two-tone complex baseband burst was generated in Python and configured for transmission using an ADALM-PLUTO SDR. The receiver captured IQ samples, which were inspected in the time domain and frequency domain. The experiment demonstrates basic SDR configuration, complex signal generation, RF transmission, reception and spectrum analysis.

## 15. Repository Contents

- \`Optimized Transmit–Receive Code.py\` — Python transmit/receive and plotting program.
- \`PlutoSDR.pdf\` — supplied experiment reference document.
- \`README.md\` — experiment theory, configuration, procedure and documentation.

---
**Platform:** ADALM-PLUTO SDR  
**Language:** Python  
**Domain:** Software Defined Radio and Digital Communication
