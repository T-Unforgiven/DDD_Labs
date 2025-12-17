function x = sinthesize_Harmonic_DFT(Mk, phik, N)    
    n = 0:N-1;
    x = zeros(size(n));
    for k = 0:length(Mk)-1
        if k == 0
            x = x + Mk(1) * cos(phik(1));
        elseif k == length(Mk)-1
            x = x + Mk(end) * cos(pi*n + phik(end));
        else
            x = x + Mk(k+1) * cos(2*pi*n*k/N + phik(k+1));
        end
    end
end