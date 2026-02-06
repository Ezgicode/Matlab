function [x_opt, f_opt, history] = rmsProp(fHandle, x0, maxIter, alpha, gamma, epsilon, gradFunc)
% RMSProp Algoritması
%
% gamma: Üstel hareketli ortalama için azalma oranı
% epsilon: Sıfıra bölme hatasını önleme sabiti

x = x0;
s = zeros(size(x0)); % Gradientlerin karesinin hareketli ortalaması
history = zeros(length(x0), maxIter + 1);
history(:, 1) = x;

for k = 1:maxIter
    grad = gradFunc(fHandle, x);

    s = gamma * s + (1 - gamma) * (grad.^2);
    x = x - alpha * (grad ./ (sqrt(s) + epsilon));

    history(:, k+1) = x;
end

x_opt = x;
f_opt = fHandle(x_opt);

end