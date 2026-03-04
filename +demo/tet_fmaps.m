% This script computes the functional map between two tetrahedral shapes,
% given some landmarks, and extracts the associated point-wise
% correspondence.
% The computed correspondence is then compared with the ground truth both
% visually and numerically.
%
% ***********************************************************************
% ****************************** IMPORTANT ******************************
% ***********************************************************************
% Please be sure the environment is completely set by running
%   prepare.init_path
%   prepare.compile_mex

%% Clear the workspace
clear all
close all
clc


%% Reproducibility
Seed = 0;   % Feel free to change this to 42 or any value you prefer
rng(Seed);


%% Parameters
% Path to source and target mesh
SrcName = "./sample-data/armadillo/source.mesh";
TrgName = "./sample-data/armadillo/target.mesh";
% Number of landmarks
NumLMs = 5;
% Number of eigenfunctions
NumEigs = 120;
% Number of eigenfunctions used for the functional map estimation
NumEigsEst = 200;
% Parameters for ZoomOut
ZOP.k_init = 20;
ZOP.k_final = NumEigs;
ZOP.k_step = 5;


%% Task
fprintf("Loading the meshes... ");
tic;
Src = tetmesh.io.load_mesh(SrcName);
Trg = tetmesh.io.load_mesh(TrgName);
toc;

fprintf("Compute landmarks... ");
tic;
Src.Surf = tetmesh.utils.extract_surface(Src);
LM = mesh.proc.farthest_point_sampling(Src.Surf, NumLMs, ...
                                       @(M, x) (dijkstra_to_all(M, x)));
LM = Src.Surf.Pi(LM);
toc;

fprintf("Compute Laplace-Beltrami eigenfunctions... ");
tic;
Src = lbo_decomposition(Src, NumEigsEst);
Trg = lbo_decomposition(Trg, NumEigsEst);
toc;

fprintf("Compute ground truth functional map... ");
tic;
Cgt = Trg.Phi(:, 1:NumEigs)' * (Trg.A * Src.Phi(:, 1:NumEigs));
Pigt = flann_search(Src.Phi(:, 1:NumEigs)', ...
                    Cgt' * Trg.Phi(:, 1:NumEigs)');
toc;

fprintf("Estimate functional map... ");
tic;
[C, Pi] = zoomout(Src, Trg, LM, LM, ZOP, NumEigsEst);
toc;


%% Evaluation
fprintf("Evluating average geodesic errors... ");
tic;
Diam = tetmesh.proc.estimate_diameter(Trg, 1000);
AGE.GT = mean(tetmesh.proc.dijkstra_pairs(Trg, (1:Trg.n)', Pigt)) / Diam;
AGE.Est = mean(tetmesh.proc.dijkstra_pairs(Trg, (1:Trg.n)', Pi)) / Diam;
toc;


%% Plot
Fig = figure;
Fig.WindowState = 'maximized';


RGB = Src.VERT - min(Src.VERT);
RGB = RGB ./ max(RGB);

subplot(2, 4, 1);
S = tetmesh.utils.extract_surface(Src);
utils.plot_rgb_map(S, RGB(S.Pi, :), 'interp');
view(-90, -90);
title("Source");

subplot(2, 4, 2);
S = tetmesh.utils.extract_surface(Trg);
utils.plot_rgb_map(S, RGB(S.Pi, :), 'interp');
view(0, 90);
title("GT Correspondence");

subplot(2, 4, 3);
utils.plot_rgb_map(S, RGB(Pigt(S.Pi), :), 'interp');
view(0, 90);
title(sprintf("GT Fun. Map - AGE %.2e", AGE.GT));

subplot(2, 4, 4);
utils.plot_rgb_map(S, RGB(Pi(S.Pi), :), 'interp');
view(0, 90);
title(sprintf("Est. Fun. Map - AGE %.2e", AGE.Est));




subplot(2, 4, 5);
H = tetmesh.proc.cut(Src, Src.VERT(:, 2) > mean(Src.VERT(:, 2)));
S = tetmesh.utils.extract_surface(H);
utils.plot_rgb_map(S, RGB(H.Pi(S.Pi), :), 'faceted');
view(-45, -45);

subplot(2, 4, 6);
H = tetmesh.proc.cut(Trg, Src.VERT(:, 2) > mean(Src.VERT(:, 2)));
S = tetmesh.utils.extract_surface(H);
utils.plot_rgb_map(S, RGB(H.Pi(S.Pi), :), 'faceted');
view(135, 45);

subplot(2, 4, 7);
utils.plot_rgb_map(S, RGB(Pigt(H.Pi(S.Pi)), :), 'faceted');
view(135, 45);

subplot(2, 4, 8);
utils.plot_rgb_map(S, RGB(Pi(H.Pi(S.Pi)), :), 'faceted');
view(135, 45);












































