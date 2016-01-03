Make sure that XSpec is installed correctly by running the help message at the end of the installation process:

- [Installation on Mac/Linux](Installation-on-Mac-and-Linux)
- [Installation on Windows](Installation-on-Windows)

The [tutorial](https://github.com/expath/xspec/tree/master/tutorial) contains an example of XSLT code [escape-for-regex.xslt](https://github.com/expath/xspec/blob/master/tutorial/escape-for-regex.xslt) to be tested and its corresponding XSpec test [escape-for-regex.xspec](https://github.com/expath/xspec/blob/master/tutorial/escape-for-regex.xspec). 

To run the XSpec test for the XSLT code, navigate to your XSpec directory (e.g. `~/xspec/` or `C:\xspec\`) and execute it as follows: 

For Mac/Linux:
```bash
bin/xspec.sh tutorial/escape-for-regex.xspec
```

For Windows:
```dos
bin/xspec.bat tutorial/escape-for-regex.xspec
```

You should get an output similar to this:

```
Creating XSpec Directory at tutorial/xspec...

Creating Test Stylesheet...

Running Tests...
Testing with SAXON HE 9.7.0.1
No escaping
Must not be escaped at all
Test simple patterns
..When encountering parentheses
escape them.
..When encountering a whitespace character class
escape the backslash
result should have one more character than source
When processing a list of phrases
All phrase elements should remain
Strings should be escaped and status attributes should be added
      FAILED

Formatting Report...
passed: 5 / pending: 0 / failed: 1 / total: 6
Report available at tutorial/xspec/escape-for-regex-result.html
Done.
```

5 unit tests went through successfully but one failed. Open the HTML report at tutorial/xspec/escape-for-regex-result.html with your favourite web browser to see the results:

![XSpec HTML Report](https://github.com/expath/xspec/wiki/images/xsltreport.png "XSpec HTML Report")

CONTINUE HERE:
merge content in [Getting-Started.md][Getting-Started.md] and separate into a short Hello XSpec article and a more dig deeper explaining what the test does and how to fix the failing test


