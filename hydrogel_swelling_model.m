
%% BMEG 210 Term Project
% Humidity-dependent swelling of a pHEMA thin film, Flory-Huggins thermodynamic model

clear;
clc;
close all;

%% 1. Define model parameters

% Assumed dry film thickness (nm)
d0 = 600;

% Interaction parameter coefficients
% Buchberger et al. (2019), doi:10.3390/s19050999
chi0 = 1.6;
chi1 = -4.0;
chi2 = 4.2;

% Composition-dependent effective interaction parameter
chi = @(phi) chi0 + chi1.*phi + chi2.*phi.^2;

% Flory-Huggins humidity equation
h_model = @(phi) (1-phi).*exp(phi + chi(phi).*phi.^2);

%% 2. Define relative humidity range

RH = linspace(3, 97, 1000);

% Convert percentage to dimensionless fraction
h = RH/100;

% Initialize arrays
phi_p = zeros(size(RH));

%% 3. Numerically solve the Flory-Huggins equation

for i = 1:length(RH)

    % Equilibrium equation: h_model - h = 0
    fun = @(phi) h_model(phi) - h(i);

    % Solve for polymer volume fraction
    phi_p(i) = fzero(fun, [0, 1]);

end

% Calculate normalized film thickness
d_normalized = 1./phi_p;

% Calculate absolute film thickness (nm)
d = d0.*d_normalized;

%% 4. Prosthetic socket humidity data

% Reported mean RH from Paterno et al. (2020), Table 2
% doi:10.1186/s12938-020-00814-y; one participant, 12 sensors
RH_socket = [68.13, 77.37, 79.87, 83.48];

h_socket = RH_socket/100;

phi_socket = zeros(size(RH_socket));

% Calculate predicted swelling at measured RH values
for i = 1:length(RH_socket)

    fun = @(phi) h_model(phi) - h_socket(i);

    phi_socket(i) = fzero(fun, [0, 1]);

end

% Predicted normalized thickness
d_socket_normalized = 1./phi_socket;

% Predicted absolute thickness (nm)
d_socket = d0.*d_socket_normalized;

%% 5. Generate Figure 2: Predicted Equilibrium Swelling of an Uncrosslinked pHEMA Film vs. Relative Humidity

figure('Color','w','Position',[100 100 900 600]);

hold on;

% Shade the prosthetic socket humidity range
RH_min = min(RH_socket);
RH_max = max(RH_socket);

y_min = 1;
y_max = 2.1;

p1 = patch( ...
    [RH_min RH_max RH_max RH_min], ...
    [y_min y_min y_max y_max], ...
    [0.70 0.82 0.78], ...
    'FaceAlpha',0.35, ...
    'EdgeColor','none');

% Plot theoretical swelling curve
p2 = plot(RH, d_normalized, ...
    'Color',[0.10 0.25 0.45], ...
    'LineWidth',2.5);

% Plot predicted swelling at socket humidity values
p3 = scatter(RH_socket, d_socket_normalized, ...
    65, [0.75 0.25 0.10], ...
    'filled', ...
    'MarkerEdgeColor','k');

% Axis labels
xlabel('Relative humidity, RH (%)', ...
    'FontSize',13);

ylabel('Normalized film thickness, d/d_0', ...
    'FontSize',13);

% Axis limits
xlim([0 100]);
ylim([y_min y_max]);

% Legend
legend([p2 p1 p3], ...
    {'Flory-Huggins model', ...
     'Prosthetic socket RH range', ...
     'Predicted swelling at reported RH'}, ...
    'Location','northwest', ...
    'FontSize',10);

% Formatting
set(gca,'FontName','Arial', ...
    'FontSize',12, ...
    'LineWidth',1, ...
    'Layer','top');

grid on;
box on;

hold off;

%% 6. Calculate numerical results

Results = table( ...
    RH_socket', ...
    phi_socket', ...
    d_socket_normalized', ...
    d_socket', ...
    'VariableNames', ...
    {'RH_percent', ...
     'PolymerVolumeFraction', ...
     'NormalizedThickness', ...
     'PredictedThickness_nm'});

disp('Predicted swelling under prosthetic socket conditions:');
disp(Results);

% Total predicted film expansion
delta_d = d_socket(end) - d_socket(1);

% Change in relative humidity (percentage points)
delta_RH = RH_socket(end) - RH_socket(1);

% Average theoretical sensitivity
sensitivity = delta_d/delta_RH;

fprintf('Film expansion: %.2f nm\n', delta_d);

fprintf('Change in RH: %.2f percentage points\n', ...
    delta_RH);

fprintf('Average sensitivity: %.2f nm per RH percentage point\n', ...
    sensitivity);

%% 7. Export figure and results
folder = fileparts(mfilename('fullpath'));
if ~exist(fullfile(folder,'figures'),'dir'), mkdir(fullfile(folder,'figures')); end
if ~exist(fullfile(folder,'results'),'dir'), mkdir(fullfile(folder,'results')); end

exportgraphics(gcf, ...
    fullfile(folder,'figures','Figure2_Hydrogel_Swelling.png'), ...
    'Resolution',600);

exportgraphics(gcf, ...
    fullfile(folder,'figures','Figure2_Hydrogel_Swelling.pdf'), ...
    'ContentType','vector');

writetable(Results,fullfile(folder,'results','Hydrogel_Swelling_Results.csv'));
