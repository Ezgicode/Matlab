function f = goldsteinPrice(x)
    % Goldstein-Price Function
    % Domain: xi ∈ [-2, 2], i = 1, 2
    % Global minimum: f(0, -1) = 3
    
    x1 = x(1);
    x2 = x(2);
    
    term1 = 1 + (x1 + x2 + 1)^2 * (19 - 14*x1 + 3*x1^2 - 14*x2 + 6*x1*x2 + 3*x2^2);
    term2 = 30 + (2*x1 - 3*x2)^2 * (18 - 32*x1 + 12*x1^2 + 48*x2 - 36*x1*x2 + 27*x2^2);
    
    f = term1 * term2;
end

function f = michalewiczFunction(x)
    % Michalewicz Function (m=10)
    % Domain: xi ∈ [0, π], i = 1, 2
    % Global minimum: f(2.20, 1.57) ≈ -1.8013
    
    m = 10;
    d = length(x);
    
    sum_val = 0;
    for i = 1:d
        sum_val = sum_val + sin(x(i)) * (sin(i * x(i)^2 / pi))^(2*m);
    end
    
    f = -sum_val;
end

function f = schwefelFunction(x)
    % Schwefel Function
    % Domain: xi ∈ [-500, 500], i = 1, 2
    % Global minimum: f(420.9687, 420.9687) = 0
    
    d = length(x);
    sum_val = 0;
    
    for i = 1:d
        sum_val = sum_val + x(i) * sin(sqrt(abs(x(i))));
    end
    
    f = 418.9829 * d - sum_val;
end

function f = bohachevskyFunction(x)
    % Bohachevsky Function N.1
    % Domain: xi ∈ [-100, 100], i = 1, 2
    % Global minimum: f(0, 0) = 0
    
    x1 = x(1);
    x2 = x(2);
    
    f = x1^2 + 2*x2^2 - 0.3*cos(3*pi*x1) - 0.4*cos(4*pi*x2) + 0.7;
end

function grad = numericalGradient(func, x, h)
    % Numerical gradient using central difference
    % h: step size (default: 1e-5)
    
    if nargin < 3
        h = 1e-5;
    end
    
    n = length(x);
    grad = zeros(n, 1);
    
    for i = 1:n
        x_plus = x;
        x_minus = x;
        
        x_plus(i) = x_plus(i) + h;
        x_minus(i) = x_minus(i) - h;
        
        grad(i) = (func(x_plus) - func(x_minus)) / (2*h);
    end
end