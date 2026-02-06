function f_val = michalewiczFunction(x)
% Michalewicz Function
%
% Input:
%   x: d-dimensional vector
%
% Output:
%   f_val: Function value
%
% Domain: xi ∈ [0, π], for all i = 1, …, d
% Global minimum (d=2): f(2.20, 1.57) ≈ -1.8013
% Global minimum (d=5): -4.687658
% Global minimum (d=10): -9.66015

d = length(x);
m = 10; % Steepness parameter

f_val = 0;
for i = 1:d
    f_val = f_val - sin(x(i)) * (sin(i * x(i)^2 / pi))^(2*m);
end

end