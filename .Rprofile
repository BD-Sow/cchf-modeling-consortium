# Auto-run when project opens
cat('Loading CCHF tick SDM project...\n')

# Set working directory to project root
setwd('C:/Users/DELL/Desktop/Restick/CCHF-modeling')

# Load utility functions
if (file.exists('R/project_functions.R')) {
  source('R/project_functions.R')
  cat('Project functions loaded. Type get_paths() to see all paths.\n')
}

# Check project status
if (file.exists('R/check_project.R')) {
  source('R/check_project.R')
}
