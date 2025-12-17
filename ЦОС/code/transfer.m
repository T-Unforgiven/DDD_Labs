function [y] = transfer(b, a, x)
n1 = size(x);
n = n1(2);
b_size = size(b);
b_size = b_size(2);
b_1 = [b, zeros(1,n-b_size)];
a_size = size(a);
a_size = a_size(2);
a_1 = [a, zeros(1,n-a_size)];
sum1 = 0;
sum2 = 0;
y = zeros(1,n);
iter = 0;
while iter < n
    i = 0;
    while i <= iter 
        sum1 = sum1 + b_1(i+1)*x(iter-i+1); 
        i = i+1;
    end
    j = 1;
    while j <= iter 
        sum2 = sum2 + a_1(j+1)*y(iter-j+1); 
        j = j+1;
    end
    y(iter+1) = (sum1-sum2)/a_1(1);
    sum1 = 0;
    sum2 = 0;
    iter = iter+1;
end
end