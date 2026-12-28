%% Лабораторная 4 - Случайные числа

%% Задание 1
N = 50;
m = 64;
a = 29;       
r0 = 1;       

x = generate_seq(N, a, m, r0);

figure;
stem(0:N-1, x, 'filled');
xlabel('Номер отсчета');
ylabel('Значение ПСЧ');
title('Последовательность ПСЧ');

% период
period = find(x(2:end) == x(1), 1);
fprintf('Период последовательности: %d\n', period);

%% Задание 2
acf1 = calculate_acf(x);

figure('Name', 'Задание 2 - АКФ', 'NumberTitle', 'off');
stem(0:N, abs(acf1), 'filled');
xlabel('Сдвиг k');
ylabel('АКФ');
title('Апериодическая АКФ');


%% Задание 3
N = 1000;
a = 1111;   

seq2 = generate_seq(N, a, m, r0);
acf2 = calculate_acf(seq2);

figure('Name', 'Задание 3 - АКФ', 'NumberTitle', 'off');
plot(0:N, abs(acf2), 'g-');
xlabel('Сдвиг k');
ylabel('АКФ');
title('Апериодическая АКФ');
xlim([0 100]);


%% Задание 4

m = 611235; a = 29; r0 = 1;

x3 = generate_seq(N, a, m, r0); 
interv = linspace(-1.5, 1.5, 61);

figure;
histogram(x3, interv, 'Normalization', 'pdf');
xlim([-1.5 1.5]);
xlabel('Значение ПСЧ');
ylabel('ПРВ');
title('Гистограмма ПРВ (N = 1000)');

%% Задание 5

N_values = [100 1000 10000 100000];

figure;
for k = 1:length(N_values)
    seq = generate_seq(N_values(k), a, m, r0);
    x = seq(1:N_values(k));

    subplot(2, 2, k);
    histogram(x, interv, 'Normalization', 'pdf');
    xlabel('Значение ПСЧ');
    ylabel('ПРВ');
    title(['Гистограмма ПРВ, N = ', num2str(N_values(k))]);
    xlim([-1.5 1.5]);
end


%% Задание 6
N = 100000;
M = 5000;
a = 11111; 
m = 611235; 
r0 = 5; 

seq6 = generate_seq(N, a, m, r0);
K = N / M;

blocks = reshape(seq6, K, M);
y_normal = sum(blocks, 1) * sqrt(3 / K);

fprintf('Мат. ожидание: %.4f\n', mean(y_normal));
fprintf('Дисперсия:     %.4f\n', var(y_normal));

figure('Name', 'Задание 6', 'NumberTitle', 'off');
histogram(y_normal, 'Normalization', 'probability');
%plot(y_normal, '.');
title('Сформированная последовательность ПСЧ');


%% Задание 7

r0 = 5;
m2 = 2^31 - 1;                   % большой модуль, чтобы не было повторов
a2 = 16807;                   % сколько нормальных чисел
K_values = [2 5 10 19];             % число слагаемых

seq = generate_seq(max(K_values)*N, a2, m2, r0); 

interv = linspace(-4, 4, 41);
xx = -4:0.01:4;

figure;
for k = 1:length(K_values)
    K = K_values(k);

    yk = sum(reshape(seq(1:K*N), K, N), 1) / sqrt(K/3);

    mx = mean(yk);                                        % мат. ожидание выборки
    D = var(yk);                                          % дисперсия выборки
    p_n = exp(-(xx - mx).^2 / (2*D)) / sqrt(2*pi*D);      % нормальная ПРВ

    subplot(2,2,k);
    histogram(yk, interv, 'Normalization', 'pdf');
    hold on;
    plot(xx, p_n, 'r', 'LineWidth', 1.5);
    hold off;
    xlabel('значение');
    ylabel('ПРВ');
    title(['число слагаемых ', num2str(K)]);
    xlim([-4 4]);
end

%% Задание 8
% Делим массив на две независимые выборки по L = 2500 элементов
M = 5000;
norm_seq = generate_seq(M, a, m, r0);

L = M / 2;
X1 = norm_seq(1:L);
X2 = norm_seq(L+1:M);

% Массив из L=2500 ПСЧ, распределенных по закону Рэлея
rayleigh_seq = sqrt(X1.^2 + X2.^2);

%% Задание 9

% Эталонная ПРВ Рэлея
sigma = 1;
x_ref = linspace(0, 4, 31);
pdf_ref = (x_ref / sigma^2) .* exp(-x_ref.^2 / (2 * sigma^2));

edges = linspace(0, 4, 31);

figure('Name', 'Распределение Рэлея', 'Color', 'w');
histogram(rayleigh_seq, edges, 'Normalization', 'pdf');
hold on;
plot(x_ref, pdf_ref, 'r-', 'LineWidth', 2);
title('Сравнение гистограммы ПРВ с эталонным распределением Рэлея');
xlabel('Значение случайной величины, x');
ylabel('Плотность вероятности, w(x)');
legend('Экспериментальная гистограмма (L = 2500)', 'Эталонная ПРВ Рэлея (\sigma = 1)');
xlim([0, 4]);
hold off;
