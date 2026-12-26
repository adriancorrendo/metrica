#' @title Import all the APSIM files in a folder
#' @name import_apsim_all
#' @description Imports all the APSIM Classic (*.out) or all the APSIM Next Generation 
#' (*.db) files stored in a folder. Each file is read with \code{\link{import_apsim_out}} 
#' or \code{\link{import_apsim_db}}.
#' @param folder source folder/directory containing the files, as a string (""). 
#' Default: the working directory.
#' @param type type of files to import, either "out" (APSIM Classic) or "db" 
#' (APSIM Next Generation). If NULL (default), it is detected from the files in the folder. 
#' It is only required when the folder contains both types.
#' @param value only for *.db files, passed to \code{\link{import_apsim_db}}. Either 
#' \sQuote{report}, \sQuote{all} (list) or user-defined for a specific report.
#' @param simplify if TRUE (default), files with the same columns are combined into a single 
#' data.frame. If FALSE, it returns a list with one element per file. For *.db files, it is 
#' also passed to \code{\link{import_apsim_db}} to simplify multiple reports.
#' @param recursive if TRUE, it also imports the files in the subfolders. Default: FALSE.
#' @return If `simplify = TRUE` and all the files have the same columns, an object of class 
#' `data.frame` with the column `source_file` (name of the file) followed by the columns of 
#' the files. Otherwise, a list with one element per file, named after the files.
#' @details Column names of *.out files include the units, so files reporting a variable in 
#' different units are not combined. When the files cannot be combined, the function returns 
#' the list with a warning. With `value = "all"` it always returns a list.
#' 
#' Files that cannot be read are skipped with a warning that includes their names. 
#' The function stops if none of the files can be read.
#' @examples 
#' \donttest{
#' # Folder with the APSIM Classic example file
#' apsim_folder <- system.file("extdata", package = "metrica")
#' simulations <- import_apsim_all(folder = apsim_folder, type = "out")
#' head(simulations)
#' }
#' @seealso \code{\link{import_apsim_out}}, \code{\link{import_apsim_db}}
#' @rdname import_apsim_all
#' @export 

import_apsim_all <- function(folder = ".", type = NULL, value = "report", 
                             simplify = TRUE, recursive = FALSE){
  
  if(!dir.exists(folder)) stop("folder not found: ", folder, call. = FALSE)
  
  if(!is.null(type) && !(length(type) == 1L && type %in% c("out", "db"))){
    stop("type must be \"out\", \"db\" or NULL", call. = FALSE) }
  
  # Files of each type (without folders that may have the same extension)
  find_files <- function(extension){
    files <- list.files(folder, pattern = paste0("\\.", extension, "$"), 
                        ignore.case = TRUE, recursive = recursive)
    files[!dir.exists(file.path(folder, files))]
  }
  found <- list(out = find_files("out"), db = find_files("db"))
  
  if(is.null(type)){
    type <- names(found)[lengths(found) > 0]
    if(length(type) == 0L){
      stop("No *.out or *.db files found in: ", folder, call. = FALSE) }
    if(length(type) == 2L){
      stop("The folder contains both *.out and *.db files. ",
           "Choose type = \"out\" or type = \"db\".", call. = FALSE) }
  }
  
  files <- found[[type]]
  if(length(files) == 0L){
    stop("No *.", type, " files found in: ", folder, call. = FALSE) }
  
  # Import one by one, keeping the error message of files that cannot be read
  imported <- lapply(files, function(file){
    tryCatch(
      if(type == "out"){ import_apsim_out(filepath = file.path(folder, file))
      }else{ import_apsim_db(filename = file, folder = folder, 
                             value = value, simplify = simplify) },
      error = function(e) e)
  })
  names(imported) <- files
  
  failed <- vapply(imported, inherits, logical(1), what = "error")
  if(any(failed)){
    reasons <- vapply(imported[failed], conditionMessage, character(1))
    details <- paste0("\n- ", files[failed], ": ", reasons, collapse = "")
    if(all(failed)) stop("None of the files could be read:", details, call. = FALSE)
    warning("Files skipped because they could not be read:", details, call. = FALSE)
    imported <- imported[!failed]
  }
  
  if(!simplify || value == "all" && type == "db") return(imported)
  
  # Combine only when all the files have the same columns, in any order
  columns <- lapply(imported, function(x) sort(names(x)))
  if(length(unique(columns)) > 1L){
    warning("The files have different columns. Returning a list with one element per file.", 
            call. = FALSE)
    return(imported)
  }
  
  source_file <- rep(names(imported), times = vapply(imported, nrow, integer(1)))
  combined <- do.call(rbind, unname(imported))
  
  return(cbind(source_file = source_file, combined))
}
