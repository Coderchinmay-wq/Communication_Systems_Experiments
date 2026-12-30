import adi 
import numpy as np 
import matplotlib.pyplot as plt 
# ================================================ 
# PlutoSDR SETUP 
# ================================================ 
sdr = adi.Pluto("ip:192.168.2.1") 
center_freq = 915e6      
sample_rate = 1e6        
tx_gain = -20            
# 915 MHz ISM band 
# 1 MSPS 
# TX attenuation 
rx_gain = 30             
# RX gain 
sdr.sample_rate = int(sample_rate) 
sdr.rx_lo = int(center_freq) 
sdr.tx_lo = int(center_freq) 
sdr.rx_rf_bandwidth = int(sample_rate) 
sdr.tx_rf_bandwidth = int(sample_rate) 
sdr.tx_hardwaregain_chan0 = tx_gain 
sdr.gain_control_mode_chan0 = "manual" 
sdr.rx_hardwaregain_chan0 = rx_gain 
# ================================================ 
# SIGNAL GENERATION – Two Tone Burst 
# ================================================ 
N = 4096 
t = np.arange(N) / sample_rate 
tone1 = np.exp(2j * np.pi * 100e3 * t)   # 100 kHz 
tone2 = np.exp(2j * np.pi * 200e3 * t)   # 200 kHz 
burst = 0.5 * (tone1 + tone2) 
zero_pad = np.zeros(1024, dtype=complex) 
tx_signal = np.concatenate([burst, zero_pad]) 
tx_signal = np.tile(tx_signal, 10)   # repeat burst for stability 
# ================================================ 
# PLOT – TRANSMITTED SIGNAL (CONFIRM TX BURST) 
# ================================================ 
plt.figure(figsize=(12,4)) 
plt.plot(np.real(tx_signal), label="I") 
plt.plot(np.imag(tx_signal), label="Q") 
plt.title("Transmitted Signal (Time Domain)") 
plt.xlabel("Sample Index") 
plt.ylabel("Amplitude") 
plt.legend() 
plt.grid(True) 
plt.show() 
# ================================================ 
# TRANSMIT SIGNAL 
# ================================================ 
sdr.tx_cyclic_buffer = False 
sdr.tx(tx_signal) 
# ================================================ 
# RECEIVE SIGNAL 
# ================================================ 
rx_samples = sdr.rx() 
# ================================================ 
# PLOT – RECEIVED SIGNAL (TIME + FREQUENCY DOMAIN) 
# ================================================ 
plt.figure(figsize=(12,6)) 
# Time-domain plot 
plt.subplot(2,1,1) 
plt.plot(np.real(rx_samples), label="I") 
plt.plot(np.imag(rx_samples), label="Q") 
plt.title("Received Signal (Time Domain)") 
plt.xlabel("Sample Index") 
plt.ylabel("Amplitude") 
plt.legend() 
# Frequency-domain plot 
plt.subplot(2,1,2) 
fft_data = np.fft.fftshift(np.fft.fft(rx_samples, 2048)) 
freq_axis = np.fft.fftshift(np.fft.fftfreq(len(fft_data), 1/sample_rate)) 
plt.plot(freq_axis / 1e3, 20*np.log10(np.abs(fft_data))) 
plt.title("Received Signal Spectrum") 
plt.xlabel("Frequency (kHz)") 
plt.ylabel("Magnitude (dB)") 
plt.grid(True) 
plt.tight_layout() 
plt.show() 
# ================================================ 
# CLEANUP 
# ================================================ 
sdr.tx_destroy_buffer()
