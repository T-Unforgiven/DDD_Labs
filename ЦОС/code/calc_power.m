function [P, P_dB]=calc_power(x)
P = sum(x.^2) /  length(x);
P_dB = 10 * log(P);
end