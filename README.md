# Radiometric Compensation Method for NDVI Measurement Using Emulated Targets (MATLAB)

This repository contains the **MATLAB implementation** accompanying the manuscript:

**Radiometric Compensation Method for NDVI Measurement Using Emulated Targets**  
*F. Khalesi, R. Martínez-Peña, S. Vélez Martín, J. Valente, F. Picariello, L. De Vito, P. Daponte*

The code reproduces the **simulation-based radiometric compensation workflow** and the **Monte Carlo uncertainty analysis** described in **Sections III–V** of the paper.

The purpose of this repository is to:
- Support **reproducibility** of the reported results  
- Enable **independent validation** by the research community  
- Provide a **reference implementation** of a physics-based, offline radiometric compensation approach for UAV-based NDVI analysis  

---

## Overview of the method

The implemented workflow models the full radiometric chain directly in the **digital number (DN) domain**, including:

- Solar spectral irradiance modeling  
- Atmospheric transmission modeling under:
  - dry–clear conditions  
  - humid–hazy conditions  
- Emulation of Permaflect reference panel reflectance  
- Camera spectral band integration and digitization  
- Estimation of first-order radiometric compensation curves  
- Monte Carlo–based propagation of uncertainty sources:
  - irradiance variability  
  - wavelength shifts  
  - signal-to-noise ratio (SNR)  
  - atmospheric regime  
- Evaluation of NDVI robustness under atmospheric mismatch  

The approach is **fully physics-based**, implemented **offline**, and does **not** require spectrometers, sun photometers, or external satellite data.

---

## Repository structure

```
radiometric-compensation-ndvi/
├── src/            # Core MATLAB functions
├── scripts/        # Executable scripts (main pipeline)
├── data/           # Small example inputs (if applicable)
├── results/        # Generated figures and tables (optional)
├── README.md
└── LICENSE
```

---

## Requirements

- MATLAB **R2022b or newer**  
  (tested with MATLAB R2024b)
- No additional proprietary toolboxes are required unless explicitly stated in the script headers.

---

## How to run the code

### 1. Clone the repository
```bash
git clone https://github.com/fakhalesi/radiometric-compensation-ndvi.git
cd radiometric-compensation-ndvi
```

### 2. Open MATLAB and add paths
```matlab
addpath(genpath(fullfile(pwd,'src')));
addpath(genpath(fullfile(pwd,'scripts')));
```

### 3. Run the main simulation
```matlab
run("scripts/main_run_simulation.m");
```

This script reproduces the simulation workflow presented in the manuscript, including the generation of radiometric compensation curves and Monte Carlo uncertainty bounds.

---

## Configuration and parameters

Key parameters (wavelength ranges, band definitions, digitization depth, SNR levels, number of Monte Carlo iterations, atmospheric regime) are defined in the configuration section of the scripts.

Default values match those used in the paper. Users may modify them to explore alternative scenarios or sensor configurations.

---

## Outputs

Running the pipeline generates:
- Radiometric compensation curves for R and NIR bands  
- Monte Carlo distributions and uncertainty bounds  
- NDVI estimates under dry and humid atmospheric assumptions  
- Figures and numerical results consistent with those reported in the manuscript  

Outputs are saved in the `results/` directory.

---

## Notes on data

This repository focuses on **simulation and modeling**.  
Large UAV datasets and field imagery are not included due to size and sharing constraints.

However, the workflow can be applied to user-provided UAV data by adapting the input structures as described in the scripts.

---

## Reproducibility

The implementation is designed to reproduce the **trends, uncertainty ranges, and conclusions** presented in the paper.  
Minor numerical differences may occur due to random sampling in the Monte Carlo simulations.

---

## Citation

If you use this code, please cite the associated paper:

> Khalesi, F., et al., *Radiometric Compensation Method for NDVI Measurement Using Emulated Targets*, IEEE Journal, Year.

You may also cite this repository:

> Khalesi, F., et al., *Radiometric Compensation Method for NDVI Measurement Using Emulated Targets (MATLAB code)*, GitHub repository, 2025.  
> https://github.com/fakhalesi/radiometric-compensation-ndvi

---

## License

This project is released under the **MIT License**.  
See the `LICENSE` file for details.

---

## Contact

For questions, issues, or suggestions:
- Please open a **GitHub Issue**, or  
- Contact the corresponding author: **Fatemeh Khalesi**
