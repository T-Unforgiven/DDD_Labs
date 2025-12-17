clear all, close all, clc

%% task1
N = 9;
fs = 10000;
fc = 2000;
Wn = fc / (fs/2);
[b, a] = butter(N, Wn, 'low');
figure
freqz(b, a, 1024, fs);
ax = findobj(gcf, 'Type', 'axes');
title(ax(1), 'АЧХ фильтра Баттерворта 9-го порядка');
xlabel(ax(1), "Частота");
ylabel(ax(1), "Амплитуда");
axis([0 8000 -300 10]);
title(ax(2), 'ФЧХ фильтра Баттерворта 9-го порядка');
xlabel(ax(2), "Частота");
ylabel(ax(2), "Фаза");
figure
zplane(b, a);
grid on
title('Диаграмма нулей и полюсов');
xlabel('Реальная часть');
ylabel('Мнимая часть');
figure
impulse_response = impz(b, a, 20);
stem(0:length(impulse_response)-1, impulse_response, 'filled');
grid on
title('Импульсная характеристика');
xlabel('Отсчеты');
ylabel('Амплитуда');

%% task2
Rp = 0.5;
[b, a] = cheby1(N, Rp, Wn, 'low');
figure
freqz(b, a, 1024, fs);
ax = findobj(gcf, 'Type', 'axes');
title(ax(1), 'АЧХ фильтра Чебышева 9-го порядка');
xlabel(ax(1), "Частота");
ylabel(ax(1), "Амплитуда");
title(ax(2), 'ФЧХ фильтра Чебышева 9-го порядка');
xlabel(ax(2), "Частота");
ylabel(ax(2), "Фаза");
axis([0 8000 -300 10]);
figure
zplane(b, a);
grid on
title('Диаграмма нулей и полюсов');
xlabel('Реальная часть');
ylabel('Мнимая часть');
impulse_response = impz(b, a, 20);
figure
stem(0:length(impulse_response)-1, impulse_response, 'filled');
grid on
title('Импульсная характеристика');
xlabel('Отсчеты');
ylabel('Амплитуда');

%% task3
Rs = 30;
[b, a] = ellip(N, Rp, Rs, Wn, 'low');
figure
freqz(b, a, 1024, fs);
ax = findobj(gcf, 'Type', 'axes');
title(ax(1), 'АЧХ эллиптического фильтра 9-го порядка');
xlabel(ax(1), "Частота");
ylabel(ax(1), "Амплитуда");
title(ax(2), 'ФЧХ эллиптического фильтра 9-го порядка');
xlabel(ax(2), "Частота");
ylabel(ax(2), "Фаза");
axis([0 8000 -300 10]);
figure
zplane(b, a);
grid on
title('Диаграмма нулей и полюсов');
xlabel('Реальная часть');
ylabel('Мнимая часть');
impulse_response = impz(b, a, 20);
figure
stem(0:length(impulse_response)-1, impulse_response, 'filled');
grid on
title('Импульсная характеристика');
xlabel('Отсчеты');
ylabel('Амплитуда');

%% task4
Wstop = 0.86;  
Wpass = 0.9; 
Rp = 0.11;   
Rs = 57;
[n_butter, Wn_butter] = buttord(Wpass, Wstop, Rp, Rs);
[n_cheby1, Wn_cheby1] = cheb1ord(Wpass, Wstop, Rp, Rs);
[n_cheby2, Wn_cheby2] = cheb2ord(Wpass, Wstop, Rp, Rs);
[n_ellip, Wn_ellip] = ellipord(Wpass, Wstop, Rp, Rs);
fprintf(['Вычисленные порядки фильтров\n' ...
    'Баттерворта: %d,\nЧебышевский типа 1: %d,\nЧебышевский типа 2: %d,\nЭллиптический: %d.\n'], ...
    n_butter, n_cheby1, n_cheby2, n_ellip);

%% task5
N = 5;
fs = 16000;
fc = 5000;
Wn = fc / (fs/2);
Rp = 0.5;
Rs = 30;
[b, a] = butter(N, Wn, 'low');
my_round(a, b, 4, "фильтра Баттерворта", fs);
my_round(a, b, 2, "фильтра Баттерворта", fs);
[b, a] = cheby1(N, Rp, Wn, 'low');
my_round(a, b, 4, "фильтра Чебышева 1", fs);
my_round(a, b, 2, "фильтра Чебышева 1", fs);
[b, a] = ellip(N, Rp, Rs, Wn, 'low');
my_round(a, b, 4, "эллиптического фильтра", fs);
my_round(a, b, 2, "эллиптического фильтра", fs);
























