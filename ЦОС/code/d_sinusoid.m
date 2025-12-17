function [td,s] = d_sinusoid(A, f, phi0, Fs, t0, t1)
step = 1/Fs;
time = t0:step:t1;
signal = A*sin(2*pi*f*time+phi0);
td = time;
s = signal;
end