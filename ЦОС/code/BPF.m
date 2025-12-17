function X = BPF(x)
    N = length(x);
    if N == 1
        X = x;
        return;
    end
    even = BPF(x(1:2:N));
    odd = BPF(x(2:2:N));
    Wn = exp(-2i*pi*(0:N/2-1)/N);
    X = zeros(1, N);
    X(1:N/2) = even + Wn .* odd;
    X(N/2+1:N) = even - Wn .* odd;
end