function [psd, f] = compute_periodogram(signal)
    N = length(signal);
    spectrum = fft(signal);
    psd = (abs(spectrum).^2) / (N * sum(hamming(N).^2));
    N_half = floor(N/2) + 1;
    psd = psd(1:N_half);
    f = (0:N_half-1) / N;
end