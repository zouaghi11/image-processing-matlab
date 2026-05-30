# Digital Image Processing — MATLAB

A MATLAB script implementing core digital image processing techniques relevant to satellite imagery preprocessing in remote sensing and Earth Observation workflows.

Developed as part of the **Image Processing & Signal Processing** coursework in the Geomatics Engineering programme at Manouba School of Engineering.

---

## Operations Implemented

| Operation | Technique | EO Application |
|-----------|-----------|----------------|
| Noise reduction | Gaussian smoothing | Pre-classification preprocessing |
| Impulse noise removal | Median filtering | SAR speckle reduction |
| Feature enhancement | Unsharp masking | Detail recovery in low-contrast scenes |
| Edge detection | Sobel operator | Road / coastline extraction |
| Edge detection | Canny operator | Building footprint detection |
| Frequency analysis | 2D DFT magnitude spectrum | Periodic noise identification |
| Contrast enhancement | Histogram equalisation | Hazy / shadowed image correction |

---

## Requirements

- MATLAB R2020a or later
- Image Processing Toolbox

## Usage

```matlab
% Run directly in MATLAB — uses built-in cameraman test image
image_processing
```

To use a real satellite image (GeoTIFF):
```matlab
img_color = imread('your_sentinel_band.tif');
```

---

## Relevance to Remote Sensing

These operations form the preprocessing backbone of satellite image analysis pipelines:

- **Gaussian and median filtering** are applied before classification of Sentinel-2 and Landsat imagery to reduce sensor noise
- **Canny edge detection** is a standard step in road network extraction and urban mapping from high-resolution imagery
- **Histogram equalisation** improves visual interpretation and classifier performance on low-contrast satellite scenes
- **2D DFT analysis** is used to identify and remove scan-line noise artifacts common in older satellite sensors (e.g. Landsat ETM+ SLC-off)

---

## Author

**Amenallah Zouaghi**  
Geomatics Engineering Student  
Manouba School of Engineering, Tunisia  
amenallahzouaghi750@gmail.com
