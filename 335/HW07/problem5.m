load handel
t=[0:(length(y)-1)] .'/Fs;
Vin = y;

num = [1];
den = [3.18*10^(-4), 1];

sys=tf(num,den);

Vout = lsim(sys, Vin, t);

sound(Vin, Fs);
% sound(Vout, Fs);