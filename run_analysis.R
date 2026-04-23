#!/usr/bin/env Rscript
# run_analysis.R
# Master script to run complete SDM pipeline

cat('========================================\n')
cat('CCHF TICK SDM PIPELINE\n')
cat('========================================\n\n')

source('R/project_functions.R')

# Check setup
status <- check_project_status()
if (sum(status$Status == '✗') > 2) {
  stop('Project setup incomplete. See README.md')
}

# Run all steps
steps <- c(
  'R/01_data_preparation.R',
  'R/02_maxent_model.R',
  'R/03_ensemble_models.R',
  'R/04_model_comparison.R',
  'R/05_sensitivity_analysis.R',
  'R/06_final_report.R'
)

for (step in steps) {
  cat('\n>>> Running', basename(step), '...\n')
  source(step)
}

cat('\n========================================\n')
cat('✓ PIPELINE COMPLETE\n')
cat('========================================\n')
