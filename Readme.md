# Single-Scale Retinex Driven Laplacian Decomposition and Entropy-Adaptive Fusion for Underwater Haze Suppression (MATLAB)

This repository contains the MATLAB implementation of the proposed framework:

**"Single-Scale Retinex Driven Laplacian Decomposition and Entropy-Adaptive Fusion for Underwater Haze Suppression"**

---

## 📖 Overview

This project presents a multi-stage image enhancement and fusion pipeline designed for degraded images affected by low contrast, haze, and illumination inconsistencies.  

The framework integrates:
- Radiance recovery  
- Weighted Laplacian-based detail enhancement  
- Saliency and gradient-guided adaptive weighting  
- Pyramid fusion  

The proposed approach improves **contrast, sharpness, and structural consistency** while minimizing haze.

---

## 🚀 Methodology

### 1. Radiance Recovery  
Restores scene visibility by compensating for illumination degradation and atmospheric effects.

### 2. Weighted Laplacian Enhancement (WLE)  
Enhances fine details and edges using Laplacian-based filtering while preserving brightness consistency.

### 3. Saliency and Gradient-Based Weighting  
- **Saliency maps** identify perceptually important regions  
- **Gradient weights** emphasize edges and textures  
- Combined weights guide adaptive fusion  

### 4. Multi-Scale Pyramid Fusion  
- Gaussian/Laplacian pyramid decomposition  
- Fusion at multiple scales  
- Seamless reconstruction for artifact-free output  

---

## 📂 Repository Structure

```
├── main.m                      # Main execution script
├── WLE.m                       # Weighted Laplacian Enhancement
├── recover_radiance.m          # Radiance restoration
├── refine_transmission.m       # Transmission refinement
├── saliency_detection.m        # Saliency map computation
├── Gradient_weight.m           # Gradient-based weights
├── gaussian_pyramid.m          # Gaussian pyramid construction
├── pyramidgaussian.m           # Pyramid generation
├── pyramidreduce.m             # Downsampling
├── pyramidexpand.m             # Upsampling
├── pyramiddec.m                # Pyramid decomposition
├── pyramidrec.m                # Pyramid reconstruction
├── FinalResult/                # Output images
├── input_images/               # Input dataset
└── README.md                   # Documentation
```

---

## ⚙️ Requirements

- MATLAB   
- Image Processing Toolbox  

---

## ▶️ How to Run

1. Clone the repository:
```
git clone https://github.com/your-username/your-repo-name.git
```

2. Open MATLAB and add the project to path:
```
addpath(genpath('path_to_repo'));
```

3. Run the main script:
```
main
```

4. Ensure input images are placed in the working directory or `input_images/`.

---
