% This script computes the volume mapping (i.e., the connectivity transfer)
% between a source and a target tetrahedral mesh.
% The computed map is then evaluated visually and numerically.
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
SrcName = "./sample-data/cactus/source.mesh";
TrgName = "./sample-data/cactus/target.mesh";
% Number of eigenfunctions
NumEigs = 250;


%% Task
fprintf("Loading the meshes... ");
tic;
Src = tetmesh.io.load_mesh(SrcName);
Trg = tetmesh.io.load_mesh(TrgName);
toc;

fprintf("Compute Laplace-Beltrami eigenfunctions + CMH... ");
tic;
Src = lbocmh_decomposition(Src, NumEigs);
toc;

fprintf("Extract surfaces... ");
tic;
Src.Surf = tetmesh.utils.extract_surface(Src);
Trg.Surf = tetmesh.utils.extract_surface(Trg);
toc;

fprintf("Extrapolate interior with functional basis... ");
tic;
XYZ = Src.Phi(Src.Surf.Pi, :) \ Trg.VERT(Trg.Surf.Pi, :);
XYZ = Src.Phi * XYZ;
toc;

fprintf("Create reconstructed volume... ");
tic;
Rcn = Src;
Rcn.VERT = XYZ;
% Surface is known, we can use the ground truth
Rcn.VERT(Src.Surf.Pi, :) = Trg.VERT(Trg.Surf.Pi, :);
toc;

fprintf("Compute Jacobian determinants... ");
tic;
DJ = tetmesh.utils.jacobian_distortion(Src, Rcn.VERT);
toc;


%% Plot
Fig = figure;
Fig.WindowState = 'maximized';


subplot(2, 3, 1);
White = ones(Src.Surf.n, 3);
S = tetmesh.utils.extract_surface(Src);
utils.plot_rgb_map(S, White, 'faceted');
title("Source");

subplot(2, 3, 2);
S = tetmesh.utils.extract_surface(Trg);
utils.plot_rgb_map(S, White, 'faceted');
title("Target - Ground Truth");

subplot(2, 3, 3);
S = tetmesh.utils.extract_surface(Rcn);
utils.plot_rgb_map(S, White, 'faceted');
title(sprintf("Ours - # Flips %d / %d", sum(DJ < 0), length(DJ)));


subplot(2, 3, 4);
White = ones(Src.n, 3);
H = tetmesh.proc.cut(Src, Src.VERT(:, 1) > mean(Src.VERT(:, 1)));
S = tetmesh.utils.extract_surface(H);
utils.plot_rgb_map(S, White(H.Pi(S.Pi), :), 'faceted');
title("Source");

subplot(2, 3, 5);
H = tetmesh.proc.cut(Trg, Src.VERT(:, 1) > mean(Src.VERT(:, 1)));
S = tetmesh.utils.extract_surface(H);
utils.plot_rgb_map(S, White(H.Pi(S.Pi), :), 'faceted');
title("Target - Ground Truth");

subplot(2, 3, 6);
H = tetmesh.proc.cut(Rcn, Src.VERT(:, 1) > mean(Src.VERT(:, 1)));
S = tetmesh.utils.extract_surface(H);
utils.plot_rgb_map(S, White(H.Pi(S.Pi), :), 'faceted');
title(sprintf("Ours - # Flips %d / %d", sum(DJ < 0), length(DJ)));







































