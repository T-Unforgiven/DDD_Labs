function x = sinthesize(cA, sA, N)
    n = 0:N-1;
    k = (1:N/2-1)';
    x = cA(1) + cA(end) * cos(pi*n) + ... 
        sum(cA(2:end-1) .* cos(2*pi*k*n/N), 1) + ...
        sum(sA(2:end-1) .* sin(2*pi*k*n/N), 1);
end