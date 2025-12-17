function [Mk, phik] = Harmonic_DFT(X)
    X = X(:);
    N = length(X);
    
    M = N/2 + 1;
    k = 0:N/2;
    Mk = 2 * abs(X(k+1)) / N;
    phik = angle(X(k+1));
    Mk(1) = Mk(1) / 2;
    Mk(M) = Mk(M) / 2;
end