# Importing APSIM Classic and NewGeneration files

## 1. Introduction

![](../reference/figures/metrica_logo.png)  

The *`metrica`* package was developed to assess the prediction
performance of, among other, crop simulation models such as APSIM.

This vignette introduces the functionality of the *`metrica`* package
applied to facilitate opening APSIM output files in R.  

## Import data from APSIM

![](../reference/figures/APSIM.png)  

### 1. APSIM Classic (.out)

``` r

# Obtaining filepath from package folder
apsim_out_filepath <- system.file("extdata/soybean.out", package = "metrica")

# Use import_apsim_out for APSIM Classic output
soybean.out <- metrica::import_apsim_out(filepath = apsim_out_filepath)

head(soybean.out)
```

### 2. APSIM NextGeneration (.db)

``` r

# Obtaining path from package folder
apsim_db_folderpath <- system.file("extdata", package = "metrica")

# Use import_apsim_db for APSIM NextGeneration output
soybean.db <- metrica::import_apsim_db(filename = "soybean.example.db", folder = apsim_db_folderpath)

head(soybean.db)

# If observed.data is already as a dataframe, the user may do the match using a simple code like this:
# PO.dataframe <- simulated.data %>% left_join(., observed.data) *by = "col" arg. could be required*
```

### 3. All the files in a folder (.out or .db)

``` r

# Obtaining path from package folder
apsim_folderpath <- system.file("extdata", package = "metrica")

# Use import_apsim_all to import all the files of the same type.
# type is only required when the folder contains both .out and .db files.
simulations <- metrica::import_apsim_all(folder = apsim_folderpath, type = "out")

# The column source_file identifies the file of each row
head(simulations)

# Files with different columns are returned as a list, with one element per file.
# Use simplify = FALSE to always obtain a list
simulations.list <- metrica::import_apsim_all(folder = apsim_folderpath, type = "out", 
                                              simplify = FALSE)
```
