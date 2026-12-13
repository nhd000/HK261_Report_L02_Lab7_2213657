// Bai 8
clc;
x = rand(1,126);
g = rand(1,126);
yref = convol(x,g);
y2 = real(ifft(fft([x zeros(1,120)]).*fft([g zeros(1,120)])));
y3 = real(ifft(fft([x zeros(1,125)]).*fft([g zeros(1,125)])));
y4 = real(ifft(fft([x zeros(1,130)]).*fft([g zeros(1,130)])));
disp([length(yref) length(y2) length(y3) length(y4)]);
disp(max(abs(y2-yref(1:246))));
disp(max(abs(y3-yref)));
disp(max(abs(y4(1:251)-yref)));
disp([126^2 3*251^2+251 3*128*8+256]);
