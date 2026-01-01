% values of variables
M = 1000;
m = 73000; % kg
k = 1.4*10^6; % N/m-rad
zeta = .01;
w = 0:.1:(2*sqrt(k/m));


ampl = @(w) M ./ sqrt( (k - m*w.^2).^2 + (2*zeta*w*m*sqrt(k/m)).^2 );
% outputampl = ampl(w);
% subplot(211)
% plot(w,outputampl);
% xlabel("rads/s")
% ylabel("amplitude")

phase = @(w) atan2( (2*zeta*w*sqrt(k/m)) , (k - m*w.^2) );
% outputpha = phase(w);
% hold on
% subplot(212)
% plot(w, outputpha);
% xlabel("rads/s")
% ylabel("Phase")

t = 0:.1:8.8;
z = @(t) ampl(4.4) * sin((4.4).*t + phase(4.4));
subplot(211)
plot(t, z(t));

f = @(t) 1000*sin(4.4.*t);
subplot(212)
plot(t, f(t))