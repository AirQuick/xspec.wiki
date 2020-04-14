## Java

XSpec requires Java Runtime Environment.

XSpec is tested on Java 8 (recommended) and 11 (OpenJDK).


## Saxon

XSpec requires Saxon XSLT processor running on Java.

Saxon can be downloaded from:

- [Saxon HE](http://sourceforge.net/projects/saxon/files/Saxon-HE) (open source)
- [Saxon PE/EE](http://saxonica.com/download/download_page.xml) (commercial products)

XSpec is tested on Saxon 9.9 (recommended), 9.8, 10 and 9.7.

### Saxon 9.7 (or less) is deprecated

XSpec is not fully tested on Saxon 9.7.

For the moment, XSpec is partially tested on 9.7. However, at some point in the near future, XSpec will stop being tested at all on 9.7. It is highly likely XSpec will stop functioning on 9.7 HE then.

## XQuery processor

Testing XQuery requires an XQuery processor. XSpec is tested with the following XQuery processors:

* [Saxon](https://github.com/xspec/xspec/wiki/Getting-Started-with-XSpec-and-XQuery)
* [BaseX](https://github.com/xspec/xspec/wiki/Running-with-BaseX)

XSpec may potentially work with [some other XQuery processors](https://github.com/xspec/xspec/tree/master/src/harnesses), although they are not tested.