function x = OBPF(X)
    N = length(X);
    x_conj = BPF(conj(X));
    x = conj(x_conj) / N;
end