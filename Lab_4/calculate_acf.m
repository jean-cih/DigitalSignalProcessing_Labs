%% Задание 2
function acf = calculate_acf(x)
    N = length(x);
    acf = zeros(1, N+1);
    
    for k = 0:N-1
        acf(k+1) = sum(x(1:N-k) .* x(1+k:N));
    end
    
    acf = acf / acf(1);
end