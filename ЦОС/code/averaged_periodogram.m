function [psd_avg, f] = averaged_periodogram(signal, NSAMP, NSHIFT)
    N = length(signal);
    num_segments = floor((N - NSAMP) / NSHIFT) + 1;
    psd_total = zeros(1, floor(NSAMP/2) + 1);
    window = hamming(NSAMP)'; 
    for i = 1:num_segments
        start_idx = (i-1) * NSHIFT + 1;
        end_idx = start_idx + NSAMP - 1;
        segment = signal(start_idx:end_idx);
        windowed_segment = segment .* window;
        [psd_segment, f] = compute_periodogram(windowed_segment);
        psd_total = psd_total + psd_segment;
    end
    psd_avg = psd_total / num_segments;
end