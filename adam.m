function [x_opt, f_opt, history] = adam(fHandle, x0, maxIter, alpha, beta1, beta2, epsilon, gradFunc)
% Adam (Adaptive Moment Estimation) Algoritması
%
% beta1: Birinci moment (ortalama gradyan) için azalma oranı
% beta2: İkinci moment (ortalama kare gradyan) için azalma oranı

x = x0;
m = zeros(size(x0)); % Birinci moment tahmini (moment)
v = zeros(size(x0)); % İkinci moment tahmini (kare moment)
history = zeros(length(x0), maxIter + 1);
history(:, 1) = x;

for k = 1:maxIter
    grad = gradFunc(fHandle, x);

    % Moment tahminlerini güncelle
    m = beta1 * m + (1 - beta1) * grad;
    v = beta2 * v + (1 - beta2) * (grad.^2);

    % Bias düzeltmeleri
    m_hat = m / (1 - beta1^k);
    v_hat = v / (1 - beta2^k);

    % Parametreleri güncelle
    x = x - alpha * (m_hat ./ (sqrt(v_hat) + epsilon));

    history(:, k+1) = x;
end

x_opt = x;
f_opt = fHandle(x_opt);

end