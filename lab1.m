clear;clc;close all;
%параметры
Um = 1; % амплитуда
f = 100 ; % частота 
phase_deg = 30; % нач фаза (градусы)
fs = 20* f; % частота дискретизации
T = 1;% длительность сигнала (с)

%1 пункт
t = 0 : 1/fs : T -1/fs; % временной вектор с частотой дискретизации 2000
N = length(t)  %количество отсчётов 
figure('Name', 'Пункт 1: гармонич сигнал');
s = Um*cos(f*t+deg2rad(phase_deg)); % гармоник сигнал
plot(t,s,'r'); ylim([-Um;Um]); % лимит по Y (по-сути бесполезная штука в данном случае , т.к в любом случае ограничивается Um
grid on; % сетка на графике дорого богато 

% 2 пункт
w = hamming(N)';
x_windowed = x.* w;

% БПФ
X = fft(x_windowed);
f_axis = (0:N-1) * (fs / N);

% Обрезаем до частоты Найквиста (половина спектра)
half_N = floor(N/2);
f_half = f_axis(1:half_N);
X_half = abs(X(1:half_N));

figure('Name', 'Задание 2');
plot(f_half, X_half);
title('Амплитудный спектр (окно Хэмминга)');
xlabel('Частота, Гц'); ylabel('Амплитуда');
grid on;

% 3 пункт
figure('Name', 'Пункт 3: Спектр ограниченного сигнала (50%)');
threshold= [75,50,30]; % ну 3 ограничения
s_limited = cell(1,length(threshold)); %массив 1x3 
subplot(3,2,1);
plot(t, s); title('Исходный сигнал'); grid on;
for i = 1: length(threshold)
    s_limited{i} = limit_amplitude(s,threshold(i)); 
    subplot(3,2,1+i);
    plot(t, s_limited{i} , 'r'); grid on;
end

S_lim = fft(s_limited{2}) / N; % для 50 % т.к threshold 2 элемент это 50
S_lim = S_lim(1:N/2+1); % только первая половина
S_lim(2:end-1) = 2 * S_lim(2:end-1); %отрицат значения переносятся 
subplot(3,2,5);
plot(f_ax, abs(S_lim)); xlim([0, fs/2]); grid on;

% 4 пункт
offsetAngles = [0,30,60]; % углы отсечки

figure('Name','Пункт 4 : Сигналы с разными углами отсечки');
hold on;
colors = {'b','r','g'}; % ну цвета
for i = 1:length(offsetAngles)
    s_offset =genGarmSig(Um,...
        f,...
        phase_deg,...
        offsetAngles(i),...
        N);
    plot(t,s_offset,"Color",colors{i});
end
grid on;

% 6 пункт
T2 = 0.3; % длит
Um2 = 1; % апли
str = '123'; %строка

y = DTMFgen(T2,Um2,str);
fs = 8000;
t = (0:length(y)-1)/fs;

figure('Name','DTMF-сигнал');
plot(t,y);
grid on;

sound(y,fs);

