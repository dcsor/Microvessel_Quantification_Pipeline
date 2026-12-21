Image analysis pipeline to quantify microvessel structures as described in "A Novel In Vitro Assay for Quantifying Endothelial Cell and Pericyte Interactions" by Csordas DJ, Cucuzzella LC, Kim JS, Peirce SM in Microcirculation, 2027.

Analysis is mostly performed in CellProfiler with pre-processing in Fiji/ImageJ. To conduct the pre-processing, the BioVoxxel Toolbox will need to be installed.

Link to paper: https://onlinelibrary.wiley.com/doi/full/10.1111/micc.70110 .
CellProfiler download: https://cellprofiler.org/ .
Fiji download: https://imagej.net/software/fiji/downloads .
BioVoxxel Toolbox: https://imagej.net/plugins/biovoxxel-toolbox .

The following instructions are to run the general pipeline. Some numerical values (such as pseudo flat field correct, subtract background, or settings in CellProfiler) may have to be adjusted based on the microscope settings images were taken on.

Comments are made within pipeline files to explain each steps. Within the pipeline, EC refers to endothelial cells and PC refers to pericytes.


Instructions: 

Image Sorting 
1.	Renames files if necessary
2.	Puts all files in one central folder for easier ImageJ macro
3.	Put brightfield, green channel, and red channels into separate folder

Green Fluorescent Pre-Processing (ImageJ)
“1 cellprofiler_green_image_preprocess.ijm”
1.	Drag stack of images into ImageJ
2.	Auto adjust brightness and contrast
3.	BioVoxxel pseudo flat field correct at 20
4.	Use BioVoxxel Convoluted Background Subtraction at Gaussian 30
5.	Auto adjust brightness and contrast
6.	Apply despeckle
7.	Save stack as single images

Red Fluorescent Pre-Processing (ImageJ)
“2 cellprofiler_red_image_preprocess.ijm”
1.	Drag stack of images into ImageJ
2.	BioVoxxel pseudo flat field correct at 70
3.	Auto adjust brightness and contrast
4.	Subtract background at 50, sliding paraboloid
5.	Auto adjust brightness and contrast
6.	Save stack as single images

CellProfiler
“3 Colocalization Pipeline”
1.	Run pipeline
