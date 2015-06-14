Currently, to run the tests, the [XSpec test suite](Writing Scenarios) is transformed into an XSLT stylesheet which imports the stylesheet being tested.  Running *this* stylesheet results in an XML document that holds the results, which is then transformed into an HTML report.  The two stylesheets involved in this process are:

- [generate-xspec-tests.xsl](https://github.com/fgeorges/xspec/blob/master/src/compiler/generate-xspec-tests.xsl), to transform the XSpec document into XSLT
- [format-xspec-report.xsl](https://github.com/fgeorges/xspec/blob/master/src/reporter/format-xspec-report.xsl), to transform the XML report into HTML

Two scripts are provided that will perform this pipeline for you:

- [xspec.bat](https://github.com/fgeorges/xspec/blob/master/bin/xspec.bat), a Windows batch script.
- [xspec.sh](https://github.com/fgeorges/xspec/blob/master/bin/xspec.sh), a bash script for Mac OS X (might work on Linux, but untested).

Note that you will have to edit each script to match the location of Saxon on your system.

To run the Batch/Shell scripts, use the command line:

```shell
xspec my-tests.xspec
```

If you want to use Ant, see [Running With Ant](Running With Ant).

You can also use XProc (which is the preferred way).  To using XProc, just use the harness corresponding to your target processor and language.  The target processor is the processor to run the tests (e.g. Basex, eXist, MarkLogic, Saxon or Zorba) and the target language is XSLT or XQuery.  For instance, [saxon-xslt-harness.xproc](https://github.com/fgeorges/xspec/blob/master/src/harnesses/saxon/saxon-xslt-harness.xproc) runs XSLT test suites using Saxon, and [ml-xquery-harness.xproc](https://github.com/fgeorges/xspec/blob/master/src/harnesses/marklogic/ml-xquery-harness.xproc) sends them to MarkLogic to evaluate them.  For instance:

```shell
java com.xmlcalabash.drivers.Main -i source=my-tests.xspec saxon-xslt-harness.xproc
```

XSpec is also integrated out-of-the-box in [oXygen](http://oxygenxml.com/).
