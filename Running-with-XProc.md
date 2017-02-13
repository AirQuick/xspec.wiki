## Introduction

[XProc](http://xproc.org/) is a language to define XML pipelines. It is a [W3C recommendation](https://www.w3.org/TR/xproc/) and there are several [XProc implementations](http://xproc.org/implementations/).

## Run an XSpec test with XProc

In order to run XSpec tests with XProc an XProc implementation needs to be installed. [XML Calabash](http://xmlcalabash.com/) is used here as an example and the [Saxon XProc harness](https://github.com/xspec/xspec/blob/master/src/harnesses/saxon/saxon-xslt-harness.xproc) is employed to run the XSpec tests with XProc.

1. Download the zip file of [XML Calabash' latest release](https://github.com/ndw/xmlcalabash1/releases) and unzip it to a local path (e.g. ```/tmp/xmlcalabash``` for Linux/MacOS or ```C:\xmlcalabash``` for Windows). Make sure you download the zip file as libraries are required (using only the jar file won't work). XML Calabash version 1.1.15-97 is used here.  
2. Make sure Java is installed, e.g.:

    ```
    java -version
    ``` 
3. Make sure XSPec is available in a local path (e.g. ```/tmp/xspec``` for Linux/MacOS or ```C:\xspec``` for Windows).
4. Run an XSpec test as follows:

    For Linux/MacOS:
    ```bash
    java -cp /tmp/xmlcalabash/xmlcalabash-1.1.15-97.jar com.xmlcalabash.drivers.Main \
         -i source=/tmp/xspec/tutorial/escape-for-regex.xspec \
         xspec-home=file:///tmp/xspec/ \
         -o result=/tmp/xspec/tutorial/escape-for-regex-result.html \
         /tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc
    ```

    For Windows:
    ```winbatch
    java -cp C:\xmlcalabash\xmlcalabash-1.1.15-97.jar com.xmlcalabash.drivers.Main ^
          -i source=C:/xspec/tutorial/escape-for-regex.xspec ^
          xspec-home=file:///C:/xspec/ ^
          -o result=C:/xspec/tutorial/escape-for-regex-result.html ^
          C:\xspec\src\harnesses\saxon\saxon-xslt-harness.xproc
    ```

    where:

    ```-cp``` is the classpath where XML Calabash is installed

    ```-i source``` is the input port with the XSpec test to be executed

    ```-o result``` is the output port where the HTML report will be stored

    ```xspec-home``` is the absolute URI of the XSpec installation

    ```saxon-xslt-harness.xproc``` is the Saxon XProc harness    

   The output result from the command line may look like this:

    ```
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:Testing with SAXON HE 9.7.0.11
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:No escaping
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:Must not be escaped at all
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:Test simple patterns
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:..When encountering parentheses
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:escape them.
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:..When encountering a whitespace character class
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:escape the backslash
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:result should have one more character than source
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:When processing a list of phrases
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:All phrase elements should remain
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:Strings should be escaped and status attributes should be added
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:41:44:      FAILED
    INFO : file:/tmp/xspec/src/harnesses/saxon/saxon-xslt-harness.xproc:58:33:passed: 5 / pending: 0 / failed: 1 / total: 6
    ```