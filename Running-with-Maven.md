<a href="https://maven.apache.org" target="_blank">Apache Maven</a> is a build automation tool to manage a project's build, reporting and documentation. 

Maven plugin for running XSpec tests as part of a build is available at [the XSpec org repository](https://github.com/xspec/xspec-maven-plugin-1) (a fork of <a href="http://github.com/adamretter/xspec-maven-plugin" target="_blank">Adam's now inactive one</a>). Another implementation is available at <a href="http://github.com/daisy/xspec-maven-plugin" target="_blank">Daisy's</a>.

An external project, <a href="http://code.google.com/p/jxsl/" target="_blank">jxsl</a>, provides a Maven archetype for XSpec. The goal is to provide everything needed to integrate with Continuous Integration tools for Java (like Hudson, Cruise Control, etc.) See <a href="http://www.balisage.net/Proceedings/vol7/html/Mercier01/BalisageVol7-Mercier01.html" target="_blank">Benoit Mercier's presentation at Balisage 2011</a> for more info.

Another external project, [Maven Plugin for XSpec](https://github.com/nkutsche/xspec-maven-plugin/), is a Maven plugin wrapper to execute the native XSpec framework by an internal ANT process.