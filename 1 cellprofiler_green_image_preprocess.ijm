macro "co-culture_process_green" {

// Paths needed to change before running macro
input_path="folder_path" //folder of consolidated images (no subfolder)
output_path="folder_path" //processed exported images

File.openSequence(input_path); //importing as stack for easy processing

// autobrightness
for (i = 1; i <= nSlices(); i++) //look to autobrighten each image in each stack
	{
		setSlice(i);
		run("Enhance Contrast", "saturated=0.35");
		run("Apply LUT", "slice");
		//run("Next Slice [>]");
	}

run("Pseudo flat field correction", "blurring=20 hide stack"); //flat field correction

// convoluted subtraction. Must be done on each slice individually
for (i = 1; i <= nSlices(); i++) //look to autobrighten each image in each stack
	{
		setSlice(i);
		run("Convoluted Background Subtraction", "convolution=Gaussian radius=30 slice");
		//run("Next Slice [>]");
	}

// autobrightness
for (i = 1; i <= nSlices(); i++) //look to autobrighten each image in each stack
	{
		setSlice(i);
		run("Enhance Contrast", "saturated=0.35");
		run("Apply LUT", "slice");
		//run("Next Slice [>]");
	}

run("Despeckle", "stack"); //despeckle images once

run("Image Sequence... ", "dir=&output_path format=TIFF use"); //exporting as single images
}

