## Requirements
XSpec requires [Java JRE](https://docs.oracle.com/goldengate/1212/gg-winux/GDRAD/java.htm#BGBFJHAB) and the Saxon XSLT and XQuery processor. Saxon can be downloaded from:

- [Saxon HE](http://sourceforge.net/projects/saxon/files/Saxon-HE) (open source)
- [Saxon PE/EE](http://saxonica.com/download/download_page.xml) (commercial products)

For this installation the Saxon JAR (e.g. `saxon9he.jar`) is assumed to be in `~/saxon`. 

## Mac/Linux Installation

1. Clone the master branch of XSpec from GitHub:

   ```bash
   git clone https://github.com/xspec/xspec.git
   ```
   For this installation XSpec is assumed to be cloned to `~/xspec`.
2. Set up the Saxon environment variables. You can either set `SAXON_HOME` to the location of the Saxon jar file:

   ```bash
   export SAXON_HOME=~/saxon
   ```
   or alternatively set `SAXON_CP` to the full classpath containing the Saxon jar file:

   ```bash
   export SAXON_CP=~/saxon/saxon9he.jar
   ```
   You can check that the environment variable is set with:

   ```bash
   echo $SAXON_HOME
   ```
   `SAXON_CP` has precedence over `SAXON_HOME`.

   If you want to make the change permanent, set the environment variable in your shell profile (e.g. `~/.bashrc` or `~/.bash_profile`).  

3. Open up a terminal, navigate to `~/xspec`, make sure that the file `bin/xspec.sh` is executable, and test the shell script with this command:

   ```bash
   bin/xspec.sh -h
   ```
   The output should be the following usage summary: 

   ```console
   Saxon script not found, invoking JVM directly instead.
   
   Usage: xspec [-t|-q|-s|-c|-j|-catalog file|-h] file [coverage]
   
     file           the XSpec document
     -t             test an XSLT stylesheet (the default)
     -q             test an XQuery module (mutually exclusive with -t and -s)
     -s             test a Schematron schema (mutually exclusive with -t and -q)
     -c             output test coverage report (XSLT only)
     -j             output JUnit report
     -catalog file  use XML Catalog file to locate resources
     -h             display this help message
     coverage       deprecated, use -c instead
   ```

Congratulations! You have successfully installed XSpec!

To make the XSpec script more portable and invoke it from anywhere, add a script invoking `xspec.sh` in `/usr/bin`. To move `xspec.sh` out of the XSpec installation directory, you must set the environment variable `XSPEC_HOME` to the location where XSpec is stored.