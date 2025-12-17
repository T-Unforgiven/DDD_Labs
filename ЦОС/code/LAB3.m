clear all, close all, clc

%% task1
t = 0:1:63;
x = sin(0.1*t) + 0.7.*sin(3*t) + 2.*cos(t);

X1 = my_DFT(x);
X2 = fft(x);
X2 = X2(1:1:33);
omega = 0:1:length(X1)-1;
subplot(211);
plot(omega, real(X1), "Color", "r");
grid on
title("Собственная функция ДПФ");
xlabel("omega");
ylabel("real(X_1)");
subplot(212);
plot(omega, real(X2));
grid on
title("Встроенная функция ДПФ");
xlabel("omega");
ylabel("real(X_2)");
figure
subplot(211);
plot(omega, imag(X1), "Color", "r");
grid on
title("Собственная функция ДПФ");
xlabel("omega");
ylabel("imag(X_1)");
subplot(212);
plot(omega, imag(X2));
grid on
title("Встроенная функция ДПФ");
xlabel("omega");
ylabel("imag(X_2)");

%% task2
X2 = fft(x);
[CA, SA] = SinCosAmps(X2)

%% task3
N = 16;
n = 0:N-1;
x_origin = -sin(pi * n / N) + 0.7.*sin(pi * n / N) - 2.*cos(pi * n / N);
X = fft(x_origin);

[cA, sA] = SinCosAmps(X);
x__ = sinthesize(cA, sA, N);
figure
subplot(211);
plot(n, x_origin);
grid on
title("Исходный сигнал");
xlabel("n");
ylabel("x_{origin}(n)");
subplot(212);
plot(n, x__);
grid on
title("Восстановленный сигнал");
xlabel("n");
ylabel("x_{sinthesize}(n)");

%% task4
[Mk, phik] = Harmonic_DFT(X);
n = 1 : 1 : (N / 2 + 1);
figure
subplot(211);
stem(n, Mk);
grid on
title("Амплитудный спектр сигнала");
xlabel("k");
ylabel("M_k");

subplot(212);
stem(n, phik);
grid on
title("Фазовый спектр сигнала");
xlabel("k");
ylabel("\phi_k");

%% task5
x_ = sinthesize_Harmonic_DFT(Mk, phik, N);
n = 0 : N - 1;
figure
subplot(211);
plot(n, x_origin);
grid on
title("Исходный сигнал");
xlabel("n");
ylabel("x_{origin}(n)");
subplot(212);
plot(n, x_);
grid on
title("Восстановленный сигнал");
xlabel("n");
ylabel("x_{syn}(n)");

%% task8
t = 0 : 0.01 : 0.5 - 0.01;
U_otc = 0.7;
x = 0.5 * sin(2 * 3.1415 * 10 * t);
y = zeros(length(x));
y = ((x > 0) & (x <= U_otc)) .* (U_otc .* (x ./ U_otc) .^ 2);
X = fft(x);
[Mkx, phikx] = Harmonic_DFT(X);
Y = fft(y);
[Mky, phiky] = Harmonic_DFT(Y);
k = 0 : 1 : length(t) / 2;
k = k';
figure
hold on;
plot(t, x);
plot(t, y);
grid on
hold off;
title("Сигнал");
legend("Входной сигнал", "Выходной сигнал");
xlabel("t, c");
ylabel("U, В");
figure
hold on;
stem(k, Mkx);
stem(k, Mky);
grid on
hold off;
title("Амплитудный спектр");
legend("Входной амплитудный спектр", "Выходной амплитудный спектр");
xlabel("k");
ylabel("M_k");
figure
hold on;
stem(k, phikx);
stem(k, phiky);
grid on
hold off;
title("Фазовый спектр");
legend("Входной фазовый спектр", "Выходной фазовый спектр");
xlabel("k");
ylabel("\phi_k");




















