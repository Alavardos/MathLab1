function y = genGarmSig(Um, f, phase_deg, offset_deg, N)
   fs = f*20;
   t = (0:N-1)/fs;
   y = Um*cos(f*t+deg2rad(phase_deg+offset_deg));
end