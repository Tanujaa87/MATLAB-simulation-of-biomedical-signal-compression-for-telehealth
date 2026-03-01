% Biomedical Signal Compression for Telehealth

clc;
clear;

% Time axis
t = 0:0.001:1;

% Simulated ECG signal
ecg_signal = sin(2*pi*5*t) + 0.5*sin(2*pi*15*t);

% Compression using downsampling
compression_factor = 4;
compressed_signal = ecg_signal(1:compression_factor:end);
t_compressed = t(1:compression_factor:end);

% -------- GRAPH 1: Original ECG Signal --------
figure;
plot(t, ecg_signal, 'LineWidth', 1.5);
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Original Biomedical ECG Signal');
grid on;

% -------- GRAPH 2: Compressed ECG Signal --------
figure;
plot(t_compressed, compressed_signal, 'LineWidth', 1.5);
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Compressed Biomedical ECG Signal');
grid on;

% -------- GRAPH 3: Comparison --------
figure;
plot(t, ecg_signal);
hold on;
plot(t_compressed, compressed_signal, 'o');
hold off;
legend('Original Signal', 'Compressed Signal');
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Comparison of Original and Compressed Signals');
grid on;
