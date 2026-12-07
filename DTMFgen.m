function y = DTMFgen(T,Um,str)
  fs = 8000;

  t_tone = 0 : 1/fs : T-1/fs; % время одного тона
  
  t_pause = 0:1/fs:(0.1*T) - 1/fs; % время паузы

  f_row = [697, 770, 852, 941];

  f_col = [1209, 1336, 1477, 1633];

    % Карта символов (стандартная раскладка DTMF)
    % 1 2 3 A
    % 4 5 6 B
    % 7 8 9 C
    % * 0 # D
    symbols = '123A456B789C*0#D';

   y = []; 
   for i = 1 : length(str)
       ch =str(i);
       idx = find(symbols == ch);
       
       row_idx = ceil(idx/4); % округляем до ближайшего целого
       col_idx = mod(idx-1,4)+1; % перебор от 1 до 4 

       f1 = f_row(row_idx); % низк частота
       f2 = f_col(col_idx); % высокая чат
        
       tone = Um*(cos(2*pi*f1*t_tone)+cos(2*pi*f2*t_tone)); 
       pause_sig = zeros(1,length(t_pause)); % массив нулей
       y= [y,tone,pause_sig]; % добавляем тон и паузу 
   end
end