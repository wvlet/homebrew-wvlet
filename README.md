# homebrew-wvlet

Homebrew Tap Repository to support:
```bash
# For the fist installation
$ brew install wvlet/wvlet/wvlet

# To upgrade the version
$ brew upgrade wvlet
```

The formula installs the package of the platform (`wvlet-cli-<version>-<os>-<arch>.tar.gz`), which bundles its own Java runtime, so no JDK is installed.

To update version of wvlet, change VERSION file. wvlet.rb file will be
updated with GitHub Action, which needs the four platform packages of the release.
To check a formula by hand: `VERSION=<version> ./update-formula.sh > wvlet.rb`.
