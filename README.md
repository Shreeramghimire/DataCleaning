# DataCleaning
# Getting and Cleaning Data - Course Project

## Overview
This repository contains the code and output for the Coursera "Getting and Cleaning Data" course project. The purpose of this project is to prepare a tidy data set for analysis from the raw data collected from Samsung Galaxy S smartphone accelerometers.

## Files
- `run_analysis.R` : Script to download, merge, clean, and summarize the data.
- `tidy_dataset.txt` : The resulting tidy dataset with averages for each variable per activity and subject.
- `CodeBook.md` : Describes the variables, data, and transformations.

## Instructions
1. Place `run_analysis.R` in your working directory.
2. Ensure you have `dplyr` installed (`install.packages("dplyr")`).
3. Run the script: `source("run_analysis.R")`.
4. The tidy dataset `tidy_dataset.txt` will be created in your working directory.
