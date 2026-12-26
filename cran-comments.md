# metrica 2.2.0

* This is a minor release that corrects the formulas or calculations of several metrics, so some results differ from version 2.1.1. All changes are described in NEWS.md.
* Corrected metrics formulae: AUC_roc(), MAPE(), MASE(), RMLA(), RMLP(), RSR(), csi(), d(), d1r(), jaccardindex(), lambda() and preval_t().
* Classification metrics now handle classes that are missing from the predictions or the observations.
* The `na.rm` argument, already documented, now works in all functions.
* New functions: R2_ss() and import_apsim_all(). p4() now supports multiclass cases.

#########################################################################

## 1. Local R CMD check results ───────────────────────────── metrica 2.2.0 ────
Date: 2026-12-25
Duration: 45.4s

0 errors ✔ | 0 warnings ✔ | 0 notes ✔

> sessionInfo()
R version 4.5.2 (2025-10-31)
Platform: aarch64-apple-darwin20
Running under: macOS Sequoia 15.7.9

##############################################################################

## 2. WIN-DEVEL results

Build log: https://win-builder.r-project.org/4JSD0uyxSek2

Status: 0 errors ✔ | 0 warnings ✔ | 0 notes ✔

##############################################################################

## 3. Reverse dependencies

I checked the 2 reverse dependencies (apsimx and PAGE) against metrica 2.2.0.

* apsimx: OK
* PAGE: 1 NOTE, unrelated to metrica (RSQLite is declared in its Imports but not used).

#########################################################################

## 4. R-hub (GitHub Actions)

* Ubuntu 26.04.1 LTS, R-devel (2026-12-24 r91153)
* Windows Server 2022, R-devel (2026-12-24 r91153 ucrt)

0 errors | 0 warnings | 0 notes