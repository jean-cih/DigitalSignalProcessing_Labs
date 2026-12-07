%% Задание 3
% Функция для двустороннего амплитудного ограничителя
function output_signal = amplitude_limiter(input_signal, threshold_percent)
    % Находим максимальное абсолютное значение входного сигнала
    max_abs_value = max(abs(input_signal));
    
    % Вычисляем порог ограничения
    threshold = threshold_percent / 100 * max_abs_value;
    
    % Инициализация
    output_signal = input_signal;
    
    % Применяем ограничение
    output_signal(output_signal >= threshold) = threshold;
    output_signal(output_signal < -threshold) = -threshold;
end

