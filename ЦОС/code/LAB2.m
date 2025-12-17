clear all, close all, clc

%% task1
a = [1 0.06797 1.53499];
b = [0.67549 0.05196 1.35097];

H = tf(b,a);
z = zero(H)
p = pole(H)

%% task2
figure
N = 32;
x = [1, zeros(1,N-1)];
y = filter(b,a,x);
subplot(2,1,1);
stem(0:1:N-1, y)
grid on
title("filter");

my_y = transfer(b,a,x);
subplot(2,1,2);
stem(0:1:N-1, my_y)
grid on
title("my function");

%% task3
figure
A_z = [1, a(2:1:end)];
freq = roots(A_z);
coeffs = [1,1;freq(1),freq(2)]\[y(1);y(2)];
alpha = coeffs(1)
beta = coeffs(2)
i = 0;
while i < N
    h_freq(i+1) = alpha*freq(1)^i + beta*freq(2)^i;
    i = i+1;
end
stem(0:1:N-1, real(h_freq))
grid on
title("h(n)");

%% task4
figure
N = 32;
x = [1,1,1,1,1 zeros(1,N-5)];
y = filter(b,a,x);
stem(0:1:N-1, y)
grid on
title("u(n-n0), при n0 = 5");

%% task5
T = 2*(1/20);
fs = 440;
t = 0:1/fs:T-1/fs;
x = sawtooth(2*pi*20*t);

y = filter(b,a,x);
subplot(2,1,1);
stem(t, y)
grid on
title("sawtooth 20 Hz");

T = 10*(1/110);
fs = 440;
t = 0:1/fs:T-1/fs;
x = sawtooth(2*pi*110*t);

y = filter(b,a,x);
subplot(2,1,2);
stem(t, y)
grid on
title("sawtooth 110 Hz");

%% task6
figure
omega = 0:0.01:pi;
sum_up = b(1).*exp(1j.*omega.*0) + b(2).*exp(1j.*omega.*1) + b(3).*exp(1j.*omega.*2);
sum_bot = 1 + a(2).*exp(1j.*omega.*1) + a(3).*exp(1j.*omega.*2);
H = sum_up./sum_bot;
subplot(2,1,1);
plot(omega, H)
grid on
title("АЧХ по формуле");

phi = atan(imag(H)./real(H));
subplot(2,1,2);
plot(omega, phi)
grid on
title("ФЧХ по формуле");

%% task7
figure
s = size(omega);
s = s(2);
[H,w] = freqz(b,a,s);

subplot(2,1,1);
plot(omega, H)
grid on
title("АЧХ freqz");

subplot(2,1,2);
plot(omega, w)
grid on
title("ФЧХ freqz");








