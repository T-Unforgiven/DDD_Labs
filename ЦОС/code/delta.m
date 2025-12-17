function [x] = delta(n)
k = size(n);
k1 = k(2);
while k1 > 0
if n(k1) == 0
    x(k1) = 1;
else
    x(k1) = 0;
end
k1 = k1-1;
end
end