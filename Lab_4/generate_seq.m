%% 1. Формирование ПСЧ
function r = generate_seq(N, a, m, r0)  
    r = zeros(1, N);
    r(1) = r0;
    
    for i = 2:N
        r(i) = mod(a * r(i-1), m);
    end
    
    r = 2 * (r / m) - 1;
end
