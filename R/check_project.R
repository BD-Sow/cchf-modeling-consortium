# Auto-run project check on startup
if (file.exists('R/project_functions.R')) {
  source('R/project_functions.R')
  tryCatch({
    check_project_status()
  }, error = function(e) {
    cat('Note: Run check_project_status() after setup\n')
  })
}
