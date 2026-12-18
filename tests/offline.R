library(bagsInstaller)
stopifnot(grepl("legacy BAGS", paste(capture.output(bagsHelp()), collapse = "\n"),
                fixed = TRUE))

# An invalid library must be refused before any dependency check or install.
invalid_lib <- tryCatch(install_bags_dependencies(lib = tempfile()),
                        error = conditionMessage)
stopifnot(identical(invalid_lib, "'lib' must be an existing, writable R library."))

# Capture the warning and stop the launcher before it can load or download BAGS.
notice <- tryCatch(run_bags(), warning = conditionMessage)
stopifnot(is.character(notice), length(notice) == 1L,
          grepl("cannot retrieve current BOLD records", notice, fixed = TRUE),
          grepl("BOLDcuratoR", notice, fixed = TRUE))
