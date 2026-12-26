# Import all the APSIM files in a folder

Imports all the APSIM Classic (*.out) or all the APSIM Next Generation
(*.db) files stored in a folder. Each file is read with
[`import_apsim_out`](https://adriancorrendo.github.io/metrica/reference/import_apsim_out.md)
or
[`import_apsim_db`](https://adriancorrendo.github.io/metrica/reference/import_apsim_db.md).

## Usage

``` r
import_apsim_all(
  folder = ".",
  type = NULL,
  value = "report",
  simplify = TRUE,
  recursive = FALSE
)
```

## Arguments

- folder:

  source folder/directory containing the files, as a string ("").
  Default: the working directory.

- type:

  type of files to import, either "out" (APSIM Classic) or "db" (APSIM
  Next Generation). If NULL (default), it is detected from the files in
  the folder. It is only required when the folder contains both types.

- value:

  only for \*.db files, passed to
  [`import_apsim_db`](https://adriancorrendo.github.io/metrica/reference/import_apsim_db.md).
  Either ‘report’, ‘all’ (list) or user-defined for a specific report.

- simplify:

  if TRUE (default), files with the same columns are combined into a
  single data.frame. If FALSE, it returns a list with one element per
  file. For \*.db files, it is also passed to
  [`import_apsim_db`](https://adriancorrendo.github.io/metrica/reference/import_apsim_db.md)
  to simplify multiple reports.

- recursive:

  if TRUE, it also imports the files in the subfolders. Default: FALSE.

## Value

If `simplify = TRUE` and all the files have the same columns, an object
of class `data.frame` with the column `source_file` (name of the file)
followed by the columns of the files. Otherwise, a list with one element
per file, named after the files.

## Details

Column names of \*.out files include the units, so files reporting a
variable in different units are not combined. When the files cannot be
combined, the function returns the list with a warning. With
`value = "all"` it always returns a list.

Files that cannot be read are skipped with a warning that includes their
names. The function stops if none of the files can be read.

## See also

[`import_apsim_out`](https://adriancorrendo.github.io/metrica/reference/import_apsim_out.md),
[`import_apsim_db`](https://adriancorrendo.github.io/metrica/reference/import_apsim_db.md)

## Examples

``` r
# \donttest{
# Folder with the APSIM Classic example file
apsim_folder <- system.file("extdata", package = "metrica")
simulations <- import_apsim_all(folder = apsim_folder, type = "out")
head(simulations)
#>   source_file Date (dd/mm/yyyy) yield (kg/ha) biomass (kg/ha) grain_protein (%)
#> 1 soybean.out        16/05/2001        1449.8          2915.9            37.115
#> 2 soybean.out        10/05/2002        1092.5          2965.1            37.115
#> 3 soybean.out        23/04/2003        1368.9          3529.6            37.115
#> 4 soybean.out        26/04/2004        2121.6          4710.3            37.115
#> 5 soybean.out        09/05/2005        1950.3          4303.9            37.115
#> 6 soybean.out        20/04/2006        1670.6          3806.6            37.115
#>   GrainN (g/m^2) lai (m^2/m^2) oilGrainN (g/m^2) grain_oil_conc (%)
#> 1           0.00             0                 0                0.4
#> 2           7.10             0                 0                0.4
#> 3           8.90             0                 0                0.4
#> 4          13.79             0                 0                0.4
#> 5          12.68             0                 0                0.4
#> 6          10.86             0                 0                0.4
# }
```
