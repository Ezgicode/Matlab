function [x_opt, f_opt, history] = gdWithMomentum(fHandle, x0, maxIter, alpha, beta, gradFunc)
% Momentumlu Gradient Descent Algoritması
%
% beta: Momentum sabiti

x = x0;
v = zeros(size(x0)); % Hız vektörü
history = zeros(length(x0), maxIter + 1);
history(:, 1) = x;

for k = 1:maxIter
    grad = gradFunc(fHandle, x);

    v = beta * v + alpha * grad;
    x = x - v;

    history(:, k+1) = x;
end

x_opt = x;
f_opt = fHandle(x_opt);

end