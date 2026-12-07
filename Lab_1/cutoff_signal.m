%% Задание 4
% Функция для создания сигнала с отсечкой
function signal_out = cutoff_signal(A, f, phi_deg, cutoff_angle, N)
    % Переводим фазу и угол в радианы
    phi_rad = phi_deg * pi / 180;
    cutoff_rad = cutoff_angle * pi / 180;
    
    % Частота дискретизации
    fs = 20 * f;
    
    % Время
    t = (0:N-1) / fs;
    
    signal_out = A * (cos(2 * pi * f * t + phi_rad) - cos(cutoff_rad));
     
    signal_out(signal_out < 0) = 0;
end
