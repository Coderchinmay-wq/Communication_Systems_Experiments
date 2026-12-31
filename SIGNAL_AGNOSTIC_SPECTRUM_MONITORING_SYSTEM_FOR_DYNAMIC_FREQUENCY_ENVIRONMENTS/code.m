%% ============================================================
% EXPERIMENT 11A
% DESIGN AND EVALUATION OF A SIGNAL-AGNOSTIC
% SPECTRUM MONITORING SYSTEM FOR DYNAMIC FREQUENCY ENVIRONMENTS
%
% STAGES 1-4
% 1. Signal Generation
% 2. Frequency Spectrum Analysis
% 3. Adaptive Noise Floor Estimation
% 4. Blind Transmission Detection
%% ============================================================

clc;
clear;
close all;

%% ============================================================
% STAGE 1: SIMULATION PARAMETERS
%% ============================================================

Fs = 500e3;              % Sampling frequency: 500 kHz
T = 0.1;                 % Simulation duration: 0.1 seconds
N = round(Fs*T);         % Total number of samples

t = (0:N-1)/Fs;

% Monitoring frequency range
f_low = 50e3;
f_high = 100e3;

%% ============================================================
% STAGE 2: GENERATE UNKNOWN TRANSMISSIONS
%% ============================================================

% Test parameters (used only for signal generation)
% Detection algorithm does not use these frequencies.

fc = [60e3 75e3 90e3];   % Carrier frequencies
Rs = [2e3 2.5e3 3e3];    % Symbol rates
A = [0.8 0.6 0.7];      % Signal amplitudes

signal = zeros(1,N);

for k = 1:3

    % Generate random BPSK symbols
    num_symbols = ceil(T*Rs(k));

    bits = randi([0 1],1,num_symbols);

    symbols = 2*bits - 1;

    % Generate oversampled rectangular pulses
    symbol_index = floor(t*Rs(k)) + 1;

    baseband = symbols(symbol_index);

    % Modulate onto carrier
    carrier = cos(2*pi*fc(k)*t);

    signal = signal + A(k)*baseband.*carrier;

end

%% ============================================================
% ADD BACKGROUND GAUSSIAN NOISE
%% ============================================================

SNR_dB = 5;

signal_power = mean(signal.^2);

noise_power = signal_power/(10^(SNR_dB/10));

noise = sqrt(noise_power)*randn(1,N);

received_signal = signal + noise;

%% ============================================================
% FIGURE 1: RECEIVED TIME-DOMAIN SIGNAL
%% ============================================================

figure;

plot(t(1:1000)*1e3,received_signal(1:1000));

xlabel('Time (ms)');
ylabel('Amplitude');

title('Received Signal in Time Domain');

grid on;

%% ============================================================
% FIGURE 2: INITIAL FREQUENCY SPECTRUM
%% ============================================================

window = 0.5 - 0.5*cos(2*pi*(0:N-1)/(N-1));

X = fft(received_signal.*window);

P = abs(X).^2;

f = (0:N-1)*(Fs/N);

half = 1:floor(N/2);

figure;

plot(f(half)/1e3, ...
    10*log10(P(half)/max(P(half)) + eps));

xlim([0 150]);

xlabel('Frequency (kHz)');
ylabel('Relative Power (dB)');

title('Received Signal Frequency Spectrum');

grid on;

%% ============================================================
% STAGE 3: POWER SPECTRAL DENSITY ESTIMATION
%% ============================================================

[Pxx,f_psd] = pwelch(received_signal, ...
    hann(4096),2048,8192,Fs);

Pxx_dB = 10*log10(Pxx + eps);

% Select monitoring frequency range

band = (f_psd >= f_low) & (f_psd <= f_high);

f_band = f_psd(band);

P_band_dB = Pxx_dB(band);

% Ensure column-vector format

f_band = f_band(:);
P_band_dB = P_band_dB(:);

%% ============================================================
% NOISE FLOOR ESTIMATION
%% ============================================================

% Moving median noise-floor estimation

noise_floor_dB = movmedian(P_band_dB,301);

% Detection threshold: 6 dB above noise floor

threshold_dB = noise_floor_dB + 6;

%% ============================================================
% FIGURE 3: ADAPTIVE NOISE FLOOR ESTIMATION
%% ============================================================

figure;

plot(f_band/1e3,P_band_dB,'b');
hold on;

plot(f_band/1e3,noise_floor_dB,'k', ...
    'LineWidth',1.5);

plot(f_band/1e3,threshold_dB,'r--', ...
    'LineWidth',1.5);

xlabel('Frequency (kHz)');
ylabel('Power Spectral Density (dB/Hz)');

title('Adaptive Noise Floor Estimation');

legend('Observed Spectrum', ...
    'Estimated Noise Floor', ...
    'Detection Threshold');

grid on;

%% ============================================================
% STAGE 4: BLIND SPECTRUM ACTIVITY DETECTION
%% ============================================================

% Compare observed power with adaptive threshold

activity = P_band_dB > threshold_dB;

% Ensure column-vector orientation

activity = activity(:);

% Fill small gaps between neighbouring active bins

max_gap = 10;

for k = 1:max_gap

    activity(2:end-1) = activity(2:end-1) | ...
        (activity(1:end-2) & activity(3:end));

end

%% ============================================================
% IDENTIFY ACTIVE FREQUENCY REGIONS
%% ============================================================

% Add inactive boundary bins

edges = diff([false; activity; false]);

% Find beginning and ending indices

start_idx = find(edges == 1);

end_idx = find(edges == -1) - 1;

% Remove very small detections

min_bins = 10;

valid = (end_idx - start_idx + 1) >= min_bins;

start_idx = start_idx(valid);

end_idx = end_idx(valid);

%% ============================================================
% CALCULATE FREQUENCY INFORMATION
%% ============================================================

num_detected = length(start_idx);

start_freq = zeros(num_detected,1);
end_freq = zeros(num_detected,1);
centre_freq = zeros(num_detected,1);
bandwidth = zeros(num_detected,1);

for k = 1:num_detected

    start_freq(k) = f_band(start_idx(k));

    end_freq(k) = f_band(end_idx(k));

    centre_freq(k) = ...
        (start_freq(k) + end_freq(k))/2;

    bandwidth(k) = ...
        end_freq(k) - start_freq(k);

end

%% ============================================================
% DISPLAY DETECTION RESULTS
%% ============================================================

fprintf('\n====================================\n');
fprintf('BLIND SPECTRUM DETECTION RESULTS\n');
fprintf('====================================\n');

if num_detected > 0

    Detection_Table = table( ...
        (1:num_detected)', ...
        start_freq/1e3, ...
        end_freq/1e3, ...
        centre_freq/1e3, ...
        bandwidth/1e3, ...
        'VariableNames', ...
        {'Signal','Start_kHz','End_kHz', ...
        'Centre_kHz','Bandwidth_kHz'});

    disp(Detection_Table);

else

    disp('No transmissions detected.');

    Detection_Table = table();

end

%% ============================================================
% FIGURE 4: BLIND SPECTRUM DETECTION
%% ============================================================

figure;

plot(f_band/1e3,P_band_dB,'b', ...
    'DisplayName','Observed Spectrum');

hold on;

plot(f_band/1e3,threshold_dB,'r--', ...
    'LineWidth',1.5, ...
    'DisplayName','Detection Threshold');

% Draw detected band boundaries

for k = 1:num_detected

    if k == 1

        xline(start_freq(k)/1e3,'g--', ...
            'LineWidth',1.2, ...
            'DisplayName','Detected Band Boundaries');

    else

        xline(start_freq(k)/1e3,'g--', ...
            'LineWidth',1.2, ...
            'HandleVisibility','off');

    end

    xline(end_freq(k)/1e3,'g--', ...
        'LineWidth',1.2, ...
        'HandleVisibility','off');

end

xlabel('Frequency (kHz)');
ylabel('Power Spectral Density (dB/Hz)');

title('Blind Spectrum Activity Detection');

legend('Location','best');

grid on;

%% ============================================================
% FINAL STATUS
%% ============================================================

fprintf('\nSpectrum monitoring simulation completed.\n');

fprintf('Monitoring range: %.1f - %.1f kHz\n', ...
    f_low/1e3,f_high/1e3);

fprintf('Number of detected regions: %d\n',num_detected);

%% ============================================================
% END OF EXPERIMENT STAGES 1-4
%% ============================================================
%% STAGE 5: DYNAMIC SIGNAL GENERATION

Fs = 500e3;
T = 0.1;
t = (0:1/Fs:T-1/Fs)';

dynamic_signal = zeros(size(t));

fc = [60e3 75e3 90e3];
Rs = [2e3 2.5e3 3e3];
A = [0.8 0.6 0.7];

% Signal 1: Active from 0 to 0.04 seconds
% Signal 2: Active from 0.025 to 0.075 seconds
% Signal 3: Active from 0.06 to 0.1 seconds

start_time = [0 0.025 0.06];
stop_time  = [0.04 0.075 0.1];

for k = 1:3

    bits = randi([0 1], ceil(T*Rs(k)), 1);
    symbols = 2*bits - 1;

    baseband = symbols(floor(t*Rs(k)) + 1);

    carrier = cos(2*pi*fc(k)*t);

    signal = A(k)*baseband.*carrier;

    active = (t >= start_time(k)) & (t < stop_time(k));

    dynamic_signal = dynamic_signal + signal.*active;

end

% Add noise
SNR_dB = 5;
signal_power = mean(dynamic_signal.^2);
noise_power = signal_power/10^(SNR_dB/10);

received_dynamic = dynamic_signal + ...
    sqrt(noise_power)*randn(size(t));
%% SPECTROGRAM

figure;

spectrogram(received_dynamic, hann(2048), 1536, ...
    4096, Fs, 'yaxis');

ylim([45 105]);
title('Dynamic Spectrum Monitoring');
xlabel('Time (seconds)');
ylabel('Frequency (kHz)');
colorbar;

%% STAGE 6A: PROBABILITY OF DETECTION (Pd)

SNR_values = -10:5:15;
num_trials = 50;

Pd = zeros(size(SNR_values));

for s = 1:length(SNR_values)

    detected_count = 0;

    for trial = 1:num_trials

        % Generate noise at the selected SNR
        signal_power = mean(dynamic_signal.^2);
        noise_power = signal_power / 10^(SNR_values(s)/10);

        noisy_signal = dynamic_signal + ...
            sqrt(noise_power)*randn(size(dynamic_signal));

        % Calculate Welch PSD
        [Pxx, f] = pwelch(noisy_signal, hann(4096), ...
            2048, 8192, Fs);

        Pxx_dB = 10*log10(Pxx + eps);

        % Select monitoring frequency range
        band = (f >= 50e3) & (f <= 100e3);
        P_band = Pxx_dB(band);
        f_band_test = f(band);

        % Estimate noise floor and threshold
        noise_floor = movmedian(P_band, 301);
        threshold = noise_floor + 6;

        % Detect frequency activity
        activity = P_band > threshold;

        % Check whether all three known transmissions are detected
        expected_freq = [60e3 75e3 90e3];
        trial_detected = true;

        for k = 1:3

            region = abs(f_band_test - expected_freq(k)) <= 3e3;

            if ~any(activity(region))
                trial_detected = false;
            end

        end

        if trial_detected
            detected_count = detected_count + 1;
        end

    end

    Pd(s) = detected_count / num_trials;

end

%% PLOT PROBABILITY OF DETECTION

figure;
plot(SNR_values, Pd*100, '-o', 'LineWidth', 2);

xlabel('SNR (dB)');
ylabel('Probability of Detection (%)');
title('Probability of Detection vs SNR');
ylim([0 105]);
grid on;

%% STAGE 6B: PROBABILITY OF FALSE ALARM (Pfa)

SNR_values = -10:5:15;
num_trials = 50;

Pfa = zeros(size(SNR_values));

for s = 1:length(SNR_values)

    false_count = 0;

    for trial = 1:num_trials

        % Generate noise only
        noise_power = mean(dynamic_signal.^2) / ...
            10^(SNR_values(s)/10);

        noise_only = sqrt(noise_power)*randn(size(dynamic_signal));

        % Calculate PSD
        [Pxx, f] = pwelch(noise_only, hann(4096), ...
            2048, 8192, Fs);

        Pxx_dB = 10*log10(Pxx + eps);

        % Select monitoring band
        band = (f >= 50e3) & (f <= 100e3);
        P_band = Pxx_dB(band);

        % Estimate noise floor and threshold
        noise_floor = movmedian(P_band, 301);
        threshold = noise_floor + 6;

        % Detect activity
        activity = P_band > threshold;

        % Count whether any false detection occurs
        if any(activity)
            false_count = false_count + 1;
        end

    end

    Pfa(s) = false_count / num_trials;

end

%% PLOT Pfa

figure;
plot(SNR_values, Pfa*100, '-o', 'LineWidth', 2);

xlabel('SNR (dB)');
ylabel('Probability of False Alarm (%)');
title('Probability of False Alarm vs SNR');
grid on;

%% STAGE 6C: DETECTION LATENCY

% Use the first 60 kHz transmission
test_signal = received_dynamic;

% Spectrogram parameters
window_length = 2048;
overlap_length = 1536;
nfft = 4096;

[S,F,T_spec] = spectrogram(test_signal, ...
    hann(window_length), overlap_length, nfft, Fs);

% Convert to power in dB
S_dB = 20*log10(abs(S) + eps);

% Select frequency region around 60 kHz
freq_region = (F >= 57e3) & (F <= 63e3);

% Calculate average power in this region
power_60 = mean(S_dB(freq_region,:), 1);

% Calculate a simple threshold
threshold_60 = median(power_60) + 6;

% Find first detected frame
detected_frames = find(power_60 > threshold_60);

if ~isempty(detected_frames)

    detection_time = T_spec(detected_frames(1));

    actual_start_time = 0;

    latency = detection_time - actual_start_time;

    fprintf('Detection time: %.3f ms\n', detection_time*1000);
    fprintf('Detection latency: %.3f ms\n', latency*1000);

else
    disp('Signal was not detected.');
end

%% STAGE 6D: FREQUENCY RESOLUTION

NFFT = 8192;

frequency_resolution = Fs/NFFT;

fprintf('\nFREQUENCY RESOLUTION RESULTS\n');
fprintf('Sampling Frequency: %.2f kHz\n', Fs/1000);
fprintf('FFT Size: %d\n', NFFT);
fprintf('Frequency Resolution: %.3f Hz\n', ...
    frequency_resolution);

% Plot frequency bins
figure;

plot(f_band/1e3, P_band_dB, 'b');
xlabel('Frequency (kHz)');
ylabel('Power Spectral Density (dB)');
title('Frequency Resolution Analysis');
grid on;
