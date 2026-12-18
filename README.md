# bagsInstaller

> **Legacy installer.** [The BAGS maintainers report that the app cannot retrieve current BOLD records](https://github.com/tadeu95/BAGS#readme) after the retirement of the BOLD v4 services. Installing archived packages may let the app open, but does not restore record retrieval or grading of current records. For current barcode data, the maintainers recommend [BOLDcuratoR](https://github.com/bge-barcoding/BOLDcuratoR).

Installs the R packages needed by [BAGS](https://github.com/tadeu95/BAGS) and launches its Shiny app. The installer skips packages that are already installed. For missing current packages it uses CRAN, and for missing archived packages it installs the versions listed by the BAGS app: `seqRFLP`, `bold`, and `worms`.

## Install from GitHub

```r
install.packages("remotes", repos = "https://cloud.r-project.org")
remotes::install_github("five0hfive/bagsInstaller", upgrade = "never")
```

Alternatively, download the **`bagsInstaller_0.2.0.tar.gz`** source package from [Releases](https://github.com/five0hfive/bagsInstaller/releases) and install it from the download folder:

```r
install.packages("bagsInstaller_0.2.0.tar.gz", repos = NULL, type = "source")
```

A GitHub **Download ZIP** archive is not an R source package. If using that download, extract it first, open a terminal in the extracted folder containing `DESCRIPTION`, and run `R CMD INSTALL .`.

## Run the legacy app

```r
library(bagsInstaller)
install_bags_dependencies()
run_bags()
```

Installing and launching require internet access. `run_bags()` downloads and executes the current upstream Shiny app from GitHub; launch it only if you intend to run that third-party code. Some dependencies may need to compile from source. On Windows, install the [Rtools version that matches R](https://cran.r-project.org/bin/windows/Rtools/) if R reports that build tools are missing. On Linux, use the compiler and development libraries for your distribution if the installation reports missing system headers or libraries.

On Debian-based systems, install `libxml2-dev` if `xml2` reports a missing `libxml/tree.h` header, and `libuv1-dev` if `fs` reports a missing `uv.h` header. Then run `install_bags_dependencies()` again; it skips packages that already installed.

Use `bagsHelp()` to list the commands.
