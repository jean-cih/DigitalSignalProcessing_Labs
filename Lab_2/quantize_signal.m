%% Задание 1
function quantized_signal = quantize_signal(signal, bits)
    % Находим диапазон сигнала
    min_val = min(signal);
    max_val = max(signal);
    
    levels = 2^bits; 
    
    delta = (max_val - min_val) / (levels - 1);
    
    % Нормализуем сигнал
    normalized = (signal - min_val);
    
    level_indices = floor(normalized / delta);
    
    % Восстанавливаем квантованный сигнал
    quantized_signal = min_val + level_indices * delta + delta/2;
end