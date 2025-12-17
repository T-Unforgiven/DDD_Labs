clear all, close all, clc
% var5 lab1
%% task1
omega1 = pi/17;
omega2 = 2*pi;
omega3 = pi/(sqrt(22));
figure

n = 0:0.5:25;
x1 = sin(omega1*n);
subplot(2,2,1)
stem(n, x1)
xlabel('n');
ylabel('x1');
title('Синусоида №1')
grid on

n = -15:0.5:25;
x2 = sin(omega1*n);
subplot(2,2,2)
stem(n, x2)
xlabel('n');
ylabel('x2');
title('Синусоида №2')
grid on

n = -10:0.05:10;
x3 = cos(omega2*n);
subplot(2,2,3)
stem(n, x3)
xlabel('n');
ylabel('x3');
title('Косинусоида №1')
grid on

n = 0:0.5:50;
x4 = cos(omega3*n);
subplot(2,2,4)
stem(n, x4)
xlabel('n');
ylabel('x4');
title('Косинусоида №2')
grid on

%% task2
a1 = 1.6;
b1 = 8;
a2 = 1.1;
a3 = 1.4;
b3 = 328;
a4 = 4.6;
b4 = 7;
figure

n = 1:0.5:20;
x1 = a1*delta(n-b1);
subplot(2,2,1)
stem(n, x1)
xlabel('n');
ylabel('x1');
title('Последовательность №1')
grid on

n = -15:0.5:15;
x2 = a2*delta(n);
subplot(2,2,2)
stem(n, x2)
xlabel('n');
ylabel('x2');
title('Последовательность №2')
grid on

n = 300:0.5:350;
x3 = a3*unit_step(n-b3);
subplot(2,2,3)
stem(n, x3)
xlabel('n');
ylabel('x3');
title('Последовательность №3')
grid on

n = -10:0.5:0;
x4 = a4*unit_step(n+b4);
subplot(2,2,4)
stem(n, x4)
xlabel('n');
ylabel('x4');
title('Последовательность №4')
grid on

%% task3
f = 1400;
phi0 = pi/3;
A = 60;
Fd = 10000;
t0 = 0;
t1 = 5e-3; 
figure

[x,y] = d_sinusoid(A,f,phi0,Fd,t0,t1);
stem(x,y)
grid on

%% task4
a = 0.9;
figure

n = -10:0.5:100;
x1 = fading_exp(n,a);
stem(n,x1)
grid on

%% task5
r = 0.97;
tetta = pi/4;
figure

n = 0:0.5:100;
x = (r.^n).*(cos(tetta.*n)+1j.*sin(tetta.*n));
x1 = real(x);
x2 = imag(x);
x3 = abs(x);
subplot(2,2,1)
stem(n,x1)
grid on
title('Действительная часть')
subplot(2,2,2)
stem(n,x2)
grid on
title('Мнимая часть')
subplot(2,2,3)
stem(n,x3)
grid on
title('Модуль')
subplot(2,2,4)
plot(x2,x1)
title('Мнимая и действительная')
grid on

%% task6
omega1 = pi/8;
omega2 = pi/sqrt(11);
a = 1.2;
b = 0.97;
figure

n = 0:0.5:25;
x1 = complex_sinus(omega1*n);
subplot(2,2,1)
stem(n, x1)
xlabel('n');
ylabel('x1');
title('Синусоида №1')
grid on

n = -15:0.5:25;
x2 = complex_cosinus(omega1*n);
subplot(2,2,2)
stem(n, x2)
xlabel('n');
ylabel('x2');
title('Косинусоида №1')
grid on

n = -20:0.5:0;
x3 = (a.^n).*complex_sinus(omega2*n);
subplot(2,2,3)
stem(n, x3)
xlabel('n');
ylabel('x3');
title('Синусоида №2')
grid on

n = 0:0.5:50;
x4 = (b.^n).*complex_cosinus(omega2*n);
subplot(2,2,4)
stem(n, x4)
xlabel('n');
ylabel('x4');
title('Косинусоида №2')
grid on




















