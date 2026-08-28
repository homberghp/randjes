# Randjes

A simple Windows CMD + Perl script to use ImageMagick to add borders (randjes) and a description text to a set of JPEG images.

## Prerequisties

* You need [ImageMagick](https://imagemagick.org/download/#windows) installed.
* You need a version of Perl. Tested with [Strawberry Perl](https://strawberryperl.com/). 

## Installation
Copy the files in the bin directory into a directory in your PATH.

* Best is to add a bin directory in your home directory and add that to your PATH.

 Add a shortcut (Dutch: snelkoppeling) to the cmd file `randjes.cmd`. Make sure to remove the starting directory in the properties of the shortcut. (Make this empty).

## Usage

Make sure there is a CSV file called `randjes.csv` in the directory containing your images, with a line per image, specifying the filename of the image,
the name of the output file, and the description you want added to the image in the output file.

* Creating a CSV file is best done with LibreOffice Calc or Excel. Make sure you save it as a CSV file with a comma (,) as separator.
* This version does not modify the input image. Only the output file contains the border (randje) and the text.
* If the input file does not exist, that line is simply ignored.
* If the output file (already) exists, the line is ignored. This lets you keep all images in one randjes.csv file per directory and add new images as you go.
* Only the first three columns of the CSV file are used.
### Commandline

Open Command Prompt in the directory containing your images and the CSV file `randjes.csv`. Use the cd command for that.
Execute the `randjes` command.

### Drag and drop

In Windows Explorer, drop any file in the directory containing the images and the CSV file onto the shortcut.

* It does not matter which one, but `randjes.csv` would be the most logical.




