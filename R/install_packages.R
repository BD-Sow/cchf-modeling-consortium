# =============================================================================
# INSTALL PACKAGES
# Install all required packages for SDM analysis
# =============================================================================

packages <- c(
  # Core spatial
  'terra', 'sf', 'sp', 'raster',
  
  # SDM specific
  'dismo', 'ENMeval', 'rJava', 'biomod2', 'sdm',
  
  # Statistics
  'mgcv', 'randomForest', 'gbm', 'e1071', 'caret', 'pROC',
  
  # Utilities
  'dplyr', 'ggplot2', 'readr', 'lubridate', 'stringr',
  'spThin', 'usdm', 'corrplot', 'RColorBrewer',
  
  # Visualization
  'tmap', 'mapview', 'patchwork', 'cowplot',
  
  # Reporting
  'rmarkdown', 'knitr', 'kableExtra'
)

# Install missing packages
install_if_missing <- function(pkg) {
  if (!require(pkg, character.only = TRUE, quietly = TRUE)) {
    install.packages(pkg)
    library(pkg, character.only = TRUE)
  }
}

cat('Checking', length(packages), 'packages...\n')
invisible(sapply(packages, install_if_missing))
cat('\n✓ All packages installed and loaded!\n')
