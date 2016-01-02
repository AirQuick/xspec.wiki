## Requirements
XSpec requires the Saxon XSLT and XQuery processor which can come in different flavours:

- [Saxon HE](http://sourceforge.net/projects/saxon/files/Saxon-HE) (open source)
- [Saxon PE/EE](http://saxonica.com/download/download_page.xml) (commercial products)

## Mac/Linux Installation

1. Download the latest version of XSpec from the [release page](http://code.google.com/p/xspec/downloads/list).  
2. Unzip the archive to a location on your local drive. For this installation both XSpec and Saxon are assumed to be in `~/xspec`.
3. Set up the Saxon environment variables. You can either set `$SAXON_HOME` to the location of the Saxon jar file, e.g.:
```bash
export SAXON_HOME=~/xspec/saxon9he.jar
```
or alternatively set `$SAXON_CP` to the full classpath containing Saxon, e.g.:
```bash
export SAXON_CP=/path/to/saxon/
```
You can check that the environment variable is set with:
```bash
echo $SAXON_HOME
```
`SAXON_CP` has precedence over `SAXON_HOME`.

If you want to make the change permanent, set the environment variable in your shell profile (e.g. `~/.bashrc or` `~/.bash_profile`).  

CONTINUE HERE
4. Open `c:\xspec\bin\xspec.bat` in your favourite text editor and change the value on line 3 to the location of your Saxon JAR. For example:
```dos
SET CP=C:\xspec\saxon9he.jar
```
4. Open up a command prompt, navigate to `C:\xspec\` and test the batch script with this command:
```dos
xspec.bat
```
The output should be the following usage summary: 
```
File not found.
Usage:
   xspec filename [coverage]
     filename should specify an XSpec document
     if coverage is specified, outputs test coverage report
```
Congratulations! You have successfully installed XSpec!

For the shell script, you have to define either `$SAXON_HOME` (to point to the directory you installed Saxon) or `$SAXON_CP` (a full classpath containing Saxon). If you move the script, you have to define the environment variable `$XSPEC_HOME`.

Just follow your system's conventions regarding applications.  For instance, you can add the directory to your `$PATH`.  Personally, I have a directory `~/bin/` which is already in my `$PATH`.  I just create a new script for each program I install, which just runs the original one, still in its original directory.

