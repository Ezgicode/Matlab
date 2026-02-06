function f_val = schwefelFunction(x)
% Schwefel Function
%
% Input:
%   x: d-dimensional vector
%
% Output:
%   f_val: Function value
%
% Domain: xi ∈ [-500, 500], for all i = 1, …, d
% Global minimum: f(420.9687,...,420.9687) = 0

d = length(x);

f_val = 418.9829 * d - sum(x .* sin(sqrt(abs(x))));

end