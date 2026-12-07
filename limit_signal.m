function y = limit_signal(sig, percent)
    T = max(abs(sig)) * percent / 100;  % Считаем порог ОДИН раз
    y = min(max(sig, -T),T);           % Ограничиваем
end