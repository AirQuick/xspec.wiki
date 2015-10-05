## Requirements
XSpec requires the Saxon XSLT and XQuery processor which can come in different flavours:

- [Saxon HE](http://sourceforge.net/projects/saxon/files/Saxon-HE) (open source)
- [Saxon PE/EE](http://saxonica.com/download/download_page.xml) (commercial products)

If you use the [oXygen XML editor](http://www.oxygenxml.com), XSpec and its dependencies are included by default from version 14.0. 

## Windows Installation

1. Download the latest version of XSpec from the [release page](http://code.google.com/p/xspec/downloads/list).  
2. Unzip the archive to a location on your local drive. For this installation both XSpec and Saxon are assumed to be in `C:\xspec\`.
3. Open `c:\xspec\bin\xspec.bat` in your favourite text editor and change the value on line 3 to the location of your Saxon JAR. For example:
```dos
SET CP=C:\xspec\saxon9he.jar
```
4. Open up a command prompt, navigate to `C:\xspec\` and test the batch script with this command:
```dos
xspec.bat
```
The output should be the following usage summary: 
```
 Usage:
   xspec filename [coverage]
     filename should specify an XSpec document
     if coverage is specified, outputs test coverage report
```
Congratulations! You have successfully installed XSpec!