clear all, close all, clc

Fs = 4000;
T = 1;               
N = 4096;            
t = (0:N-1)/Fs;           
x = sawtooth(2*pi*20*t);
plot(t, x, 'b-', 'LineWidth', 1.5);
grid on
title('Исходная дискретная последовательность');
xlabel('Время');
ylabel('Амплитуда');
xlim([0 0.1]);
X = BPF(x);
figure
X_amp = abs(X(1:N/2+1));
f = (0:N/2)*Fs/N;
plot(f, X_amp, 'r-', 'LineWidth', 1.5);
grid on
title('Амплитудный спектр сигнала');
xlabel('Частота');
ylabel('Амплитуда');
xlim([0 250]); 
ylim([0 500]); 
x = OBPF(X);
figure
plot(t, real(x), 'b-', 'LineWidth', 1.5); 
grid on
title('Восстановленная последовательность');
xlabel('Время');
ylabel('Амплитуда');
xlim([0 0.1]);