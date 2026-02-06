function f_val = bohachevskyFunction(x)
% Bohachevsky Function N.1
%
% Input:
%   x: 2D vector [x1, x2]
%
% Output:
%   f_val: Function value
%
% Domain: xi ∈ [-100, 100], for all i = 1, 2
% Global minimum: f(0, 0) = 0

x1 = x(1);
x2 = x(2);

f_val = x1^2 + 2*x2^2 - 0.3*cos(3*pi*x1) - 0.4*cos(4*pi*x2) + 0.7;

end