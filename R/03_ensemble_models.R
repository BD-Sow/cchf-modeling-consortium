# 03_ENSEMBLE_MODELS.R
# Ensemble SDM: GLM, GAM, RF, BRT, SVM

source('R/project_functions.R')
library(caret)
library(randomForest)
library(gbm)

paths <- get_paths()

# Your ensemble code here...

cat('Step 3 complete: Ensemble models done\n')
