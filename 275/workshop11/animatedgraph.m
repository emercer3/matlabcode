phase = .2;
time = .05;

x = 1:.1:10;

for i = 1:100
    hold off
    plot(x, cos(x+phase))
    hold on
    plot(x(50), cos(x(50)+phase), 'ro')
    phase = phase + .2;
    pause(time)
end

