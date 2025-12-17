function [x] = fading_exp(n, a)
x = (a.^n).*(unit_step(n));
end