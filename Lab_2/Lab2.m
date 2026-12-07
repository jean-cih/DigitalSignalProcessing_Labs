%% Лабораторная 2 - Квантование сигналов
%% Задание 2

fs = 1024;           
t = 0:1/fs:1-1/fs;   
N = length(t);      
% Полигармонический сигнал
f_1 = 15;    A_1 = 2.0;
f_2 = 30;    A_2 = 1.5;
f_3 = 45;    A_3 = 10.0; 

signal = A_1 * sin(2 * pi * f_1 * t);
signal = signal + A_2 * sin(2 * pi * f_2 * t);
signal = signal + A_3 * sin(2 * pi * f_3 * t);

bits = 5;
quantized = quantize_signal(signal, bits);

figure('Name', 'Задание 2', 'NumberTitle', 'off');
plot(t, signal, 'b-', 'LineWidth', 1.5);
hold on; 
stairs(t, quantized, 'r-', 'LineWidth', 1);
title('Дискретный и квантованный сигналы');
xlabel('Время, с');
ylabel('Значение сигнала, отн. ед.');
xlim([0 0.2])

%% Задание 3
% Вычисляем шум квантования

q_noise = signal - quantized;

% Оценка СПМ шума квантования
% Спектральная плотность мощности (СПМ) показывает, как мощность шума распределена по частотам.

noise_fft = fft(q_noise);
noise_fft = noise_fft(1:N/2 + 1);
p_noise = abs(noise_fft).^2 / (fs * N);
freq = (0:N/2) * fs / N;

Delta = 2*max(abs(signal)) / 2^bits;    
sigma_q_theory = Delta / sqrt(12);    
S_theory = Delta^2 / (6 * fs);   

figure('Name', 'Задание 3', 'NumberTitle', 'off');
subplot(2,1,1);
plot(t, q_noise, 'g-', 'LineWidth', 1);
xlabel('Время, с');
ylabel('Шум квантования, отн. ед.');
title('Временная реализация шума квантования');

subplot(2,1,2);
plot(freq, p_noise, 'b-', 'LineWidth', 1.5); 
yline(S_theory, 'r--', 'LineWidth', 2);
xlabel('Частота, Гц');
ylabel('СПМ, дБ/Гц');
title('Односторонняя СПМ шума квантования');

%% Задание 4
% Мощность исходного сигнала
% Мощность = среднее значение квадрата сигнала.
P_signal = mean(signal.^2);

% Мощность квантованного сигнала
P_quantized = mean(quantized.^2);

% Мощность шума квантования
P_noise = mean(q_noise.^2);

% Отношение сигнал/шум (в дБ)
ration = 10*log10(P_signal / P_noise);

% Вывод результатов
fprintf('Мощность исходного сигнала: %.4f\n', P_signal);
fprintf('Мощность квантованного сигнала: %.4f\n', P_quantized);
fprintf('Мощность шума квантования: %.4f\n', P_noise);
fprintf('Отношение сигнал/шум: %.2f дБ\n', ration);

%% Задание 5
% Исследуем, как отношение сигнал/шум зависит от разрядности АЦП.
bits_range = 2:16;               
ratio_values = zeros(size(bits_range));  

for i = 1:length(bits_range)
    bits = bits_range(i);              
    q_signal = quantize_signal(signal, bits);
    q_noise = signal - q_signal;      
    P_noise = mean(q_noise.^2);
    ratio_values(i) = P_signal / P_noise;
end

theoretical_ratio = 6.02*bits_range + 1.76;

figure('Name', 'Задание 5', 'NumberTitle', 'off');
plot(bits_range, 10*log10(ratio_values), 'b-', 'LineWidth', 2);
hold on;
plot(bits_range, theoretical_ratio, 'r--', 'LineWidth', 2);
xlabel('Разрядность АЦП, бит');
ylabel('отношения сигнал/шум, дБ');
title('Зависимость отношения сигнал/шум от разрядности АЦП');
legend('Реальность', 'Теория', 'Location', 'best');