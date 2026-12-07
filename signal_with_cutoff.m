function y = signal_with_cutoff(A, f, phi_deg, theta_deg, N)
    % Частота дискретизации в 20 раз выше частоты сигнала (по условию)
    fs = 20 * f;
    t = (0:N-1) / fs;
    
    % Переводим углы в радианы
    phi = deg2rad(phi_deg);
    theta = deg2rad(theta_deg);
    
    % Текущая фаза сигнала
    phase = 2*pi*f*t + phi;
    
    % Инициализируем массив нулями
    y = zeros(1, N);
    
    % Находим индексы, где фаза попадает в угол отсечки
    % (учитываем, что фаза может быть больше 2*pi, поэтому берем модуль)
    in_cutoff = abs(mod(phase + pi, 2*pi) - pi) <= theta;
    
    % Считаем сигнал только для этих индексов
    % Формула косинусоидального импульса с отсечкой:
    y(in_cutoff) = A * (cos(phase(in_cutoff)) - cos(theta));
    
end