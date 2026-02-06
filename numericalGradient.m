function grad = numericalGradient(fHandle, x)
% Merkezi fark (Central Difference) kullanarak numerik gradient hesaplar.
%
% fHandle: Optimize edilecek fonksiyon handle'ı (ör: @michalewiczFunction)
% x: Mevcut nokta vektörü
% grad: Gradient vektörü
%
% Merkezi fark formülü: f'(x) ≈ (f(x+h) - f(x-h)) / (2h)

n = length(x);
grad = zeros(n, 1);
h = 1e-6; % Pertürbasyon adımı

for i = 1:n
    % i. bileşen için pozitif pertürbasyon
    x_plus_h = x;
    x_plus_h(i) = x_plus_h(i) + h;
    f_plus = fHandle(x_plus_h);

    % i. bileşen için negatif pertürbasyon
    x_minus_h = x;
    x_minus_h(i) = x_minus_h(i) - h;
    f_minus = fHandle(x_minus_h);

    % Gradient'ın i. bileşeni
    grad(i) = (f_plus - f_minus) / (2 * h);
end

end