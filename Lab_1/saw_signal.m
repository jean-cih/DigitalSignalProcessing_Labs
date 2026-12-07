%% Задание 5
% Функция для создания пилообразного сигнала
function signal_out = saw_signal(FWS, time_period_ms, DC, num_periods)
    % Создаем один период пилообразного сигнала
    one_period = linspace(-FWS/2 + DC, FWS/2 + DC, time_period_ms);
    
    % Размножаем один период
    signal_out = repmat(one_period, 1, num_periods);
end
