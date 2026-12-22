## Image analysis pipeline as described in: A Novel In Vitro Assay for Quantifying Endothelial Cell and Pericyte Interactions
### By David J. Csordas, Lily C. Cucuzzella, John S. Kim, Shayn M. Peirce, Published in Microcirculation, 2027

**Citation:**
* Csordas, D. J., Cucuzzella, L. C., Kim, J. S., & Peirce, S. M. (2027). A novel in vitro assay for quantifying endothelial cell and pericyte interactions. Microcirculation, 34(1), e70110.

Analysis is mostly performed in CellProfiler with pre-processing in Fiji/ImageJ. To conduct the pre-processing, the BioVoxxel Toolbox will need to be installed.

1. Link to paper: https://onlinelibrary.wiley.com/doi/full/10.1111/micc.70110
2. CellProfiler download: https://cellprofiler.org/
3. Fiji download: https://imagej.net/software/fiji/downloads
4. BioVoxxel Toolbox: https://imagej.net/plugins/biovoxxel-toolbox

The following instructions are to run the general pipeline. Some numerical values (such as pseudo flat field correct, subtract background, or settings in CellProfiler) may have to be adjusted based on the microscope settings images were taken on.

Comments are made within pipeline files to explain each steps. Within the pipeline, EC refers to endothelial cells and PC refers to pericytes.

## Instructions: 

### Image Sorting 
1.	Renames files if necessary
2.	Puts all files in one central folder for easier ImageJ macro
3.	Put brightfield, green channel, and red channels into separate folder

### Green Fluorescent Pre-Processing (ImageJ)
“1 cellprofiler_green_image_preprocess.ijm”
1.	Drag stack of images into ImageJ
2.	Auto adjust brightness and contrast
3.	BioVoxxel pseudo flat field correct at 20
4.	Use BioVoxxel Convoluted Background Subtraction at Gaussian 30
5.	Auto adjust brightness and contrast
6.	Apply despeckle
7.	Save stack as single images

### Red Fluorescent Pre-Processing (ImageJ)
“2 cellprofiler_red_image_preprocess.ijm”
1.	Drag stack of images into ImageJ
2.	BioVoxxel pseudo flat field correct at 70
3.	Auto adjust brightness and contrast
4.	Subtract background at 50, sliding paraboloid
5.	Auto adjust brightness and contrast
6.	Save stack as single images

### CellProfiler
“3 Colocalization Pipeline”
1.	Run pipeline
