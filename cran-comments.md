# metrica 2.1.1

* This is a patch resubmission fixing a vignette rebuild issue reported in CRAN checks.
* In `classification_case.Rmd`, `dplyr::summarise()` was replaced with `dplyr::reframe()` in a context where multiple rows are returned per group.
* No exported functions were changed.

#########################################################################

## 1. Local R CMD check results ─────────────────────── metrica 2.1.1 ────
Duration: 56.6s

0 errors ✔ | 0 warnings ✔ | 0 notes ✔

R CMD check succeeded

> sessionInfo()
R version 4.5.2 (2025-10-31)
Platform: aarch64-apple-darwin20
Running under: macOS Sequoia 15.7.4

##############################################################################

## 2. WIN-DEVEL results

Build log: https://win-builder.r-project.org/F1qO9qjw2erB

Status: 0 errors ✔ | 0 warnings ✔ | 0 notes ✔