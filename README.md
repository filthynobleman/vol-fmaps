# Volumetric Functional Maps
This repository contains the official implementation of the methodology described in the paper *Volumetric Functional Maps*.  
- DOI: TBA
- arXiv (not up to date): https://arxiv.org/abs/2506.13212


## Requirements
You need a working installation of MATLAB.  
> :warning: **This code has been tested using MATLAB 2021b. Chances are that it works on other versions as is.**

You also need a working C++ compiler supporting at least the C++17 standard and that is supported by your MATLAB version for MEX compilation.  


## Environment setup
Before you run any experiment, please be sure to execute the following script to initialize MATLAB's path
```
prepare.init_path
```

The scripts also rely on some MEX utility functions. Please be sure to compile them with
```
prepare.compile_mex
```
The repository comes with pre-compiled MEX files that should seamlessly work under Windows. Windows users could then safely skip this step.

> :warning: **The implementation relies on a MEX implementation of the FLANN algorithm for nearest neighbor search, which comes pre-compiled for Windows. Unfortunately, other versions are not currently available, so support to other systems is limited. A non-Windows compliant version will be provided in the near future, but the current implementation can be adapted using `knnsearch` instead of `flann_search`.


## Demos
The repository contains the following demo experiments:
- `demo.tet_fmaps` computes a pointwise correspondence between tetrahedral meshes using the ZoomOut algorithm, and evaluates it against the ground truth correspondence and the correspondence extracted from the ground truth functional map.
- `demo.volume_map` computes a connectivity transfer from a tetrahedral mesh to the interior of a surface using the coordinate extrapolation method with the CMH basis.