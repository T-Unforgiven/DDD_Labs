function [Y] = my_DFT(x)
N = length(x);
Y = zeros(1,N/2+1);
k = 0;
while k < N/2 + 1
    n = 0;
    while n < N
        Y(k+1) = Y(k+1) + x(n+1).*exp((-1j*2*pi*k*n)/N);
        n = n+1;
    end
    k = k+1;
end
end