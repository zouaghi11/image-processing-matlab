% =========================================================================
% Digital Image Processing — Filtering & Analysis
% =========================================================================
% Author  : Amenallah Zouaghi
% Program : Geomatics Engineering, Manouba School of Engineering
% Date    : 2026
%
% Description:
%   This script demonstrates core digital image processing techniques
%   applicable to satellite and aerial imagery preprocessing in remote
%   sensing workflows. Operations include spatial filtering, edge
%   detection, frequency domain analysis, and histogram equalisation.
%
% Relevance to Earth Observation:
%   Spatial filtering is a fundamental preprocessing step in satellite
%   image analysis pipelines — noise reduction before classification,
%   edge detection for feature extraction, and histogram equalisation
%   for radiometric normalisation are standard operations applied to
%   Sentinel, Landsat, and SAR imagery.
%
% Operations covered:
%   1. Image loading and grayscale conversion
%   2. Spatial filtering — Gaussian smoothing, median filter
%   3. Edge detection — Sobel, Canny
%   4. Frequency domain analysis — 2D DFT magnitude spectrum
%   5. Histogram analysis and equalisation
%   6. Comparative visualisation
% =========================================================================

clc; clear; close all;

%% -------------------------------------------------------------------------
% 1. LOAD IMAGE
% -------------------------------------------------------------------------
% Uses MATLAB's built-in 'cameraman' test image.
% To use a real satellite image, replace with:
%   img_color = imread('your_satellite_image.tif');

img_color = imread('cameraman.tif');  % 256x256 grayscale test image

% Convert to grayscale if image is RGB
if size(img_color, 3) == 3
    img_gray = rgb2gray(img_color);
else
    img_gray = img_color;
end

img = double(img_gray);   % Convert to double for processing
fprintf('[INFO] Image loaded. Size: %d x %d pixels\n', size(img,1), size(img,2));

%% -------------------------------------------------------------------------
% 2. SPATIAL FILTERING
% -------------------------------------------------------------------------

% --- 2a. Gaussian smoothing (noise reduction) ---
% Simulates preprocessing step before satellite image classification
sigma = 2;
kernel_size = 2 * ceil(3*sigma) + 1;
gaussian_kernel = fspecial('gaussian', kernel_size, sigma);
img_gaussian = imfilter(img, gaussian_kernel, 'replicate');

fprintf('[INFO] Gaussian filter applied. Kernel size: %dx%d, sigma: %.1f\n', ...
        kernel_size, kernel_size, sigma);

% --- 2b. Median filtering (salt-and-pepper noise removal) ---
% Commonly used in SAR image speckle reduction
img_noisy = imnoise(uint8(img), 'salt & pepper', 0.05);
img_median = medfilt2(double(img_noisy), [3 3]);

fprintf('[INFO] Median filter applied (3x3 kernel) on noisy image.\n');

% --- 2c. Sharpening filter (unsharp masking) ---
sharpening_kernel = fspecial('unsharp', 0.5);
img_sharp = imfilter(img, sharpening_kernel, 'replicate');

fprintf('[INFO] Sharpening filter applied.\n');

%% -------------------------------------------------------------------------
% 3. EDGE DETECTION
% -------------------------------------------------------------------------
% Edge detection is used in satellite imagery for road extraction,
% coastline delineation, and building footprint detection.

% Sobel edge detector
img_sobel = edge(uint8(img), 'sobel');

% Canny edge detector (more robust, widely used in CV pipelines)
img_canny = edge(uint8(img), 'canny', [0.05 0.15]);

fprintf('[INFO] Edge detection complete (Sobel + Canny).\n');

%% -------------------------------------------------------------------------
% 4. FREQUENCY DOMAIN ANALYSIS (2D DFT)
% -------------------------------------------------------------------------
% Frequency analysis is used in satellite image filtering to remove
% periodic noise (e.g. scan line noise in Landsat ETM+ data) and
% to analyse spatial frequency content of terrain.

F = fft2(img);
F_shifted = fftshift(F);
magnitude_spectrum = log(1 + abs(F_shifted));

fprintf('[INFO] 2D Fourier Transform computed.\n');

%% -------------------------------------------------------------------------
% 5. HISTOGRAM ANALYSIS & EQUALISATION
% -------------------------------------------------------------------------
% Histogram equalisation improves contrast in low-dynamic-range
% satellite imagery, particularly useful for hazy or shadowed scenes.

img_uint8   = uint8(img);
img_eq      = histeq(img_uint8);

fprintf('[INFO] Histogram equalisation applied.\n');

%% -------------------------------------------------------------------------
% 6. VISUALISATION
% -------------------------------------------------------------------------

figure('Name', 'Digital Image Processing Pipeline', ...
       'Position', [50 50 1400 900]);

subplot(3,4,1);
imshow(img_uint8);
title('Original Image', 'FontWeight', 'bold');

subplot(3,4,2);
imshow(uint8(img_gaussian));
title(sprintf('Gaussian Smoothing\n(\\sigma = %.0f)', sigma));

subplot(3,4,3);
imshow(img_noisy);
title('Noisy Image\n(Salt & Pepper 5%)');

subplot(3,4,4);
imshow(uint8(img_median));
title('Median Filtered\n(3×3)');

subplot(3,4,5);
imshow(uint8(img_sharp));
title('Sharpened\n(Unsharp Mask)');

subplot(3,4,6);
imshow(img_sobel);
title('Sobel Edge Detection');

subplot(3,4,7);
imshow(img_canny);
title('Canny Edge Detection');

subplot(3,4,8);
imagesc(magnitude_spectrum);
colormap(gca, 'jet');
colorbar;
axis image off;
title('DFT Magnitude Spectrum\n(log scale)');

subplot(3,4,9);
imhist(img_uint8, 64);
title('Original Histogram');
xlabel('Pixel Intensity'); ylabel('Count');

subplot(3,4,10);
imshow(img_eq);
title('Histogram Equalised');

subplot(3,4,11);
imhist(img_eq, 64);
title('Equalised Histogram');
xlabel('Pixel Intensity'); ylabel('Count');

subplot(3,4,12);
imshowpair(img_uint8, img_eq, 'montage');
title('Original vs Equalised');

sgtitle('Digital Image Processing — Geomatics Engineering Practical', ...
        'FontSize', 13, 'FontWeight', 'bold');

fprintf('\n[INFO] Processing complete. All results displayed.\n');

%% -------------------------------------------------------------------------
% 7. PRINT SUMMARY STATISTICS
% -------------------------------------------------------------------------
fprintf('\n--- Image Statistics ---\n');
fprintf('Original  : mean=%.2f  std=%.2f  min=%d  max=%d\n', ...
        mean(img(:)), std(img(:)), min(img(:)), max(img(:)));
fprintf('Smoothed  : mean=%.2f  std=%.2f\n', ...
        mean(img_gaussian(:)), std(img_gaussian(:)));
fprintf('Equalised : mean=%.2f  std=%.2f\n', ...
        mean(double(img_eq(:))), std(double(img_eq(:))));
fprintf('Sobel edges detected : %d pixels\n', sum(img_sobel(:)));
fprintf('Canny edges detected : %d pixels\n', sum(img_canny(:)));
