// Bai 6
clc;
function y = circconv_dft(x,g)
    y = real(ifft(fft(x).*fft(g)));
endfunction
function y = circconv_direct(x,g)
    N = length(x);
    y = zeros(1,N);
    for n = 0:N-1
        for m = 0:N-1
            y(n+1) = y(n+1) + x(m+1)*g(pmodulo(n-m,N)+1);
        end
    end
endfunction
g = [1 2 1 -1];
h = [0 1/3 -1/3 1/3];
disp(round(1e10*circconv_dft(g,h))/1e10);
disp(circconv_direct(g,h));
x = rand(1,16);
g = rand(1,16);
disp(max(abs(circconv_dft(x,g)-circconv_direct(x,g))));
