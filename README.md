# homebrew-wvlet

Homebrew Tap Repository to support:
```bash
# For the fist installation
$ brew install wvlet/wvlet/wvlet

# To upgrade the version
$ brew upgrade wvlet
```

The formula installs the package of the platform (`wvlet-cli-<version>-<os>-<arch>.tar.gz`), which bundles its own Java runtime, so no JDK is installed. It supports Apple silicon Macs and Linux (x64 and arm64); there is no Intel macOS package.

To update version of wvlet, change VERSION file. wvlet.rb file will be
updated with GitHub Action, which needs the three platform packages of the release.
To check a formula by hand: `VERSION=<version> ./update-formula.sh > wvlet.rb`.
