# 01_DATA_PREPARATION.R
# Clean field data and prepare predictors

source('R/project_functions.R')
paths <- get_paths()

# Load raw data
raw_data <- load_project_data()

# Your cleaning code here...

cat('Step 1 complete: Data prepared\n')
