# Radiometric Compensation Method for NDVI Measurement Using Emulated Targets (MATLAB)

This repository contains the MATLAB implementation accompanying the manuscript:

**“Radiometric Compensation Method for NDVI Measurement Using Emulated Targets”**  
Authors: Fatemeh Khalesi, Raquel Martínez-Peña, Sergio Vélez Martín, Joao Valente, Francesco Picariello, Luca De Vito, Pasquale Daponte

The code reproduces the main simulation workflow described in the paper, including:
- Solar spectral irradiance modeling
- Atmospheric transmission modeling (dry–clear vs humid–hazy regimes)
- Permaflect panel reflectance modeling
- Camera band integration and digitization in the DN domain
- Radiometric compensation curve estimation (first-order polynomial)
- Monte Carlo uncertainty propagation for compensation curve bounds
- Application of compensation curves to compute NDVI

> If you use this code, please cite the associated paper (see **Citation** below).

---

## Repository structure

