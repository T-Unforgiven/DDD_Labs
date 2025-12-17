function [x] = complex_sinus(phi)
x = (1/(2*1j))*(exp(1j*phi) - exp(-1j*phi));
end