macro "co-culture_process_red" {

// Paths needed to change before running macro
input_path="folder_path" //folder of consolidated images (no subfolder)
output_path="folder_path" //processed exported images

File.openSequence(input_path); //importing as stack for easy processing

run("Pseudo flat field correction", "blurring=70 hide stack"); //flat field correction

for (i = 1; i <= nSlices(); i++) //look to autobrighten each image in each stack
	{
		setSlice(i);
		run("Enhance Contrast", "saturated=0.35");
		run("Apply LUT", "slice");
		//run("Next Slice [>]");
	}

run("Subtract Background...", "rolling=50 sliding");

for (i = 1; i <= nSlices(); i++) //look to autobrighten each image in each stack
	{
		setSlice(i);
		run("Enhance Contrast", "saturated=0.35");
		run("Apply LUT", "slice");
		//run("Next Slice [>]");
	}


run("Image Sequence... ", "dir=&output_path format=TIFF use"); //exporting as single images
}