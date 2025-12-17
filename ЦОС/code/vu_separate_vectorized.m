function [x_v, x_u] = vu_separate_vectorized(x, N, threshold)    
    x = x(:)';
    L = length(x);
    half_N = N / 2;

    indices = (1:L)';
    window_indices = (-half_N : half_N - 1)';
    all_indices = indices + window_indices;

    all_indices(all_indices < 1) = 1;
    all_indices(all_indices > L) = L;

    x_matrix = x(all_indices);
    P = mean(x_matrix.^2, 1);

    P_dB = 10 * log10(P + eps);

    v = P_dB > threshold;
    x_v = x .* v;
    x_u = x .* (1 - v);
end