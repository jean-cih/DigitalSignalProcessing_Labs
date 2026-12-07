%% Лабораторная 1 - Основы формирования и анализа сигналов
%% Задание 1

N = 1024;
A = 1.0;
f = 50;
phi = 30; 

phi_rad = phi * pi / 180;

% Частота дискретизации
fs = 20 * f;

% Время
t = (0:N-1) / fs;

% Создаем сигнал
signal = A * sin(2*pi*f*t + phi_rad);

figure('Name', 'Задание 1');
plot(t, signal);              
title('Гармонический сигнал');   
xlabel('Время, с');
ylabel('Значение сигнала, отн. ед.');
xlim([0, 0.1]);

%% Задание 2

% Применяем окно Хэмминга к сигналу
win = hamming(N)';
signal_win = signal .* win; % Умножаем сигнал на окно

% Вычисляем спектр
spectrum = fft(signal_win, N); % Быстрое преобразование Фурье

% Находим амплитуды
amplitude = abs(spectrum);   
amplitude = amplitude / (N/2);

% Создаем частотную ось
freq = (0:N/2) * fs / N; % Частоты от 0 до Найквиста
amplitude_half = amplitude(1:N/2+1);

figure('Name', 'Задание 2');
plot(freq, amplitude_half, 'g-'); 
xlabel('Частота, Гц');
ylabel('Амплитуда, отн. ед.');
title('Амплитудный спектр');
xlim([0 fs/2]);


%% Задание 3.1
% Пороги ограничения
thresholds = [75, 50, 25];

% Создаем массив для ограниченных сигналов
limited_signals = zeros(length(thresholds), N);

% Ограниченные сигналы
for i = 1:length(thresholds)
    limited_signals(i, :) = amplitude_limiter(signal, thresholds(i));
end

% Графики исходного и ограниченных сигналов
figure('Position', [100, 100, 900, 600]);

% Исходный сигнал
subplot(4, 1, 1);
plot(t, signal, 'b-');
grid on;
title('Исходный гармонический сигнал');
ylabel('Значение сигнала, отн. ед.');
xlim([0, 1]); 

% Сигнал с порогом 75%
subplot(4, 1, 2);
plot(t, limited_signals(1, :), 'r-');
grid on;
title(['Сигнал после ограничителя (порог = ', num2str(thresholds(1)), '%)']);
ylabel('Значение сигнала, отн. ед.');
xlim([0, 1]);

% Сигнал с порогом 50%
subplot(4, 1, 3);
plot(t, limited_signals(2, :), 'g-');
grid on;
title(['Сигнал после ограничителя (порог = ', num2str(thresholds(2)), '%)']);
ylabel('Значение сигнала, отн. ед.');
xlim([0, 1]);

% Сигнал с порогом 25%
subplot(4, 1, 4);
plot(t, limited_signals(3, :), 'm-');
grid on;
title(['Сигнал после ограничителя (порог = ', num2str(thresholds(3)), '%)']);
ylabel('Значение сигнала, отн. ед.');
xlabel('Время, с');
xlim([0, 1]);

%% Задание 3.2
% Получаем сигнал после ограничителя с порогом 50%
limited_signal_50 = limited_signals(2, :);  % Вторая строка — порог 50%

% Вычисляем спектр
spectrum_limited = fft(limited_signal_50, N); 
amplitude_s = abs(spectrum_limited);
amplitude_spectrum = amplitude_s(1:N);
amplitude_spectrum = amplitude_spectrum / (N/2);
amplitude_spectrum_half = amplitude_spectrum(1:N/2+1);

% График амплитудного спектра ограниченного сигнала
figure('Position', [100, 100, 900, 400], 'Name', 'Задание 3.2');

% Спектр ограниченного сигнала
subplot(1, 2, 1);
plot(freq, amplitude_half, 'b-');
title('Спектр исходного сигнала');
xlabel('Частота, Гц');
ylabel('Амплитуда, отн. ед.');
xlim([0, fs/2]);

subplot(1, 2, 2);
plot(freq, amplitude_spectrum_half, 'r-');
grid on;
title('Спектр сигнала после ограничителя (50%)');
xlabel('Частота, Гц');
ylabel('Амплитуда, отн. ед.');
xlim([0, fs/2]);

%% Задание 4.1
% Параметры
A = 1.0;   
f = 50;      
phi = 30;    
N = 1024;      

% Углы отсечки
angles = [30, 60, 90];

% Создаем массивы для сигналов
signals = zeros(length(angles), N);

% Частота дискретизации
fs = 20 * f;

% Время
t = (0:N-1) / fs;

% Создаем сигналы с разными углами отсечки
for i = 1:length(angles)
    signals(i, :) = cutoff_signal(A, f, phi, angles(i), N);
end

% Рисуем график
figure('Name', 'Задание 4.1');
hold on;

% Обычный сигнал для сравнения
signal_normal = A * cos(2*pi*f*t + phi*pi/180);
plot(t, signal_normal, 'k-', 'DisplayName', ['Угол отсечки 0°']);

% Сигналы с отсечкой
colors = ['r', 'g', 'b'];
for i = 1:length(angles)
    plot(t, signals(i, :), colors(i), 'DisplayName', ['Угол отсечки ', num2str(angles(i)), '°']);
end

% Настройки графика
xlabel('Время, с');
ylabel('Значение сигнала, отн. ед.');
title('Сигналы с разными углами отсечки');
legend('Location', 'best');
xlim([0 0.1]);
hold off;

%% Задание 4.2
% Создаем сигнал с углом отсечки 90 градусов
signal_90 = cutoff_signal(A, f, phi, 90, N);

% Вычисляем спектр
spectrum_90 = fft(signal_90, N);

% Находим амплитуды
amplitude_90 = abs(spectrum_90);

% Частотная ось
freq = (0:N-1) * fs / N;
amplitude_spectrum_90 = amplitude_90(1:N);
amplitude_spectrum_90 = amplitude_spectrum_90 / (N/2);

% Рисуем график спектра
figure('Name', 'Задание 4.2');
plot(freq, amplitude_spectrum_90, 'b-');
xlabel('Частота, Гц');
ylabel('Амплитуда, отн. ед.');
title('Спектр сигнала с углом отсечки 90°');
xlim([0 fs/2]);

%% Задание 5.1
% Параметры сигнала
FWS = 2.0;    
time_period_ms = 10;     
DC = 0.5;       
num_periods = 5;

% Создаем пилообразный сигнал
signal_result = saw_signal(FWS, time_period_ms, DC, num_periods);

% Рассчитываем временную ось
dt = time_period_ms / 20;
N = num_periods * time_period_ms;
t = (0:N-1) * dt;

% Рисуем временную реализацию
figure('Name', 'Задание 5.1');
plot(t, signal_result, 'b-');
xlabel('Время, с');
ylabel('Значение сигнала, отн. ед.');
title(['Пилообразный сигнал: T = ', num2str(time_period_ms), ' мс, FWS = ', num2str(FWS), ', DC = ', num2str(DC)]);
xlim([0 25]);

%% Задание 5.2
% Применяем окно Хэмминга
N = length(signal_result);
win = hamming(N)';
signal_win = signal_result .* win;

% Вычисляем спектр
spectrum = fft(signal_win, N);

% Находим амплитуды
amplitude = abs(spectrum);

% Частотная ось
fs = 1/dt; % Частота дискретизации
freq = (0:N-1) * fs / N;
amplitude_spectrum = amplitude(1:N);
amplitude_spectrum = amplitude_spectrum / max(amplitude_spectrum);

% Рисуем амплитудный спектр
figure('Name', 'Задание 5.2');
plot(freq, amplitude_spectrum, 'r-');
xlabel('Частота, Гц');
ylabel('Амплитуда, отн. ед.');
title('Амплитудный спектр пилообразного сигнала');
xlim([0 fs/2]);