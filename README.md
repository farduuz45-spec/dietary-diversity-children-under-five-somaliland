# Dietary Diversity Among Children Under Five in Somaliland: A Multilevel and Spatial Analysis

## Overview

This repository contains the statistical analysis codes and research documentation for the study titled **"Exploring spatial variations and determinants of dietary diversity among children under five years in Somaliland: Spatial and multilevel analysis using DHS data 2020."**

The study investigates the prevalence, individual- and community-level determinants, and geographical variations in dietary diversity among children under five years in Somaliland using the 2020 Somaliland Health and Demographic Survey (SLHDS).

## Research Objectives

1. To assess the level of dietary diversity among children under five years in Somaliland.
2. To identify individual- and community-level factors associated with dietary diversity.
3. To examine geographical variations and spatial clustering of inadequate dietary diversity across Somaliland's six administrative regions.

## Data Source and Study Population

- **Data source:** 2020 Somaliland Health and Demographic Survey (SLHDS).
- **Study design:** Population-based cross-sectional study.
- **Initial eligible sample:** 4,538 children.
- **Final analytical sample:** 4,158 children, as reported in the descriptive analysis.
- **Study population:** Children under five years of age.
- **Geographical coverage:** Awdal, Maroodi Jeex, Sahil, Togdheer, Sool and Sanaag.

## Outcome Variable

Dietary diversity was assessed using food-group consumption during the previous 24 hours. The study applied the minimum dietary diversity threshold of consumption from at least five of the ten recommended food groups.

The outcome was categorized into:
- Adequate dietary diversity.
- Inadequate dietary diversity.

## Statistical Analysis

### 1. Data Management
- Data cleaning and preparation.
- Variable recoding and categorization.
- Construction of dietary diversity indicators.
- Missing-data assessment.
- Application of survey sampling weights.

### 2. Descriptive Analysis
- Frequencies and percentages.
- Distribution of dietary diversity.
- Socioeconomic and demographic characteristics.

### 3. Multilevel Logistic Regression

Four hierarchical models were fitted:

- **Model 0:** Empty model to estimate baseline community-level variation and intraclass correlation coefficient (ICC).
- **Model I:** Individual- and household-level predictors.
- **Model II:** Community-level predictors.
- **Model III:** Fully adjusted model incorporating individual-, household- and community-level factors.

Adjusted odds ratios (AORs), 95% confidence intervals and statistical significance were assessed.

### 4. Spatial Analysis

Spatial methods were used to investigate geographical variation and clustering of inadequate dietary diversity:

- Global Moran's I: Spatial autocorrelation.
- Moran's scatter plot: Spatial clustering patterns.
- Local Moran's I: Local spatial autocorrelation.
- Getis-Ord Gi*: Identification of spatial hotspots and coldspots.
- Ordinary kriging: Spatial interpolation.

### 5. Visualization
- Geographical distribution maps.
- Spatial autocorrelation plots.
- Hotspot and coldspot maps.
- Statistical tables and figures.

## Software

- Stata 17.1: Data management and multilevel statistical analysis.
- R and RStudio: Spatial analysis, mapping and visualization.

## Repository Structure

```text
dietary-diversity-children-under-five-somaliland/
│
├── 01_data_management/
├── 02_descriptive_analysis/
├── 03_multilevel_analysis/
├── 04_spatial_analysis/
├── 05_visualization/
├── 06_tables_figures/
│
└── README.md
```

## Data Availability and Ethical Considerations

The original SLHDS 2020 dataset is not included in this repository because of institutional data-sharing restrictions. Access to the dataset is subject to authorization from the Central Statistics Department, Ministry of Planning and National Development, Somaliland.

No individual-level identifiable or confidential survey information is shared through this repository.

## Publication

**Mohamed FI, Korse AH, Dahir HM (2026).**

*Exploring spatial variations and determinants of dietary diversity among children under five years in Somaliland: Spatial and multilevel analysis using DHS data 2020.*

Journal of Health, Population and Nutrition. 45:106.

**DOI:** https://doi.org/10.1186/s41043-026-01266-1

## Researcher

**Farduus Ibraahim Mohamed**

Public Health | Epidemiology | Researcher

ORCID: https://orcid.org/0009-0003-4559-720X

Google Scholar: https://scholar.google.com/citations?user=FmRNQ4YAAAAJ&hl=en

## Reproducibility

This repository is intended to support research transparency and reproducibility by documenting the statistical procedures and analytical code used in the study.
