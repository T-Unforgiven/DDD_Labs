function [cA, sA] = SinCosAmps(X)
    X = X(:);
    N = length(X);
    M = N/2 + 1;
    
    cA = zeros(M, 1);
    sA = zeros(M, 1);

    k = 0:N/2;
    cA = 2 * real(X(k+1)) / N;
    sA = -2 * imag(X(k+1)) / N;
    cA(1) = cA(1) / 2;      
    sA(1) = 0;               
    cA(M) = cA(M) / 2;      
    sA(M) = 0;             
end