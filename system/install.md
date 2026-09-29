# system/install.sh


## install_basic

Attempt to install a package using a variety of package managers

### Usage
- install_basic [options] POSSIBLE_PACKAGE_NAMES

### Options
- -c, --command=NAME — a command the package will install. If it already exists, installation will cancel
- -f, --force, --reinstall — install even if it already exists
- --apt=PACKAGE — specify an exact package for apt
- --winget=PACKAGE — specify an exact package for winget
- --pacman=PACKAGE — specify an exact package for pacman
- --brew=PACKAGE — specify an exact package for brew
- --yarn=PACKAGE — specify an exact package for yarn
- --npm=PACKAGE — specify an exact package for npm
- --snap=PACKAGE — specify an exact package for snap


## install_first_with

Given a list of packages, and a given tool, install the first package that exists

### Usage
- install_first_with INSTALLER_TOOL POSSIBLE_PACKAGES...



