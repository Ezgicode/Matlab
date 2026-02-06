function OptimizationUI_Layout()
    % Optimization UI - Taslak Çizime Göre Düzenlenmiş Versiyon
    
    % Ana Figür Oluşturma
    fig = figure('Name', 'Optimizasyon Algoritmaları Arayüzü', ...
                 'Position', [50, 50, 1400, 800], ... % Geniş ekran için boyutu artırdım
                 'MenuBar', 'none', ...
                 'NumberTitle', 'off', ...
                 'Resize', 'on', ...
                 'Color', [0.94 0.94 0.94]);
    
    % Veri yapısını sakla
    data = struct();
    data.currentProblem = [];
    data.trueOptimum = 0;
    guidata(fig, data);
    
    %% === 1. SOL KOLON (KONTROLLER) ===
    % Genişlik: %22
    leftPanel = uipanel('Parent', fig, ...
                        'Title', '', ... % Çizimde ana çerçeve yoktu, temiz görünüm
                        'Position', [0.01 0.01 0.22 0.98], ...
                        'BackgroundColor', [0.94 0.94 0.94], ...
                        'BorderType', 'none');
    
    % --- Bölüm 1: Problem Seçme ---
    uicontrol('Parent', leftPanel, 'Style', 'text', ...
              'String', 'Problem Seçme', ...
              'Units', 'normalized', ...
              'Position', [0.05 0.96 0.9 0.03], ...
              'FontSize', 11, 'FontWeight', 'bold', ...
              'HorizontalAlignment', 'left', 'BackgroundColor', [0.94 0.94 0.94]);
          
    problemDropdown = uicontrol('Parent', leftPanel, 'Style', 'popupmenu', ...
              'String', {'Goldstein-Price', 'Michalewicz', 'Schwefel', 'Bohachevsky'}, ...
              'Units', 'normalized', ...
              'Position', [0.05 0.92 0.9 0.04], ...
              'FontSize', 10, ...
              'Callback', @problemChanged);
          
    % --- Bölüm 2: Algoritma Seçme ---
    uicontrol('Parent', leftPanel, 'Style', 'text', ...
              'String', 'Algoritma Seçme', ...
              'Units', 'normalized', ...
              'Position', [0.05 0.86 0.9 0.03], ...
              'FontSize', 11, 'FontWeight', 'bold', ...
              'HorizontalAlignment', 'left', 'BackgroundColor', [0.94 0.94 0.94]);
          
    algoDropdown = uicontrol('Parent', leftPanel, 'Style', 'popupmenu', ...
              'String', {'Gradient Descent', 'GD with Momentum', 'RMSProp', 'ADAM'}, ...
              'Units', 'normalized', ...
              'Position', [0.05 0.82 0.9 0.04], ...
              'FontSize', 10, ...
              'Callback', @algorithmChanged);
          
    % --- Bölüm 3: Parametreler Paneli (Kutu içinde) ---
    paramPanel = uipanel('Parent', leftPanel, ...
                         'Title', 'Parametreler', ...
                         'Position', [0.02 0.15 0.96 0.60], ... % Ortada büyük alan
                         'FontSize', 10, ...
                         'BackgroundColor', 'white');
    
    pY = 0.90; % Parametre başlangıç yüksekliği
    
    % Alpha
    uicontrol('Parent', paramPanel, 'Style', 'text', ...
              'String', 'Alpha (LR):', 'Units', 'normalized', ...
              'Position', [0.05 pY 0.50 0.06], 'FontSize', 9, ...
              'HorizontalAlignment', 'left', 'BackgroundColor', 'white');
    alphaEdit = uicontrol('Parent', paramPanel, 'Style', 'edit', ...
              'String', '0.01', 'Units', 'normalized', ...
              'Position', [0.60 pY 0.35 0.06]);
    
    pY = pY - 0.12;
    % Beta1
    beta1Text = uicontrol('Parent', paramPanel, 'Style', 'text', ...
              'String', 'Beta1:', 'Units', 'normalized', ...
              'Position', [0.05 pY 0.50 0.06], 'FontSize', 9, ...
              'HorizontalAlignment', 'left', 'Visible', 'off', 'BackgroundColor', 'white');
    beta1Edit = uicontrol('Parent', paramPanel, 'Style', 'edit', ...
              'String', '0.9', 'Units', 'normalized', ...
              'Position', [0.60 pY 0.35 0.06], 'Visible', 'off');
          
    pY = pY - 0.12;
    % Beta2
    beta2Text = uicontrol('Parent', paramPanel, 'Style', 'text', ...
              'String', 'Beta2:', 'Units', 'normalized', ...
              'Position', [0.05 pY 0.50 0.06], 'FontSize', 9, ...
              'HorizontalAlignment', 'left', 'Visible', 'off', 'BackgroundColor', 'white');
    beta2Edit = uicontrol('Parent', paramPanel, 'Style', 'edit', ...
              'String', '0.999', 'Units', 'normalized', ...
              'Position', [0.60 pY 0.35 0.06], 'Visible', 'off');
          
    pY = pY - 0.12;
    % Gamma
    gammaText = uicontrol('Parent', paramPanel, 'Style', 'text', ...
              'String', 'Gamma:', 'Units', 'normalized', ...
              'Position', [0.05 pY 0.50 0.06], 'FontSize', 9, ...
              'HorizontalAlignment', 'left', 'Visible', 'off', 'BackgroundColor', 'white');
    gammaEdit = uicontrol('Parent', paramPanel, 'Style', 'edit', ...
              'String', '0.9', 'Units', 'normalized', ...
              'Position', [0.60 pY 0.35 0.06], 'Visible', 'off');
          
    pY = pY - 0.12;
    % Epsilon
    epsilonText = uicontrol('Parent', paramPanel, 'Style', 'text', ...
              'String', 'Epsilon:', 'Units', 'normalized', ...
              'Position', [0.05 pY 0.50 0.06], 'FontSize', 9, ...
              'HorizontalAlignment', 'left', 'Visible', 'off', 'BackgroundColor', 'white');
    epsilonEdit = uicontrol('Parent', paramPanel, 'Style', 'edit', ...
              'String', '1e-8', 'Units', 'normalized', ...
              'Position', [0.60 pY 0.35 0.06], 'Visible', 'off');
          
    pY = pY - 0.15;
    % Iterations
    uicontrol('Parent', paramPanel, 'Style', 'text', ...
              'String', 'Maks. İterasyon:', 'Units', 'normalized', ...
              'Position', [0.05 pY 0.50 0.06], 'FontSize', 9, 'FontWeight', 'bold', ...
              'HorizontalAlignment', 'left', 'BackgroundColor', 'white');
    iterEdit = uicontrol('Parent', paramPanel, 'Style', 'edit', ...
              'String', '1000', 'Units', 'normalized', ...
              'Position', [0.60 pY 0.35 0.06]);

    % --- Bölüm 4: Find Buton ---
    uicontrol('Parent', leftPanel, 'Style', 'pushbutton', ...
              'String', 'HESAPLA (Find)', ...
              'Units', 'normalized', ...
              'Position', [0.02 0.02 0.96 0.08], ...
              'FontSize', 12, 'FontWeight', 'bold', ...
              'BackgroundColor', [0.8 0.3 0.3], ... % Hafif kırmızımsı ton
              'ForegroundColor', 'white', ...
              'Callback', @findOptimum);

    %% === 2. ORTA KOLON (Function Info & Surface Plot) ===
    % Genişlik: %40
    centerPanel = uipanel('Parent', fig, ...
                          'Position', [0.24 0.01 0.40 0.98], ...
                          'BorderType', 'none', ...
                          'BackgroundColor', [0.94 0.94 0.94]);
    
    % --- Üst: Function Info ---
    funcInfoPanel = uipanel('Parent', centerPanel, ...
                            'Title', 'Function Info', ...
                            'Position', [0 0.55 1 0.45], ... % Üst %45
                            'FontSize', 11, 'FontWeight', 'bold', ...
                            'BackgroundColor', 'white');
                        
    funcText = uicontrol('Parent', funcInfoPanel, 'Style', 'text', ...
                         'String', 'Fonksiyon detaylarını görmek için bir problem seçin.', ...
                         'Units', 'normalized', ...
                         'Position', [0.05 0.05 0.9 0.9], ...
                         'FontSize', 12, ...
                         'HorizontalAlignment', 'left', ...
                         'BackgroundColor', 'white');
                     
    % --- Alt: Surface Plot ---
    surfPanel = uipanel('Parent', centerPanel, ...
                        'Title', 'Surface Plot', ...
                        'Position', [0 0 1 0.53], ... % Alt %53
                        'FontSize', 11, 'FontWeight', 'bold', ...
                        'BackgroundColor', 'white');
                    
    surfAxes = axes('Parent', surfPanel, ...
                    'Position', [0.15 0.15 0.75 0.75]); % Eksenleri ortala

    %% === 3. SAĞ KOLON (İterasyonlar) ===
    % Genişlik: %34
    rightPanel = uipanel('Parent', fig, ...
                         'Title', 'İterasyonlar', ...
                         'Position', [0.65 0.01 0.34 0.98], ...
                         'FontSize', 11, 'FontWeight', 'bold', ...
                         'BackgroundColor', 'white');
    
    % Grafik Alanı (Üst Kısım)
    convAxes = axes('Parent', rightPanel, ...
                    'Position', [0.12 0.45 0.82 0.50]); % Üst yarıda grafik
    title(convAxes, 'Yakınsama Grafiği');
    grid(convAxes, 'on');

    % Sonuç Metin Alanı (Alt Kısım - Grafiğin altına ekledim)
    resultText = uicontrol('Parent', rightPanel, 'Style', 'text', ...
                           'String', 'Sonuçlar burada görünecek...', ...
                           'Units', 'normalized', ...
                           'Position', [0.05 0.02 0.9 0.35], ...
                           'FontSize', 10, ...
                           'FontName', 'FixedWidth', ...
                           'HorizontalAlignment', 'left', ...
                           'BackgroundColor', [0.95 0.95 0.95], ...
                           'Style', 'text'); % Edit yerine text kullanarak sadece okunur yaptım

    %% === UI HANDLES KAYDETME ===
    handles = struct();
    handles.problemDropdown = problemDropdown;
    handles.algoDropdown = algoDropdown;
    handles.alphaEdit = alphaEdit;
    handles.beta1Text = beta1Text;
    handles.beta1Edit = beta1Edit;
    handles.beta2Text = beta2Text;
    handles.beta2Edit = beta2Edit;
    handles.gammaText = gammaText;
    handles.gammaEdit = gammaEdit;
    handles.epsilonText = epsilonText;
    handles.epsilonEdit = epsilonEdit;
    handles.iterEdit = iterEdit;
    handles.funcText = funcText;
    handles.surfAxes = surfAxes;
    handles.resultText = resultText;
    handles.convAxes = convAxes;
    
    setappdata(fig, 'handles', handles);
    
    % İlk açılışta problem fonksiyonunu tetikle
    problemChanged();
    
    %% === CALLBACK FUNCTIONS ===
    
    function problemChanged(~, ~)
        h = getappdata(fig, 'handles');
        d = guidata(fig);
        
        problems = {'Goldstein-Price', 'Michalewicz', 'Schwefel', 'Bohachevsky'};
        idx = get(h.problemDropdown, 'Value');
        problemName = problems{idx};
        
        % Problem Tanımları
        switch problemName
            case 'Goldstein-Price'
                d.currentProblem = @goldsteinPrice;
                funcStr = sprintf(['Goldstein-Price Function\n\n' ...
                    'Domain: [-2, 2]\nGlobal Min: 3\n\n' ...
                    'Karmaşık ve çoklu lokal minimuma sahip bir polinom.']);
                d.trueOptimum = 3;
                
            case 'Michalewicz'
                d.currentProblem = @michalewiczFunction;
                funcStr = sprintf(['Michalewicz Function\n\n' ...
                    'Domain: [0, π]\nGlobal Min: -1.8013\n\n' ...
                    'Vadilere ve dik düşüşlere sahip zorlu bir test fonksiyonu.']);
                d.trueOptimum = -1.8013;
                
            case 'Schwefel'
                d.currentProblem = @schwefelFunction;
                funcStr = sprintf(['Schwefel Function\n\n' ...
                    'Domain: [-500, 500]\nGlobal Min: 0\n\n' ...
                    'Global minimum uzakta ve diğerlerinden izole edilmiştir.']);
                d.trueOptimum = 0;
                
            case 'Bohachevsky'
                d.currentProblem = @bohachevskyFunction;
                funcStr = sprintf(['Bohachevsky Function\n\n' ...
                    'Domain: [-100, 100]\nGlobal Min: 0\n\n' ...
                    'Çanak benzeri, optimizasyon için daha basit bir yapı.']);
                d.trueOptimum = 0;
        end
        
        guidata(fig, d);
        set(h.funcText, 'String', funcStr);
        plotSurface(h.surfAxes, d.currentProblem, problemName);
        set(h.resultText, 'String', 'Hesaplamak için butona basın.');
        cla(h.convAxes); % Eski grafiği temizle
    end

    function algorithmChanged(~, ~)
        h = getappdata(fig, 'handles');
        algos = {'Gradient Descent', 'GD with Momentum', 'RMSProp', 'ADAM'};
        idx = get(h.algoDropdown, 'Value');
        algo = algos{idx};
        
        % Hepsini gizle
        set([h.beta1Text, h.beta1Edit, h.beta2Text, h.beta2Edit, ...
             h.gammaText, h.gammaEdit, h.epsilonText, h.epsilonEdit], ...
             'Visible', 'off');
        
        % Seçime göre göster
        switch algo
            case 'Gradient Descent'
                % Sadece Alpha
            case 'GD with Momentum'
                set(h.beta1Text, 'String', 'Beta (Momentum):', 'Visible', 'on');
                set(h.beta1Edit, 'Visible', 'on');
            case 'RMSProp'
                set([h.gammaText, h.gammaEdit, h.epsilonText, h.epsilonEdit], 'Visible', 'on');
            case 'ADAM'
                set(h.beta1Text, 'String', 'Beta1:', 'Visible', 'on');
                set(h.beta1Edit, 'Visible', 'on');
                set([h.beta2Text, h.beta2Edit, h.epsilonText, h.epsilonEdit], 'Visible', 'on');
        end
    end

    function findOptimum(~, ~)
        h = getappdata(fig, 'handles');
        d = guidata(fig);
        
        if isempty(d.currentProblem)
            errordlg('Lütfen önce bir problem seçin!', 'Hata');
            return;
        end
        
        % Parametreleri Al
        alpha = str2double(get(h.alphaEdit, 'String'));
        maxIter = str2double(get(h.iterEdit, 'String'));
        
        algos = {'Gradient Descent', 'GD with Momentum', 'RMSProp', 'ADAM'};
        algoIdx = get(h.algoDropdown, 'Value');
        algo = algos{algoIdx};
        
        % Başlangıç Noktaları
        problems = {'Goldstein-Price', 'Michalewicz', 'Schwefel', 'Bohachevsky'};
        pidx = get(h.problemDropdown, 'Value');
        switch problems{pidx}
            case 'Goldstein-Price', x0 = [0.5; 0.5];
            case 'Michalewicz', x0 = [2.5; 2.5];
            case 'Schwefel', x0 = [300; 300];
            case 'Bohachevsky', x0 = [5; 5];
        end
        
        % HESAPLAMA (NOT: Bu fonksiyonların dosya yolunda olduğundan emin ol)
        try
            switch algo
                case 'Gradient Descent'
                    [x_opt, f_opt, history] = gradientDescent(d.currentProblem, x0, maxIter, alpha, @numericalGradient);
                case 'GD with Momentum'
                    beta = str2double(get(h.beta1Edit, 'String'));
                    [x_opt, f_opt, history] = gdWithMomentum(d.currentProblem, x0, maxIter, alpha, beta, @numericalGradient);
                case 'RMSProp'
                    gamma = str2double(get(h.gammaEdit, 'String'));
                    epsilon = str2double(get(h.epsilonEdit, 'String'));
                    [x_opt, f_opt, history] = rmsProp(d.currentProblem, x0, maxIter, alpha, gamma, epsilon, @numericalGradient);
                case 'ADAM'
                    beta1 = str2double(get(h.beta1Edit, 'String'));
                    beta2 = str2double(get(h.beta2Edit, 'String'));
                    epsilon = str2double(get(h.epsilonEdit, 'String'));
                    [x_opt, f_opt, history] = adam(d.currentProblem, x0, maxIter, alpha, beta1, beta2, epsilon, @numericalGradient);
            end
            
            % Sonuçları Yazdır
            resultStr = sprintf(['SONUÇLAR\n' ...
                '----------------\n' ...
                'Algoritma: %s\n' ...
                'İterasyon: %d\n' ...
                'Optimum Nokta: [%.4f, %.4f]\n' ...
                'Bulunan Değer: %.6f\n' ...
                'Gerçek Optimum: %.6f\n' ...
                'Hata: %.6f\n'], ...
                algo, maxIter, x_opt(1), x_opt(2), f_opt, d.trueOptimum, abs(f_opt - d.trueOptimum));
            
            set(h.resultText, 'String', resultStr);
            plotConvergence(h.convAxes, history, d.currentProblem, d.trueOptimum);
            
        catch ME
            errordlg(['Hesaplama Hatası: ' ME.message], 'Hata');
        end
    end

    % --- Yardımcı Görselleştirme Fonksiyonları ---
    function plotSurface(ax, func, problemName)
        cla(ax);
        switch problemName
            case 'Goldstein-Price', [X, Y] = meshgrid(linspace(-2, 2, 40));
            case 'Michalewicz', [X, Y] = meshgrid(linspace(0, pi, 40));
            case 'Schwefel', [X, Y] = meshgrid(linspace(-500, 500, 40));
            case 'Bohachevsky', [X, Y] = meshgrid(linspace(-10, 10, 40));
        end
        Z = zeros(size(X));
        for i = 1:numel(X), Z(i) = func([X(i); Y(i)]); end
        
        surf(ax, X, Y, Z, 'EdgeColor', 'none');
        title(ax, problemName);
        colorbar(ax);
        view(ax, 3);
        grid(ax, 'on');
    end

    function plotConvergence(ax, history, func, trueOpt)
        cla(ax);
        fvals = zeros(1, size(history, 2));
        for i = 1:size(history, 2), fvals(i) = func(history(:, i)); end
        
        plot(ax, fvals, 'LineWidth', 2, 'Color', [0.85 0.32 0.1]);
        hold(ax, 'on');
        yline(ax, trueOpt, '--b', 'Optimum', 'LineWidth', 1.5);
        hold(ax, 'off');
        title(ax, 'Yakınsama (Maliyet)');
        xlabel(ax, 'İterasyon');
        ylabel(ax, 'Maliyet (Cost)');
        grid(ax, 'on');
    end
end