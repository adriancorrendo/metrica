# Import all the APSIM files in a folder

examples <- testthat::test_path("examples")

# Temporary folder with copies of the example files. Names: new files, values: originals
apsim_folder <- function(files){
  folder <- tempfile("apsim_")
  dir.create(folder)
  file.copy(file.path(examples, files), file.path(folder, names(files)))
  folder
}

one_out <- import_apsim_out(file.path(examples, "soybean.out"))

test_that("files with the same columns are combined", {
  folder <- apsim_folder(c(a.out = "soybean.out", b.OUT = "soybean.out"))
  writeLines("not an APSIM file", file.path(folder, "notes.txt"))
  res <- expect_no_warning(import_apsim_all(folder))
  expect_s3_class(res, "data.frame")
  expect_equal(names(res), c("source_file", names(one_out)))
  expect_equal(as.vector(table(res$source_file)), rep(nrow(one_out), 2))
  expect_equal(res[res$source_file == "b.OUT", -1], one_out, ignore_attr = TRUE)
})

test_that("columns are matched by name, not by position", {
  folder <- apsim_folder(c(a.out = "soybean.out"))
  lines <- readLines(file.path(folder, "a.out"))
  swap <- function(x) sub("^(\\s*\\S+)(\\s+\\S+)(\\s+\\S+)", "\\1\\3\\2", x)
  writeLines(c(lines[1:2], swap(lines[-(1:2)])), file.path(folder, "b.out"))
  res <- import_apsim_all(folder)
  expect_equal(res[res$source_file == "b.out", -1], one_out, ignore_attr = TRUE)
})

test_that("files with different columns return a list with a warning", {
  folder <- apsim_folder(c(a.out = "soybean.out", b.out = "Soil.out"))
  expect_warning(res <- import_apsim_all(folder), "different columns")
  expect_equal(names(res), c("a.out", "b.out"))
  expect_equal(res$a.out, one_out)
  expect_no_warning(import_apsim_all(folder, simplify = FALSE))
})

test_that("db files are imported", {
  folder <- apsim_folder(c(a.db = "soybean.example.db", b.db = "soybean.example.db"))
  one_db <- import_apsim_db("a.db", folder)
  before <- tools::md5sum(file.path(folder, c("a.db", "b.db")))
  res <- import_apsim_all(folder)
  expect_equal(unique(res$source_file), c("a.db", "b.db"))
  expect_equal(res[res$source_file == "b.db", -1], one_db, ignore_attr = TRUE)
  all_tables <- import_apsim_all(folder, value = "all")
  expect_equal(all_tables$a.db, import_apsim_db("a.db", folder, value = "all"))
  # Files are not modified
  expect_equal(tools::md5sum(file.path(folder, c("a.db", "b.db"))), before)
})

test_that("type is required when both types are present", {
  folder <- apsim_folder(c(a.out = "soybean.out", a.db = "soybean.example.db"))
  expect_error(import_apsim_all(folder), "both")
  expect_equal(unique(import_apsim_all(folder, type = "out")$source_file), "a.out")
  expect_equal(unique(import_apsim_all(folder, type = "db")$source_file), "a.db")
  expect_error(import_apsim_all(folder, type = "csv"), "type must be")
})

test_that("subfolders are only read with recursive = TRUE", {
  folder <- apsim_folder(c(a.out = "soybean.out"))
  dir.create(file.path(folder, "site.out"))
  file.copy(file.path(folder, "a.out"), file.path(folder, "site.out", "a.out"))
  expect_equal(unique(import_apsim_all(folder)$source_file), "a.out")
  expect_setequal(import_apsim_all(folder, recursive = TRUE)$source_file, 
                  c("a.out", "site.out/a.out"))
})

test_that("unreadable files are skipped with a warning", {
  folder <- apsim_folder(c(a.out = "soybean.out"))
  file.create(file.path(folder, "empty.out"))
  expect_warning(res <- import_apsim_all(folder), "empty.out")
  expect_equal(unique(res$source_file), "a.out")
  file.remove(file.path(folder, "a.out"))
  expect_error(import_apsim_all(folder), "None of the files")
})

test_that("missing folders or files give an error", {
  folder <- apsim_folder(c(a.out = "soybean.out"))
  expect_error(import_apsim_all(file.path(folder, "missing")), "folder not found")
  expect_error(import_apsim_all(folder, type = "db"), "No \\*.db files")
  file.remove(file.path(folder, "a.out"))
  expect_error(import_apsim_all(folder), "No \\*.out or \\*.db")
})
