# Class 1 Survey Data Analysis

## Project Description
This repository includes the Class 1 survey dataset and R code used to analyze it. The project is part of an exercise to practice working with real-world data in R. The analysis includes basic data cleaning, variable renaming, and exploring patterns in survey responses, such as favorite animals, birth dates, and seasonal trends.

## Files Included
- `Class1_Survey_Fall_2025.csv`: Original Class 1 survey dataset imported from GitHub
- `analysis_code.R`: R script used to clean, summarize, and visualize the survey data
- `README.md`: This file

## What the Code Does
- Loads necessary R packages (`readr`, `dplyr`)
- Imports the Class 1 survey dataset from GitHub
- Performs basic data cleaning, including:
  - Renaming variables
  - Converting birth dates and months to numeric
  - Cleaning unusual values in birthday and birth month
- Creates a new variable `bseason` for birth season based on birth month
- Generates summary statistics for:
  - Number of observations and variables
  - Variable types
  - Medians of birthday and birth month
  - Cross-tabulations of favorite animals and birth seasons
- Calculates proportions to interpret survey patterns

## How to Run the Code
1. Download or clone this repository to your computer
2. Open `analysis_code.R` in RStudio
3. Make sure your working directory is set to the folder where the files are saved
4. Run the script

## Author
- Name: Ebrima Touray  
- Course: Advanced Data Analysis (Fall 2025)  
- Date: September 17, 2025