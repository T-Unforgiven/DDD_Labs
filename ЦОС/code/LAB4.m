clear all, close all, clc

%% task1
pi = 3.1415;
n = 0:1:127;
x1 = 0.5 * sin(2 * pi * 3 .* n ./ 128);
x2 = 0.5 * sin(2 * pi * 30 .* n ./ 128);
x3 = 0.3 * cos(2 * pi * 6 .* n ./ 128) + cos(2 * pi * 10 .* n ./ 128);
[P1, P_dB1] = calc_power(x1)
[P2, P_dB2] = calc_power(x2)
[P3, P_dB3] = calc_power(x3)

%% task2
xk1 = fft(x1);
xk2 = fft(x2);
xk3 = fft(x3);
[Pxx1, Pa1] = periodogramma_my(xk1);
[Pxx2, Pa2] = periodogramma_my(xk2);
[Pxx3, Pa3] = periodogramma_my(xk3);
hold on;
stem(n, Pxx1);
stem(n, Pxx2);
stem(n, Pxx3);
grid on
hold off;
title("Периодограмма сигналов");
xlabel("k");
ylabel("P_{xxk}");
legend(sprintf('P_{a1} = %.3f', Pa1), ...
        sprintf('P_{a2} = %.3f', Pa2), ...
        sprintf('P_{a3} = %.3f', Pa3));

%% task3
n = [0 : 1 : 511];
r = rand(1, 512)';
A = [0 : 0.01 : 0.48];
xs1 = 0.4 * cos(2 * pi * 9 .* n ./ 128);
xn1 = kron(r, A);
SNR = SNR_dB(xs1, xn1);
plot(A, SNR);
grid on
title("Отношение сигнал/шум в зависимости от А");
xlabel("A");
ylabel("Отношение сигнал/шум");
axis([0 0.5 -0.1 80]);

%% task4
N_TOTAL = 4096;     
NSAMP = 512;       
NSHIFT = 256;        
b = [0.00482434 0 -0.0192973 0 0.02894606 0 -0.0192973 0 0.00482434];
a = [1 -2.06958023 3.99771255 -4.3894077 4.45285533 -2.9060422 1.75168470 -0.5862147 0.18737949];
rng(42); 
white_noise = randn(1, N_TOTAL);
filtered_signal = filter(b, a, white_noise);
[psd_avg, f] = averaged_periodogram(filtered_signal, NSAMP, NSHIFT);
plot(f, psd_avg);
grid on
title("СПМ сигнала на выходе фильтра");
xlabel("f");
ylabel("СПМ cигнала")

%% task6
figure
threshold = -20;
n = 0:1:127;
r = rand(1, 128);
A = 0.7;
x1 = cos(2*pi*8.*n./128)+A.*r;
[x_v, x_u] = vu_separate_vectorized(x1, length(n), threshold);
plot(n, x1);
grid on
title("Зашумленный сигнал");
figure
plot(n, x_u, "r");
hold on;
plot(n, x_v, "g");
grid on
title("Сепарация сигнала");
legend("x_{невокал}", "x_{вокал}");
hold off;


























