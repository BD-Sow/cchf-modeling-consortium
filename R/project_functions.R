# =============================================================================
# PROJECT FUNCTIONS
# Path management and utilities for SDM project
# =============================================================================

library(terra)
library(sf)
library(dplyr)

#' Get all standardized project paths
#' @return List of paths
get_paths <- function() {
  root <- getwd()
  
  list(
    root = root,
    
    data = list(
      raw = file.path(root, 'data', 'raw'),
      processed = file.path(root, 'data', 'processed'),
      field_data = file.path(root, 'data', 'raw', 'field_data.csv'),
      occurrence_clean = file.path(root, 'data', 'processed', 'field_data_cleaned.csv'),
      occurrence_final = file.path(root, 'data', 'processed', 'occurrence_final.csv'),
      occurrence_env = file.path(root, 'data', 'processed', 'occurrence_with_predictors.csv'),
      predictors_stack = file.path(root, 'data', 'processed', 'predictors_stack.tif'),
      predictors_final = file.path(root, 'data', 'processed', 'predictors_final.tif')
    ),
    
    external = list(
      worldclim = file.path(root, 'data', 'external', 'worldclim'),
      chelsa = file.path(root, 'data', 'external', 'chelsa'),
      modis_ndvi = file.path(root, 'data', 'external', 'modis_ndvi'),
      cattle_density = file.path(root, 'data', 'external', 'cattle_density'),
      landcover = file.path(root, 'data', 'external', 'landcover'),
      gadm = file.path(root, 'data', 'external', 'gadm')
    ),
    
    scripts = file.path(root, 'R'),
    
    output = list(
      maxent = file.path(root, 'output', 'maxent'),
      ensemble = file.path(root, 'output', 'ensemble'),
      validation = file.path(root, 'output', 'validation')
    ),
    
    figures = file.path(root, 'figures'),
    docs = file.path(root, 'docs'),
    reports = file.path(root, 'reports')
  )
}

#' Check if required files exist
#' @return Data frame with status
check_project_status <- function() {
  p <- get_paths()
  
  checks <- data.frame(
    Item = character(),
    Status = character(),
    Path = character(),
    stringsAsFactors = FALSE
  )
  
  check <- function(name, path, type = 'file') {
    exists <- if (type == 'dir') dir.exists(path) else file.exists(path)
    status <- if (exists) '✓' else '✗'
    data.frame(Item = name, Status = status, Path = path, stringsAsFactors = FALSE)
  }
  
  # Required files
  checks <- rbind(checks, check('Field data', p$data$field_data, 'file'))
  checks <- rbind(checks, check('maxent.jar', file.path(p$root, 'maxent.jar'), 'file'))
  
  # Directories
  checks <- rbind(checks, check('Data raw', p$data$raw, 'dir'))
  checks <- rbind(checks, check('External data', p$external$worldclim, 'dir'))
  
  cat('\nProject Status:\n')
  cat('================\n')
  print(checks, row.names = FALSE)
  
  missing <- sum(checks$Status == '✗')
  if (missing > 0) {
    cat('\n', missing, 'item(s) missing. See README.md for setup instructions.\n')
  } else {
    cat('\n✓ All required items present! Ready to run analysis.\n')
  }
  
  invisible(checks)
}

#' Load project data safely
#' @return List with data or error message
load_project_data <- function() {
  p <- get_paths()
  
  if (!file.exists(p$data$field_data)) {
    stop('Field data not found: ', p$data$field_data, 
         '\nSave your data to this location first.')
  }
  
  data <- read.csv(p$data$field_data, stringsAsFactors = FALSE)
  cat('Loaded', nrow(data), 'records from', p$data$field_data, '\n')
  
  return(data)
}
