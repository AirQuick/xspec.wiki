## Introduction

According to [Wikipedia](https://en.wikipedia.org/wiki/Code_coverage), code coverage is a measure (usually expressed in percentage) of the amount of source code tested by a test suite. XSpec supports code coverage for XSLT and provides a report highlighting the lines of code tested by an XSpec test.    

## Requirements

Code coverage in XSpec requires the following dependencies to work properly:

- [Saxon 9 EE or Saxon 9 PE](http://www.saxonica.com/download/download_page.xml) - code coverage makes use of extension functions which are [only available with these two versions of Saxon](http://www.saxonica.com/html/documentation/extensions/functions/saxon-extension-functions.html).
- [Java JRE 1.8](http://www.oracle.com/technetwork/java/javase/downloads/index.html) - check your version of Java with:

    ```shell
    java -version
    ```

## Tutorial

The code coverage report is generated when the `-c` option is included when running XSpec. This is an example of code coverage with the provided tutorial example included in XSpec:

```shell
$ bin/xspec.sh -c tutorial/escape-for-regex.xspec    
Saxon script not found, invoking JVM directly instead.

Creating Test Stylesheet...

Running Tests...
Collecting test coverage data; suppressing progress report...
****************************************
controller=net.sf.saxon.Controller@680362a

Formatting Report...
passed: 5 / pending: 0 / failed: 1 / total: 6
Report available at tutorial/xspec/escape-for-regex-coverage.html
Done.
```

This generates the following HTML report:

![Code Coverage Report](images/code-coverage.png "Code Coverage Report")

Each line is color-coded:

![ignored](https://placehold.jp/14/ffffff/999999/100x20.png?text=ignored)

![hit](https://placehold.jp/14/ffffff/000000/100x20.png?text=hit)

![missed](https://placehold.jp/14/aa3333/ffffff/100x20.png?text=missed)

## Limitations

Code coverage is currently supported only for XSLT. Code coverage for XQuery is [in development](https://github.com/xspec/xspec/issues/36).  