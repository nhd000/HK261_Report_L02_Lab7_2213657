// Bai 1
clc;
disp(fft([20 5]));
disp(fft([3 2 5 1]));
// Bai 2
N = 9;
X = zeros(1,N);
X(1) = 3.1;
X(3) = 2.5+4.6*%i;
X(5) = -1.7+5.2*%i;
X(7) = 9.3+6.3*%i;
X(9) = 5.5-8*%i;
for k = [1 3 5 7]
    X(k+1) = conj(X(N-k+1));
end
disp(X([2 4 6 8]));
disp(max(abs(imag(ifft(X)))));
// Bai 3
N = 5;
X = [5 6 1 2 9];
k = 0:4;
disp(X(pmodulo(k-2,N)+1));
x = ifft(X);
g = exp(2*%i*%pi*2*k/N).*x;
disp(max(abs(X(pmodulo(k-2,N)+1)-fft(g))));
// Bai 4
y = real(ifft(fft([1 2 1 -1]).*fft([0 1/3 -1/3 1/3])));
disp(round(1e10*y)/1e10);
// Bai 5
n = 0:19;
x = sin(2*%pi*2*n/20);
X = fft(x);
X = X.*bool2s(abs(X)>1e-10);
disp(X);
clf();
subplot(2,1,1);
plot2d3(n,x);
subplot(2,1,2);
plot2d3(n,abs(X));
