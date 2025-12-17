clear all, close all, clc

%% task1
N = 31;
w0 = 0.6;
M = (N - 1) / 2;
n = floor(-M) : floor(M);

L = 1024;
IdealW = 0 : 1/L : (L - 1) / L;
IdealH = zeros(L, 1);
IdealH(1 : w0 * L + 1) = 1;
h = w0 * sinc(w0 * n);
w = rectwin(N);
h = h .* w';
[H, wi] = freqz(h, 1, L);
figure;
plot(wi/pi, abs(H), 'k'); hold on;
plot(IdealW, IdealH, 'b--');
grid on;
title('АЧХ')
figure;
plot(wi/pi, 20 * log10(abs(H)), 'k');
grid on; zoom on;
title('АЧХ логарифмич.')
figure;
impz(h, 1);
grid on;
figure;
zplane(h, 1);
grid on; 

%% task2
N = 32;
w0 = 0.6;
M = (N - 1) / 2;
n = floor(-M) : floor(M);

L = 1024;
IdealW = 0 : 1/L : (L - 1) / L;
IdealH = zeros(L, 1);
IdealH(1 : w0 * L + 1) = 1;
h = w0 * sinc(w0 * n);
w = rectwin(N);
h = h .* w';
[H, wi] = freqz(h, 1, L);
figure;
plot(wi/pi, abs(H), 'k'); hold on;
plot(IdealW, IdealH, 'b--');
grid on;
title('АЧХ')
figure;
plot(wi/pi, 20 * log10(abs(H)), 'k');
grid on; zoom on;
title('АЧХ логарифмич.')
figure;
impz(h, 1);
grid on;
figure;
zplane(h, 1);
grid on; 

%% task3
%hehe

%% task4
N = 31;
w0 = 0.6;
M = (N - 1) / 2;
n = floor(-M) : floor(M);

L = 1024;
IdealW = 0 : 1/L : (L - 1) / L;
IdealH = zeros(L, 1);
IdealH(1 : w0 * L + 1) = 1;
h = w0 * sinc(w0 * n);
w = triang(N);
h = h .* w';
[H, wi] = freqz(h, 1, L);
figure;
plot(wi/pi, abs(H), 'k'); hold on;
plot(IdealW, IdealH, 'b--');
grid on;
title('АЧХ triang')
figure;
plot(wi/pi, 20 * log10(abs(H)), 'k');
grid on; zoom on;
title('АЧХ логарифмич. triang')
figure;
impz(h, 1);
grid on;
figure;
zplane(h, 1);
grid on; 

N = 31;
w0 = 0.6;
M = (N - 1) / 2;
n = floor(-M) : floor(M);

L = 1024;
IdealW = 0 : 1/L : (L - 1) / L;
IdealH = zeros(L, 1);
IdealH(1 : w0 * L + 1) = 1;
h = w0 * sinc(w0 * n);
w = hamming(N);
h = h .* w';
[H, wi] = freqz(h, 1, L);
figure;
plot(wi/pi, abs(H), 'k'); hold on;
plot(IdealW, IdealH, 'b--');
grid on;
title('АЧХ hamming')
figure;
plot(wi/pi, 20 * log10(abs(H)), 'k');
grid on; zoom on;
title('АЧХ логарифмич. hamming')
figure;
impz(h, 1);
grid on;
figure;
zplane(h, 1);
grid on; 

N = 31;
w0 = 0.6;
M = (N - 1) / 2;
n = floor(-M) : floor(M);

L = 1024;
IdealW = 0 : 1/L : (L - 1) / L;
IdealH = zeros(L, 1);
IdealH(1 : w0 * L + 1) = 1;
h = w0 * sinc(w0 * n);
w = blackman(N);
h = h .* w';
[H, wi] = freqz(h, 1, L);
figure;
plot(wi/pi, abs(H), 'k'); hold on;
plot(IdealW, IdealH, 'b--');
grid on;
title('АЧХ blackman')
figure;
plot(wi/pi, 20 * log10(abs(H)), 'k');
grid on; zoom on;
title('АЧХ логарифмич. blackman')
figure;
impz(h, 1);
grid on;
figure;
zplane(h, 1);
grid on; 

%% task5
N = 31;
w0 = 0.6;
beta = 1.9;
M = (N - 1) / 2;
n = floor(-M) : floor(M);

L = 1024;
IdealW = 0 : 1/L : (L - 1) / L;
IdealH = zeros(L, 1);
IdealH(1 : w0 * L + 1) = 1;
h = w0 * sinc(w0 * n);
w = kaiser(N, beta);
h = h .* w';
[H, wi] = freqz(h, 1, L);
figure;
plot(wi/pi, abs(H), 'k'); hold on;
plot(IdealW, IdealH, 'b--');
grid on;
title('АЧХ kaiser')
figure;
plot(wi/pi, 20 * log10(abs(H)), 'k');
grid on; zoom on;
title('АЧХ логарифмич. kaiser')
figure;
impz(h, 1);
grid on;
figure;
zplane(h, 1);
grid on;

%% task6

N = 57; 

f1 = 0.25; 
f1_pass = [0, f1];

f2_start = 0.4;
f2_end = 0.6;   
f2_pass = [f2_start, f2_end];

gain_pass1 = 1;  
gain_pass2 = 0.5; 

n = -(N-1)/2 : (N-1)/2;  

h_ideal = zeros(size(n));

for i = 1:length(n)
    if n(i) == 0
        h_ideal(i) = 2 * f1 * gain_pass1;
    else
        h_ideal(i) = gain_pass1 * sin(2*pi*n(i)*f1) / (pi*n(i));
    end
end

h_bpf = zeros(size(n));
for i = 1:length(n)
    if n(i) == 0
        h_bpf(i) = 2 * (f2_end - f2_start);
    else
        h_bpf(i) = (sin(2*pi*n(i)*f2_end) - sin(2*pi*n(i)*f2_start)) / (pi*n(i));
    end
end

h_ideal = h_ideal + gain_pass2 * h_bpf;

window = hamming(N)';  

w_symmetric = zeros(size(n));
for i = 1:length(n)
    idx = n(i) + (N-1)/2 + 1; 
    if idx >= 1 && idx <= N
        w_symmetric(i) = window(round(idx));
    end
end

h_windowed = h_ideal .* w_symmetric;

b = ifftshift(h_windowed); 

N_fft = 2048; 
[H, w] = freqz(b, 1, N_fft);
f = w/pi; 

magnitude = abs(H);

ideal_mag = zeros(size(f));
for i = 1:length(f)
    if f(i) >= f1_pass(1) && f(i) <= f1_pass(2)
        ideal_mag(i) = gain_pass1;
    elseif f(i) >= f2_pass(1) && f(i) <= f2_pass(2)
        ideal_mag(i) = gain_pass2;
    else
        ideal_mag(i) = 0;
    end
end

figure('Position', [100, 100, 1400, 900], 'Name', 'Многополосный КИХ-фильтр (аналитический метод)');

subplot(2, 3, 1);
plot(f, ideal_mag, 'r--', 'LineWidth', 2, 'DisplayName', 'Идеальная АЧХ');
hold on;
plot(f, magnitude, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Реализованная АЧХ');
xlabel('Нормализованная частота (×π рад/отсчет)');
ylabel('Коэффициент передачи');
title(sprintf('АЧХ фильтра (N=%d, окно Хэмминга)', N));
legend('Location', 'best');
grid on;
xlim([0, 1]);
ylim([-0.1, 1.2]);

y_lim = ylim;
patch([f1_pass(1), f1_pass(2), f1_pass(2), f1_pass(1)], ...
      [y_lim(1), y_lim(1), y_lim(2), y_lim(2)], ...
      [0.9, 0.9, 0.8], 'FaceAlpha', 0.2, 'EdgeColor', 'none');
patch([f2_pass(1), f2_pass(2), f2_pass(2), f2_pass(2)], ...
      [y_lim(1), y_lim(1), y_lim(2), y_lim(2)], ...
      [0.8, 0.9, 0.8], 'FaceAlpha', 0.2, 'EdgeColor', 'none');
patch([f2_pass(1), f2_pass(1), f2_pass(2), f2_pass(2)], ...
      [y_lim(1), y_lim(2), y_lim(2), y_lim(1)], ...
      [0.8, 0.9, 0.8], 'FaceAlpha', 0.2, 'EdgeColor', 'none');
text(mean(f1_pass), 1.1, sprintf('Полоса 1\nK=1'), ...
     'HorizontalAlignment', 'center', 'FontWeight', 'bold');
text(mean(f2_pass), 0.6, sprintf('Полоса 2\nK=0.5'), ...
     'HorizontalAlignment', 'center', 'FontWeight', 'bold');

subplot(2, 3, 2);
mag_db = 20*log10(max(magnitude, 1e-6));
ideal_db = 20*log10(max(ideal_mag, 1e-6));

plot(f, ideal_db, 'r--', 'LineWidth', 2, 'DisplayName', 'Идеальная АЧХ');
hold on;
plot(f, mag_db, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Реализованная АЧХ');
xlabel('Нормализованная частота (×π рад/отсчет)');
ylabel('Коэффициент передачи, дБ');
title('АЧХ в логарифмическом масштабе');
legend('Location', 'best');
grid on;
xlim([0, 1]);
ylim([-100, 5]);

subplot(2, 3, 3);
stem(0:N-1, b, 'filled', 'LineWidth', 1.5, 'MarkerSize', 4);
xlabel('Отсчет, n');
ylabel('Амплитуда');
title('Импульсная характеристика фильтра');
grid on;
xlim([-1, N]);

subplot(2, 3, 4);
stem(n, h_ideal, 'filled', 'LineWidth', 1.5, 'MarkerSize', 4, 'Color', [0.2, 0.6, 0.2]);
xlabel('Отсчет, n (с центром в 0)');
ylabel('Амплитуда');
title('Идеальная импульсная характеристика (до окна)');
grid on;
xlim([-N/2, N/2]);

subplot(2, 3, 5);
stem(n, w_symmetric, 'filled', 'LineWidth', 1.5, 'MarkerSize', 4, 'Color', [0.85, 0.33, 0.1]);
xlabel('Отсчет, n (с центром в 0)');
ylabel('Амплитуда');
title('Окно Хэмминга (симметричное)');
grid on;
xlim([-N/2, N/2]);

subplot(2, 3, 6);
stem(n, h_windowed, 'filled', 'LineWidth', 1.5, 'MarkerSize', 4, 'Color', [0.5, 0.2, 0.7]);
xlabel('Отсчет, n (с центром в 0)');
ylabel('Амплитуда');
title('Импульсная характеристика после окна (до сдвига)');
grid on;
xlim([-N/2, N/2]);