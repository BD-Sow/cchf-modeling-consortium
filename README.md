# CCHF-modeling

## Species Distribution Modelling for *Hyalomma* spp. in West Africa

Reproducible analysis of CCHF cases

## Quick Start

1. **Open the project**: Double-click `CCHF-modeling.Rproj`
2. **Install packages**: Run `source('R/install_packages.R')`
3. **Add your data**: Save field data to `data/raw/field_data.csv`
4. **Download maxent.jar**: Place in project root
5. **Run analysis**: `source('R/01_data_preparation.R')` etc., or `source('run_analysis.R')`

## Project Structure

```
CCHF-modeling/
├── CCHF-modeling.Rproj    # RStudio project file
├── .Rprofile              # Auto-runs on project open
├── run_analysis.R         # Master script
├── data/
│   ├── raw/               # Your data + downloads
│   ├── processed/         # Cleaned data (auto-generated)
│   └── external/          # Predictors (you download)
├── R/                     # All R scripts
├── output/                # Model results (auto-generated)
├── figures/               # Maps and plots (auto-generated)
└── docs/                  # Documentation
```

## Data Requirements

### Your Data (Required)
- `data/raw/field_data.csv` with columns:
  - Country, Village, Longitude, Latitude, Date_Collection, Presence (0/1)

### External Data (Download to data/external/)
- **WorldClim**: https://www.worldclim.org (bio1, bio12)
- **MODIS NDVI**: https://lpdaac.usgs.gov (MOD13A3, 2011-2017)
- **Cattle density**: https://dataverse.harvard.edu (GLW 3.0)
- **Land cover**: https://cds.climate.copernicus.eu (ESA CCI)

