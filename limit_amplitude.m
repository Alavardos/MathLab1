function y = limit_amplitude(x,threehold_percent)
max_val = max(abs(x));
threehold = max_val*(threehold_percent*100);
y = x;
y(y > threehold)  = threehold; % срез верхушек 
y(y < threehold) = -threehold; % срез низов
end