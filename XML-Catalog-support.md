XSpec can use an [OASIS XML Catalog](https://www.oasis-open.org/committees/tc_home.php?wg_abbrev=entity) to map references to resources to known resources. The reasons for using an XML Catalog in XSpec are generally the same as the reasons for using an XML Catalog in other environments. In XSpec specifically, if a system under test or a test scenario relies on files that are retrieved over a network, an XML Catalog that points to local copies of the resources may: reduce the execution time of tests, allow test to run when network resources are not available, and isolate tests from being affected by changes to the external resources.

In order to use XML Catalogs with XSpec an XML Catalog Resolver must be included in the Java classpath. The XML Catalog Resolver from Apache is available at [this link](http://central.maven.org/maven2/xml-resolver/xml-resolver/1.2/xml-resolver-1.2.jar).

The examples below use files that are available in the `test/catalog` folder in the GitHub repository.

## Using an XML Catalog with xspec.bat and xspec.sh

The options for using an XML Catalog with `xspec.bat` and `xspec.sh` were introduced in XSpec version 1.1.0. If you are using an older version of XSpec you will need to update to at least version 1.1.0 in order to use the XML Catalog options.

If you have installed XSpec by setting the SAXON_HOME environment variable, the xml-resolver jar should be named `xml-resolver-1.2.jar` and placed in the same folder as the Saxon jar.

If you have installed XSpec by setting the SAXON_CP environment variable, SAXON_CP should be updated to include the location of the xml-resolver jar. For example:

Windows:
```winbatch
set SAXON_CP=C:\path\to\saxon9he.jar;C:\path\to\xml-resolver-1.2.jar
```

Mac/Linux:
```bash
export SAXON_CP=~/path/to/saxon9he.jar:~/path/to/xml-resolver-1.2.jar
```

There are two ways to provide XSpec with the location of the XML Catalog file, using a command line parameter `-catalog` or an environment variable XML_CATALOG.

The command line parameter `-catalog` can be used to specify the location of an XML Catalog file. For example:

Windows:
```winbatch
bin\xspec.bat -catalog test\catalog\catalog-01-catalog.xml test\catalog\catalog-01-xslt.xspec
```

Mac/Linux:
```shell
bin/xspec.sh -catalog test/catalog/catalog-01-catalog.xml test/catalog/catalog-01-xslt.xspec
```

Alternatively, the environment variable XML_CATALOG can be used to specify the location of an XML Catalog file. For example:

Windows:
```winbatch
set XML_CATALOG=test\catalog\catalog-01-catalog.xml 
bin\xspec.bat test\catalog\catalog-01-xslt.xspec
```

Mac/Linux:
```bash
export XML_CATALOG=test/catalog/catalog-01-catalog.xml 
bin/xspec.sh test/catalog/catalog-01-xslt.xspec
```

## Using an XML Catalog with Ant

An XML Catalog can be used when running XSpec with Ant. The location of the XML catalog must be provided using the `catalog` property.

The xml-resolver jar must be available to Ant. The path to the xml-resolver jar, along with the path to the Saxon jar, may be provided using the `-lib` parameter. For example:

Windows:
```winbatch
ant -Dxspec.xml=test\catalog\catalog-01-xslt.xspec ^
 -Dcatalog=test\catalog\catalog-01-catalog.xml ^
 -lib C:\path\to\saxon9he.jar ^
 -lib C:\path\to\xml-resolver-1.2.jar
```

Mac/Linux:
```bash
ant -Dxspec.xml=test/catalog/catalog-01-xslt.xspec \
 -Dcatalog=test/catalog/catalog-01-catalog.xml \
 -lib C:/path/to/saxon9he.jar \
 -lib C:/path/to/xml-resolver-1.2.jar
```

If you want to omit the `-lib` parameters, you can place the xml-resolver jar and the Saxon jar in one of [the Ant library folders](https://ant.apache.org/manual/running.html#libs) such as `~/.ant/lib` on Mac/Linux or `%USERPROFILE%\.ant\lib` on Windows.