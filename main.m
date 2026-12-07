clear; clc ; close all;
% Параметры
f = 50;             % Частота сигнала, Гц
fs = 20 * f;        % Частота дискретизации, Гц
A = 1.0;            % Амплитуда
phi = 30;           % Начальная фаза, градусы
N = 2048;            % Количество отсчетов

%%1 пункт
t = (0:N-1) / fs;   % Временной вектор
x = A * sin(2*pi*f*t + deg2rad(phi));

figure('Name', 'Задание 1');
plot(t, x);
title('Временная реализация гармонического сигнала');
xlabel('Время, с'); ylabel('Амплитуда');
xlim([0 max(t)]);
ylim([-1.1 1.1]);
grid on;


% --- ИЗМЕНЕНИЕ 2: Нормировка и окно Хэмминга ---
w = hamming(N)';    % Окно Хэмминга
x_windowed = x .* w;

% БПФ
X = fft(x_windowed);

% Нормировка амплитудного спектра:
X_mag = abs(X) * 2 / sum(w); 

% Ось частот (от 0 до частоты Найквиста)
f_axis = (0:N-1) * (fs / N);
half_N = floor(N/2) + 1; % +1 чтобы захватить саму частоту Найквиста
f_half = f_axis(1:half_N);
X_half = X_mag(1:half_N);

% --- Вывод графика ---
figure('Name', 'Задание 2 - Нормированный спектр');
plot(f_half, X_half);
title('Амплитудный спектр (окно Хэмминга, N=2048)');
xlabel('Частота, Гц'); 
ylabel('Амплитуда (нормированная)');
grid on;
xlim([0, fs/2]); % Ограничиваем ось X частотой Найквиста (500 Гц)

%%3 пункт
% Функция ограничителя

thresh_75 = limit_signal(x, 75);
thresh_50 = limit_signal(x, 50);
thresh_30 = limit_signal(x, 30);

figure('Name', 'Задание 3 - Ограничение');
subplot(2,2,1); plot(t, x); title('Исходный сигнал'); grid on;
subplot(2,2,2); plot(t, thresh_75); title('Порог 75%'); grid on; xlim([0 max(x)+0.2]);
subplot(2,2,3); plot(t, thresh_50); title('Порог 50%'); grid on; xlim([0 max(x)+0.2]);
subplot(2,2,4); plot(t, thresh_30); title('Порог 30%'); grid on; xlim([0 max(x)+0.2]);
disp("Для 75% максимальное");
max(thresh_75)
disp("Для 50% максимальное");
max(thresh_50)
disp("Для 30% максимальное");
max(thresh_30)
disp("Основ сигнал максимальное");
max(x)

% Спектр для порога 50%
X_50 = fft(thresh_50 .* w);
figure('Name', 'Задание 3 - Спектр');
plot(f_half, abs(X_50(1:half_N)));
title('Спектр сигнала после ограничения (50%)');
xlabel('Частота, Гц'); ylabel('Амплитуда');
grid on;

%%4 пункт
N_cut = 200;
y_cut1 = signal_with_cutoff(1, 50, 0, 30, N_cut);
y_cut2 = signal_with_cutoff(1, 50, 0, 60, N_cut);
y_cut3 = signal_with_cutoff(1, 50, 0, 90, N_cut);
t_cut = (0:N_cut-1) / (20*50);

figure('Name', 'Задание 4 - Отсечка');
plot(t_cut, y_cut1, 'r', t_cut, y_cut2, 'g', t_cut, y_cut3, 'b');
legend('30°', '60°', '90°');
title('Сигналы с разными углами отсечки');
xlabel('Время, с'); ylabel('Амплитуда');
grid on;

% пункт 6 
% Демонстрация
seq = '123A';
y_dtmf = dtmf_generator(0.1, 1.0, seq); % 100 мс для графика
figure('Name', 'Задание 6 - DTMF');
plot((0:length(y_dtmf)-1)/8000, y_dtmf);
title(['DTMF последовательность: ', seq]); xlabel('Время, с'); grid on;

% Воспроизведение
y_sound = dtmf_generator(0.3, 1.0, seq);
sound(y_sound, 8000);