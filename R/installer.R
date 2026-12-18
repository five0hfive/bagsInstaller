bags_archived <- c(seqRFLP = "1.0.1", bold = "1.3.0", worms = "0.2.2")
bags_cran <- c(
  "data.table", "stringr", "readr", "fingerprint", "dplyr", "ggplot2",
  "shiny", "shinyWidgets", "snakecase", "httr", "plyr", "crul",
  "xml2", "stringi", "jsonlite"
)

bags_missing <- function(packages) {
  installed <- rownames(utils::installed.packages())
  setdiff(packages, installed)
}

#' Install the BAGS runtime dependencies
#' @param repos CRAN mirror for packages available on CRAN.
#' @param lib R library in which to install missing packages.
#' @return Invisibly returns the names of the runtime packages.
#' @export
install_bags_dependencies <- function(repos = "https://cloud.r-project.org",
                                      lib = .libPaths()[1L]) {
  if (!is.character(lib) || length(lib) != 1L || !dir.exists(lib) ||
      file.access(lib, 2L) != 0L) {
    stop("'lib' must be an existing, writable R library.", call. = FALSE)
  }
  lib <- normalizePath(lib, winslash = "/", mustWork = TRUE)
  old_paths <- .libPaths()
  on.exit(.libPaths(old_paths), add = TRUE)
  .libPaths(c(lib, old_paths))
  missing <- bags_missing(bags_cran)
  if (length(missing)) {
    utils::install.packages(missing, lib = lib, repos = repos, dependencies = NA)
  }
  missing <- bags_missing(bags_cran)
  if (length(missing)) {
    stop("Could not install: ", paste(missing, collapse = ", "),
         ". See the installation output above.", call. = FALSE)
  }
  for (pkg in bags_missing(names(bags_archived))) {
    archive <- tempfile(pattern = paste0(pkg, "-"), fileext = ".tar.gz")
    tryCatch({
      url <- sprintf("https://cran.r-project.org/src/contrib/Archive/%s/%s_%s.tar.gz",
                     pkg, pkg, bags_archived[[pkg]])
      status <- utils::download.file(url, destfile = archive, mode = "wb")
      if (!identical(as.integer(status), 0L)) {
        stop("Download failed: ", url, call. = FALSE)
      }
      utils::install.packages(archive, lib = lib, repos = NULL, type = "source")
    }, finally = unlink(archive))
    if (length(bags_missing(pkg))) {
      stop("Could not install archived package ", pkg,
           ". See the installation output above.", call. = FALSE)
    }
  }
  invisible(c(bags_cran, names(bags_archived)))
}

#' Run the legacy BAGS Shiny app from GitHub
#' @details The upstream app cannot retrieve current BOLD records. This
#'   function is provided for historical use. It downloads and runs the
#'   upstream Shiny app from GitHub.
#' @return The value returned by shiny::runGitHub().
#' @export
run_bags <- function() {
  warning(
    "Legacy BAGS cannot retrieve current BOLD records. ",
    "Use BOLDcuratoR for current barcode data.",
    call. = FALSE
  )
  needed <- c(bags_cran, names(bags_archived))
  unavailable <- needed[!vapply(needed, requireNamespace, logical(1), quietly = TRUE)]
  if (length(unavailable)) {
    stop("Missing or unloadable BAGS packages: ", paste(unavailable, collapse = ", "),
         ". Run install_bags_dependencies() first.", call. = FALSE)
  }
  shiny::runGitHub("BAGS", "tadeu95")
}
