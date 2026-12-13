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
