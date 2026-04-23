# 02_MAXENT_MODEL.R
# MaxEnt presence-only modelling

source('R/project_functions.R')
library(dismo)
library(ENMeval)

paths <- get_paths()

# Check for maxent.jar
if (!file.exists(file.path(paths$root, 'maxent.jar'))) {
  stop('maxent.jar not found. Download from https://biodiversityinformatics.amnh.org/open_source/maxent/')
}

# Your MaxEnt code here...

cat('Step 2 complete: MaxEnt model done\n')
