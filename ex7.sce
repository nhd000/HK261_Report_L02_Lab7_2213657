// Bai 7
clc;
function y = linconv_fft(x,g)
    L = length(x)+length(g)-1;
    y = real(ifft(fft([x zeros(1,L-length(x))]).*fft([g zeros(1,L-length(g))])));
endfunction
x = rand(1,7);
g = rand(1,12);
y = linconv_fft(x,g);
disp(length(y));
disp(max(abs(y-convol(x,g))));
