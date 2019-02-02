Assume that we've done with v1.1.0 and now we're starting v1.2.0 development.

We increment `<version>` in `pom.xml` in the following steps:

1. Set the snapshot version to `<version>1.2.0-SNAPSHOT</version>` and merge it immediately into `master` (the snapshot version is the development version leading to the official release version v1.2.0 according to [this maven guide](https://maven.apache.org/guides/getting-started/index.html#What_is_a_SNAPSHOT_version)). 
1. Just before the official release XSpec v1.2.0, we create another pull request with `<version>1.2.0</version>` in the `pom.xml` file. This is the official release version. This pull request will be the last pull request to be merged into master before the release.
1. As soon as we start development on XSpec v1.3.0 (typically few days later after the release of v1.2.0), we can create another pull request with `<version>1.3.0-SNAPSHOT</version>`. 
