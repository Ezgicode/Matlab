function captureScreenshots()
% Ana MATLAB arayuzunu acip README icin ekran goruntusu kaydeder.

outputDir = fullfile(pwd, 'screenshots');
if ~exist(outputDir, 'dir')
    mkdir(outputDir);
end

OptimizationUI();
drawnow;
pause(1);

fig = gcf;
set(fig, 'Position', [50, 50, 1400, 800]);
drawnow;

exportgraphics(fig, fullfile(outputDir, 'matlab-ui-current.png'), 'Resolution', 150);
disp(['Screenshot saved: ' fullfile(outputDir, 'matlab-ui-current.png')]);
end
