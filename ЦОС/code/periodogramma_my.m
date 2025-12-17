function [Pxx, Pa] = periodogramma_my(xk)
N = length(xk);
Pxx = (abs(xk) .^ 2) ./ N;
Pa = sum(Pxx) ./ N;
end