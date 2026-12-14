# project-4
Group 4 Project for DSCI445 @ CSU

DSCI 445 Final Project - Predictors of Healthcare Expenditure
Authors: Alison Podgorski, Emmy Krastev, Stuart Motes, Vincent Ma

REPRODUCIBILITY:
Download "Presentation.Rmd", "PaperDraft.Rmd", and "model_df.csv","healthcare_all_maps.rds", and "state_years.csv" from the data folder.  
Host all 5 files in the same folder (optionally, make sure your working directory is this folder with getwd(). If not, use setwd("folder")).   
Knit "Presentation.Rmd" for our slides and "PaperDraft.Rmd" for our paper.  
See package dependencies below; if given an error for not having a package, install it with install.packages("name").

Package Dependencies:  
- tidymodels  
- knitr  
- glmnet (LASSO, Ridge)  
- leaps (Backwards Subset Selection)  
- rpart (Regression Tree)  
- sf (geographic data wrangling)  
- scales (plot formatting)  
- patchwork (plot formatting)  
- ggrepel (plot formatting)  

Random processes seed:  
set.seed(445)

NOTE:
If you would like to reproduce the results for the cleaned data "model_df.csv" you can follow the steps below:
1. Download the raw data files from this link: https://ghdx.healthdata.org/record/ihme-data/us-health-care-spending-cause-county-2010-2019
by going to the files tab and clicking Aggregate Tables 1-5 and Aggregate Tables 6-10
2. You will then need to rename the downloaded files and rename them to match the names in the Cleaning.R file (T5.csv,T8.csv,T9.csv, and T10.csv)
the downloaded file name should look like this: IHME_USA_HEALTH_CARE_SPENDING_CAUSE_COUNTY_2010_2019_TABLE_3_COUNTY_TOC_PAYER_2015_2019_Y2025M02D13
The table names in the cleaning.R files match the table name listed in the original name
3. Then put tables 5-10 into a folder and set as your directory following the instructions above
4. Then you can run the cleaning.R file, which will download a copy of model_df.csv as well as state_years.csv to your computer through the readr package
