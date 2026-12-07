function y = dtmf_generator(duration_s, amplitude, seq)
    fs = 8000; % Стандартная частота для телефонии
    % Таблица частот DTMF
    low_freq = [697, 770, 852, 941];
    high_freq = [1209, 1336, 1477, 1633];
    keys = ['1','2','3','A'; '4','5','6','B'; '7','8','9','C'; '*','0','#','D'];
    
    y = [];
    pause_dur = 0.1 * duration_s;
    
    for i = 1:length(seq)
        [r, c] = find(keys == seq(i));
        if isempty(r), continue; end
        
        t_tone = 0:1/fs:duration_s-1/fs;
        tone = amplitude * (sin(2*pi*low_freq(r)*t_tone) + sin(2*pi*high_freq(c)*t_tone));
        
        t_pause = 0:1/fs:pause_dur-1/fs;
        pause = zeros(1, length(t_pause));
        
        y = [y, tone, pause];
    end
end