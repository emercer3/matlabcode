% values of variables
M = 10; % N-m
I = 25; % kg-m^2
k = 1000; % N/m-rad
z = .02;
w = 0:.1:(2*sqrt(k/I));


% bode([10])

ampl = @(w) M ./ sqrt( (k - I*w.^2).^2 + (2*z*w*sqrt(k/I)).^2 );
outputampl = ampl(w);
subplot(211)
plot(w,outputampl);
xlabel("rads/s")
ylabel("amplitude")

phase = @(w) atan2( (2*z*w*sqrt(k/I)) , (k - I*w.^2) );
outputpha = phase(w);
hold on
subplot(212)
plot(w, outputpha);
xlabel("rads/s")
ylabel("Phase")