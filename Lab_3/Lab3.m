%% Лабораторная 3 - Модулированные сигналы
%% Задание 1

fs = 4096;
t = 0:1/fs:1-1/fs;
N = length(t);

fc = 400;
fm1 = 15;
fm2 = 20;
m = 0.5;

% Несущее колебание
signal = cos(2 * pi * fc * t);

% Модулирующий сигнал
modulating = cos(2 * pi * fm1 * t);
modulating = modulating + cos(2 * pi * fm2 * t);

% АМ сигнал
AM_signal = (1 + m * modulating) .* signal;

figure('Name', 'Задание 1', 'NumberTitle', 'off');
subplot(3,1,1);
plot(t, signal, 'b-');
xlabel('Время, с');
title('Несущее колебание');
xlim([0 0.5]);

subplot(3,1,2);
plot(t, modulating, 'r-');
xlabel('Время, с');
ylabel('Значение    сигнала,    отн.    ед.');
title('Модулирующий сигнал');
xlim([0 0.5]);

subplot(3,1,3);
plot(t, AM_signal, 'g-');
xlabel('Время, с');
title('АМ сигнал');
xlim([0 0.5]);

% Вычисляем спектр
AM_spectrum = fft(AM_signal, N);

% Находим амплитуды
AM_amplitude = abs(AM_spectrum);   

% Создаем частотную ось
freq = (0:N-1) * fs / N;

figure('Name', 'Задание 1', 'NumberTitle', 'off');
plot(freq, AM_amplitude, 'b-', 'LineWidth', 1.5);
xlabel('Частота, Гц');
ylabel('Амплитуда, отн. ед');
title('Спектр АМ сигнала');
xlim([0 600]);

%% Задание 2
% Классический амплитудный детектор
classic = abs(hilbert(AM_signal)) - 1;

% Синхронный детектор
mixed = AM_signal .* signal;
[b, a] = butter(4, 30/(fs/2));
demod_sync = filtfilt(b, a, mixed) - 0.5;

figure('Name', 'Задание 2', 'NumberTitle', 'off');
plot(t, modulating, 'b-', 'LineWidth', 2);
hold on;
plot(t, classic, 'r--', 'LineWidth', 1.5');
hold on;
plot(t, demod_sync, 'g:', 'LineWidth', 1.5);
xlabel('Время, с');
ylabel('Значение сигнала, отн. ед.');
title('Результаты детектирования АМ сигнала');
legend('Исходный модулирующий', 'Классический детектор', 'Синхронный детектор');
xlim([0 0.3]);

%% Задание 3
% AM сигнал с подавленной несущей
AM_DSB_SC = modulating .* signal;

% Вычисляем спектр
AM_DSB_SC_spectrum = fft(AM_DSB_SC, N);

% Находим амплитуды
AM_DSB_SC_amplitude = abs(AM_DSB_SC_spectrum);   

% Создаем частотную ось
freq = (0:N-1) * fs / N;

figure('Name', 'Задание 3', 'NumberTitle', 'off');
subplot(2,1,1);
plot(freq, AM_amplitude, 'b-', 'LineWidth', 1.5);
xlabel('Частота, Гц');
ylabel('Амплитуда, отн. ед');
title('Спектр обычного АМ сигнала');
xlim([0 600]);

subplot(2,1,2);
plot(freq, AM_DSB_SC_amplitude, 'r-', 'LineWidth', 1.5);
xlabel('Частота, Гц');
ylabel('Амплитуда, отн. ед');
title('Спектр АМ с подавленной несущей (DSB-SC)');
xlim([0 600]);

figure('Name', 'Задание 3', 'NumberTitle', 'off');
subplot(2,1,1);
plot(t, AM_signal, 'b-');
xlabel('Время, с');
ylabel('Значение сигнала, отн. ед.');
title('Обычный АМ сигнал');
xlim([0 0.05]);

subplot(2,1,2);
plot(t, AM_DSB_SC, 'r-');
xlabel('Время, с');
ylabel('Значение сигнала, отн. ед.');
title('АМ с подавленной несущей (DSB-SC)');
xlim([0 0.05]);

%% Задание 4
% Синхронное детектирование DSB-SC
mixed_dsb = AM_DSB_SC .* signal;
demod_dsb_sync = filtfilt(b, a, mixed_dsb);

figure('Name', 'Задание 4', 'NumberTitle', 'off');
plot(t, modulating, 'b-', 'LineWidth', 2, 'DisplayName', 'Исходный модулирующий');
hold on;
plot(t, demod_dsb_sync/max(demod_dsb_sync)*max(modulating), 'r--', ...
     'LineWidth', 1.5, 'DisplayName', 'Детектированный');
grid on;
xlabel('Время, с');
ylabel('Значение сигнала, отн. ед.');
title('Детектирование DSB-SC синхронным детектором');
legend('Location', 'best');
xlim([0 0.3]);

%% Задание 5
fcut = 400;
[b_ssb, a_ssb] = butter(6, (fcut+10)/(fs/2), 'high');

% Фильтруем DSB-SC для получения SSB
AM_SSB = filtfilt(b_ssb, a_ssb, AM_DSB_SC);

% Вычисляем спектр
AM_SSB_spectrum = fft(AM_SSB, N);

% Находим амплитуды
AM_SSB_amplitude = abs(AM_SSB_spectrum);   

% Создаем частотную ось
freq = (0:N-1) * fs / N;

figure('Name', 'Задание 5', 'NumberTitle', 'off');
plot(freq, AM_amplitude, 'b-', 'LineWidth', 1.5);
hold on;
plot(freq, AM_DSB_SC_amplitude, 'r-', 'LineWidth', 1.5);
hold on;
plot(freq, AM_SSB_amplitude, 'g-', 'LineWidth', 1.5');
xlabel('Частота, Гц');
ylabel('Амплитуда, отн. ед');
title('Сравнение спектров разных типов АМ');
legend('AM', 'DSB-SC', 'SSB');
xlim([0 600]);

figure('Name', 'Задание 5', 'NumberTitle', 'off');
subplot(3,1,1);
plot(t, AM_signal, 'b-');
ylabel('Значение сигнала, отн. ед.');
title('Обычный АМ');
xlim([0 0.05]);

subplot(3,1,2);
plot(t, AM_DSB_SC, 'r-');
ylabel('Значение сигнала, отн. ед.');
title('Без несущей');
xlim([0 0.05]);

subplot(3,1,3);
plot(t, AM_SSB, 'g-');
xlabel('Время, с');
ylabel('Значение сигнала, отн. ед.');
title('Однополосная');
xlim([0 0.05]);