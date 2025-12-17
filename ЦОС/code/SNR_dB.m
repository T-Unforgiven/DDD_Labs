function SNR = SNR_dB(xs, xn)
Ps = calc_power(xs);
Pn = calc_power(xn);
SNR = 10 * log(Ps ./ Pn);
end 