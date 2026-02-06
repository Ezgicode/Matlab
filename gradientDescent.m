function [x_opt, f_opt, history] = gradientDescent(func, x0, maxIter, alpha, gradFunc)
    % Gradient Descent
    % Inputs:
    %   func: objective function handle
    %   x0: initial point
    %   maxIter: maximum iterations
    %   alpha: learning rate
    %   gradFunc: gradient function handle
    
    x = x0;
    history = zeros(length(x0), maxIter+1);
    history(:, 1) = x0;
    
    for iter = 1:maxIter
        grad = gradFunc(func, x);
        x = x - alpha * grad;
        history(:, iter+1) = x;
    end
    
    x_opt = x;
    f_opt = func(x);
end

function [x_opt, f_opt, history] = gdWithMomentum(func, x0, maxIter, alpha, beta, gradFunc)
    % Gradient Descent with Momentum
    % Inputs:
    %   func: objective function handle
    %   x0: initial point
    %   maxIter: maximum iterations
    %   alpha: learning rate
    %   beta: momentum coefficient (typically 0.9)
    %   gradFunc: gradient function handle
    
    x = x0;
    v = zeros(size(x0));  % velocity
    history = zeros(length(x0), maxIter+1);
    history(:, 1) = x0;
    
    for iter = 1:maxIter
        grad = gradFunc(func, x);
        v = beta * v + (1 - beta) * grad;
        x = x - alpha * v;
        history(:, iter+1) = x;
    end
    
    x_opt = x;
    f_opt = func(x);
end

function [x_opt, f_opt, history] = rmsProp(func, x0, maxIter, alpha, gamma, epsilon, gradFunc)
    % RMSProp
    % Inputs:
    %   func: objective function handle
    %   x0: initial point
    %   maxIter: maximum iterations
    %   alpha: learning rate
    %   gamma: decay rate (typically 0.9)
    %   epsilon: small constant for numerical stability (typically 1e-8)
    %   gradFunc: gradient function handle
    
    x = x0;
    s = zeros(size(x0));  % squared gradient accumulator
    history = zeros(length(x0), maxIter+1);
    history(:, 1) = x0;
    
    for iter = 1:maxIter
        grad = gradFunc(func, x);
        s = gamma * s + (1 - gamma) * (grad .^ 2);
        x = x - alpha * grad ./ (sqrt(s) + epsilon);
        history(:, iter+1) = x;
    end
    
    x_opt = x;
    f_opt = func(x);
end

function [x_opt, f_opt, history] = adam(func, x0, maxIter, alpha, beta1, beta2, epsilon, gradFunc)
    % ADAM (Adaptive Moment Estimation)
    % Inputs:
    %   func: objective function handle
    %   x0: initial point
    %   maxIter: maximum iterations
    %   alpha: learning rate (typically 0.001)
    %   beta1: exponential decay rate for first moment (typically 0.9)
    %   beta2: exponential decay rate for second moment (typically 0.999)
    %   epsilon: small constant for numerical stability (typically 1e-8)
    %   gradFunc: gradient function handle
    
    x = x0;
    m = zeros(size(x0));  % first moment
    v = zeros(size(x0));  % second moment
    history = zeros(length(x0), maxIter+1);
    history(:, 1) = x0;
    
    for iter = 1:maxIter
        grad = gradFunc(func, x);
        
        % Update biased first moment estimate
        m = beta1 * m + (1 - beta1) * grad;
        
        % Update biased second raw moment estimate
        v = beta2 * v + (1 - beta2) * (grad .^ 2);
        
        % Compute bias-corrected first moment estimate
        m_hat = m / (1 - beta1^iter);
        
        % Compute bias-corrected second raw moment estimate
        v_hat = v / (1 - beta2^iter);
        
        % Update parameters
        x = x - alpha * m_hat ./ (sqrt(v_hat) + epsilon);
        
        history(:, iter+1) = x;
    end
    
    x_opt = x;
    f_opt = func(x);
end