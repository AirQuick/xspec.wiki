This is the workflow for releasing a new version of XSpec:

1. Write release notes
1. Create a pull request incrementing the version of `pom.xml` and merge it into `master`
1. Publish the release
1. Deploy the XSpec artifact to Maven Central following [these instructions](https://github.com/xspec/xspec/wiki/Deploy-XSpec-artifact-to-Maven-Central)
1. Close the project related to the new release
1. Promote the release
1. Create a project for the new release
1. Create a pull request adding `SNAPSHOT` in `pom.xml` and merge it into `master` 

## Updating pom.xml

Assume that we've done with v1.1.0 and now we're starting v1.2.0 development.

We increment `<version>` in [pom.xml](https://github.com/xspec/xspec/blob/master/pom.xml) in the following steps:

1. Set the snapshot version to `<version>1.2.0-SNAPSHOT</version>` and merge it immediately into `master` (the snapshot version is the development version leading to the official release version v1.2.0 according to [this maven guide](https://maven.apache.org/guides/getting-started/index.html#What_is_a_SNAPSHOT_version)). 
1. Just before the official release XSpec v1.2.0, we create another pull request with `<version>1.2.0</version>` in the `pom.xml` file. This is the official release version. This pull request will be the last pull request to be merged into master before the release.
1. As soon as we start development on XSpec v1.3.0 (typically few days later after the release of v1.2.0), we can create another pull request with `<version>1.3.0-SNAPSHOT</version>`. 

## Promoting the release

- Post a message on the [XSpec mailing list](https://groups.google.com/forum/#!forum/xspec-users)
- Promote the new release on [xml.com](https://www.xml.com/news/submit-news-item/)
- Post a message on the [xml mailing list](http://lists.xml.org/archives/xml-dev/)
- Ask users to tweet about the new release 
