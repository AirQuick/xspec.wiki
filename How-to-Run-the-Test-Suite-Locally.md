XSpec is automatically tested via Travis, Azure Pipelines and AppVeyor every time a pull request is submitted or merged into the master branch. Contributors can also run the test suite locally before submitting a pull request, this usually avoids breaking tests and speeds up the review process. 

## Contents

- [Installing Prerequisites](#installing-prerequisites)
- [Installing Dependencies](#installing-dependencies)
- [Running Test Suites](#running-test-suites)
- [Tips](#tips)

## Installing Prerequisites

### Java

As always, Java Runtime Environment must be installed.

<details>
<summary>Details</summary>

#### Linux

```shell
sudo apt install default-jre
```

#### Windows

Download the installer from [Java SE Runtime Environment 8](https://www.oracle.com/technetwork/java/javase/downloads/jre8-downloads-2133155.html) and run it to complete the installation.

</details>

### Bats

For Linux/macOS, you need [Bats](https://github.com/bats-core/bats-core):

<details>
<summary>Details</summary>

#### Linux

```shell
sudo apt install bats
```

#### Windows

Bats is not necessary.

</details>

## Installing Dependencies

This is the list of dependencies that need to be downloaded (for the current version used in XSpec, check the relevant version number in [appveyor.yaml](https://github.com/xspec/xspec/blob/master/appveyor.yml)):

- [Saxon-HE for Java](https://sourceforge.net/projects/saxon/files/Saxon-HE/) (or [PE or EE for Java](http://www.saxonica.com/download/java.xml) if you have a license)
- [Ant](https://ant.apache.org/bindownload.cgi)
- [XML Calabash](https://github.com/ndw/xmlcalabash1/releases)
- [XML Resolver](http://central.maven.org/maven2/xml-resolver/xml-resolver/1.2/xml-resolver-1.2.jar)
- [Jing](https://github.com/relaxng/jing-trang/releases)
- [BaseX](http://files.basex.org/maven/org/basex/basex/)

Download and extract them. When available, it is recommended to download and extract the full zip files rather than just the .jar file as there are often additional dependencies. 

Once all the dependencies are extracted in their own directories, the corresponding environment variables need to be set as in the table below (example values are provided):

Variable name | Example variable value (Linux/macOS) | Example variable value (Windows) |
--- | --- | --- |
PATH | **/tmp/apache-ant-1.9.8/bin**:/other/paths | **C:\apache-ant-1.9.8\bin**;C:\other\paths | 
SAXON_JAR | /tmp/saxon/saxon9he.jar | C:\saxon\saxon9he.jar |
XMLCALABASH_JAR | /tmp/xmlcalabash/xmlcalabash-1.1.21-97.jar | C:\xmlcalabash\xmlcalabash-1.1.21-97.jar |
XML_RESOLVER_JAR | /tmp/xml-commons-resolver-1.2/xml-resolver-1.2.jar | C:\xml-commons-resolver-1.2\xml-resolver-1.2.jar |
JING_JAR | /tmp/jing/jing.jar | C:\jing\jing.jar |
BASEX_JAR | /tmp/basex/BaseX.jar | C:\basex\BaseX.jar |

### Linux/macOS

To download the dependencies and set up the required environment variables for the current terminal, you can use `test/ci/install-deps.sh`. Be sure to run it with `source`:

<details>
<summary>Details</summary>

```shell
# for downloading test dependency
sudo apt install curl

# Specify versions...
ANT_VERSION=1.10.7
SAXON_VERSION=9.9.1-6
JING_VERSION=20181222
XMLCALABASH_VERSION=1.1.30-99
BASEX_VERSION=9.3.1

# ...and install test dependencies for this terminal
source ./test/ci/install-deps.sh
```

</details>

Check the dependencies with `test/ci/print-env.sh`:

<details>
<summary>Details</summary>

(Some lines omitted for brevity.)

```console
$ ./test/ci/print-env.sh

=== Print Java version
java version "1.8.0_151"

=== Print Ant version
Apache Ant(TM) version 1.10.7 compiled on September 1 2019

=== Print Saxon version
SAXON-HE 9.9.1.6J from Saxonica (build 120513)

=== Check XML Calabash
XML Calabash version 1.1.30, an XProc processor.

=== Print XML Resolver version
XmlResolver 1.2

=== Check Jing
Jing version 20181222

=== Check BaseX
BaseX 9.3.1 [Standalone]

=== Check BaseX server start and stop
HTTP Server was started (port: 8984).
HTTP Server was stopped (port: 8984).

=== Print Bats version
Bats 0.4.0

=== Print environment variables
JING_JAR=/tmp/xspec/jing/jing.jar
XMLCALABASH_JAR=/tmp/xspec/xmlcalabash/xmlcalabash-1.1.30-99/xmlcalabash-1.1.30-99.jar
XML_RESOLVER_JAR=/tmp/xspec/xml-resolver/resolver.jar
BASEX_JAR=/tmp/xspec/basex/basex/BaseX.jar
SAXON_JAR=/tmp/xspec/saxon/saxon9he.jar
```

</details>

### Windows

To download the dependencies and set up the required environment variables for the current command prompt, you can use `test\ci\install-deps.cmd` (requires Windows 10 1803 or later, or native `curl` and `7z` commands installed):

<details>
<summary>Details</summary>

```winbatch
rem Specify versions...
set ANT_VERSION=1.10.7
set SAXON_VERSION=9.9.1-6
set JING_VERSION=20181222
set XMLCALABASH_VERSION=1.1.30-99
set BASEX_VERSION=9.3.1

rem ...and install test dependencies for this command prompt
test\ci\install-deps.cmd
```

</details>

You can check that the dependencies are installed correctly with `test\ci\print-env.cmd` from the Windows command line:

<details>
<summary>Details</summary>

(Some lines omitted for brevity.)

```console
C:\xspec>test\ci\print-env.cmd

=== Print Java version
openjdk version "1.8.0_222"

=== Print Ant version
Apache Ant(TM) version 1.10.7 compiled on September 1 2019

=== Print Saxon version
SAXON-HE 9.9.1.6J from Saxonica (build 120513)

=== Check XML Calabash
XML Calabash version 1.1.30, an XProc processor.

=== Print XML Resolver version
XmlResolver 1.2

=== Check Jing
Jing version 20181222

=== Check BaseX
BaseX 9.3.1 [Standalone]

=== Check BaseX server start and stop
HTTP Server was started (port: 8984).
HTTP Server was stopped (port: 8984).

=== Print environment variables
BASEX_JAR=C:\Users\VSSADM~1\AppData\Local\Temp\xspec\basex\basex\BaseX.jar
JING_JAR=C:\Users\VSSADM~1\AppData\Local\Temp\xspec\jing\jing.jar
SAXON_JAR=C:\Users\VSSADM~1\AppData\Local\Temp\xspec\saxon\saxon9he.jar
XMLCALABASH_JAR=C:\Users\VSSADM~1\AppData\Local\Temp\xspec\xmlcalabash\xmlcalabash-1.1.30-99\xmlcalabash-1.1.30-99.jar
XML_RESOLVER_JAR=C:\Users\VSSADM~1\AppData\Local\Temp\xspec\xml-resolver\resolver.jar
```

</details>

## Running Test Suites

After installing the [prerequisites](#installing-prerequisites) and the [dependencies](#installing-dependencies), you should now be able to run the XSpec test suites on your machine. Go to the xspec directory on the branch you want to test, navigate to the directory `test`, and run the following scripts for executing the full test suite:

- [Bats tests](#bats-tests)
- [XSpec tests](#xspec-tests)
- [End-to-end tests](#end-to-end-tests)

### Bats tests

This test suite ensures that XSpec behaves as expected under specific conditions.
If you are missing a dependency, the test suite should be able to tell you what is missing or skip some tests.

<details>
<summary>Details</summary>

#### Linux/macOS

```console
$ ./run-bats.sh
...
75 tests, 0 failures
```

#### Windows

It should end with `EXIT_CODE=0`.

```console
C:\xspec\test>run-bats.cmd
=== START TEST CASES ================================================
...
=== END TEST CASES ==================================================
EXIT_CODE=0
```

</details>

### XSpec tests

This test suite ensures that `test/*.xspec` files produce no Failure result on Schematron/XQuery/XSLT, which ensures there is no regression in the core logic of XSpec (`src/compiler` in particular). See [README](https://github.com/xspec/xspec/tree/master/test/ant) for details.

It should end with `BUILD SUCCESSFUL`.

<details>
<summary>Details</summary>

#### Linux/macOS

```console
$ ./run-xspec-tests-ant.sh
Buildfile: .../xspec/test/ant/build.xml
...
BUILD SUCCESSFUL
Total time: 3 minutes 55 seconds
```

#### Windows

```console
C:\xspec\test>run-xspec-tests-ant.cmd
...
Buildfile: C:\xspec\test\ant\build.xml
...
BUILD SUCCESSFUL
Total time: 1 minute 3 seconds
```

#### oXygen

Instead of running the script, you can run the test suite on oXygen.

1. Open `test/ant/build.xml` in oXygen.
1. In the **Transformation Scenarios** pane, select **ANT (with Saxon 9 EE XSLT support)** and apply it. (You may want to duplicate it and set `-silent` in **Additional arguments**.)

</details>

### End-to-end tests

This test suite ensures that `test\end-to-end\cases\*.xspec` files produce the report files as expected on Schematron/XQuery/XSLT. See [README](https://github.com/xspec/xspec/tree/master/test/end-to-end) for details.

It should end with `BUILD SUCCESSFUL`.

<details>
<summary>Details</summary>

#### Linux/macOS

```console
$ ./end-to-end/run-e2e-tests.sh
Buildfile: .../xspec/test/end-to-end/ant/run-e2e-tests/build.xml
...
BUILD SUCCESSFUL
Total time: 2 minutes 31 seconds
```

#### Windows

```console
C:\xspec\test>end-to-end\run-e2e-tests.cmd
...
Buildfile: C:\xspec\test\end-to-end\ant\run-e2e-tests\build.xml
...
BUILD SUCCESSFUL
Total time: 52 seconds
```

#### oXygen

Instead of running the script, you can run the test suite on oXygen.

1. Open `test/end-to-end/ant/run-e2e-tests/build.xml` in oXygen.
1. In the **Transformation Scenarios** pane, select **ANT (with Saxon 9 EE XSLT support)** and apply it. (You may want to duplicate it and set `-silent` in **Additional arguments**.)

</details>

## Tips
* Windows virtual machines for various hypervisers including [VirtualBox](https://www.virtualbox.org/) are available for testing. They are valid for 90 days and can be downloaded at the [Microsoft website](https://developer.microsoft.com/en-us/microsoft-edge/tools/vms/).
* To set up system environment variables in Windows, click on the Start menu, search for `environment variables` and click on `Edit environment variables for your account`. The Environment Variables window opens up. Click on `New` and set up the environment variables. Note that `Path` is likely to exist already on the system so select it, click on `Edit`, go to the end, add a `;` to add a new value, and set it. 
* Do not try to run all the test suite commands in parallel in multiple shell windows, as the commands can interfere with each other.
* Do not press Ctrl+c before the tests finish running. That could cause intermediate files to remain in your workspace, which could cause your next test run to fail.
* If you have in-progress test files with file names ending with `.xspec`, they might get run as part of the test suite. If you expect them to fail and don't want those failures to interfere with the test suite results, you can mark failing scenarios as pending or rename the files to avoid ending with `.xspec`.
* By default, [XSpec tests](#xspec-tests) and [End-to-end tests](#end-to-end-tests) are multi-threaded. Multi-threading may intermingle the Ant log of different tests. To run the tests sequentially and get a straight log, specify `thread.count=1`:
  ```winbatch
  run-xspec-tests-ant.cmd -Dthread.count=1
  ```
* (Only for Windows) If you want to start Bats tests from a specific case and skip all its preceding cases, you can set its case number as the first parameter of `run-bats.cmd`:
   ```console
   C:\xspec>test\run-bats.cmd 88
   === START TEST CASES ================================================
   CASE #88: Trace listener should not hardcode output dir #655
   ...
   ...PASS
   CASE #89: x:like errors
   ...
   ```