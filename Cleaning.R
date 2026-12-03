library(tidyverse)
library(dplyr)
library(tidyr)
# We want table 5,8,9,10 combined
t5 <- read.csv("T5.CSV") # All-payers
t8 <- read.csv("T8.CSV") # Medicaid
t9 <- read.csv("T9.CSV") # Medicaid
t10 <- read.csv("T10.CSV") # Medicaid

df_list <- list(t5, t8, t9, t10) %>%
  lapply(function(d) {
    d %>% mutate(
      year_id = as.integer(year_id),
      fips    = as.integer(fips),
      sex_id  = as.integer(sex_id)
    )
  })

combined <- bind_rows(df_list, .id = "source_dataset")
dim(combined)
head(combined)
table(combined$source_dataset, combined$payer)
table(combined$year_id, combined$payer)

# Quirks:
# - Tables 8,9, and 10 (Medicaid) only cover 2010,2013,2016.
#   - Table 5 however is annual, which allows for more lags.
# - Drop upper/lower columns of target (spend_pc_mean)
# - Requires only one "age_name," otherwise each observation appears twice.
# - Training/Testing splits should respect geography

# One row per state, predict final year from previous years

# Medicaid only, "Age/sex-standardized" only
med <- bind_rows(t8, t9, t10) %>%
  filter(age_name == "Age/sex-standardized") %>%
  select(year_id, location_name, fips,
         spend_pc = spend_per_capita_mean,
         spend_bene = spend_per_bene_mean,
         spend_vol = spend_per_vol_mean,
         vol_pc = vol_per_capita_mean,
         vol_bene = vol_per_bene_mean)

# All-payers, "Age/sex-standardized" only
allp <- t5 %>%
  filter(age_name == "Age/sex-standardized") %>%
  select(year_id, location_name, fips,
         allpayer_pc = spend_per_capita_mean)

target_year <- 2018 # Keep in mind that lags only exist for three years among medicaid users
# 2018 can still be chosen as the target variable, medicaid just becomes a slightly worse predictor.
# 

# Getting rid of data within the target year
y <- med %>%
  filter(year_id == target_year) %>%
  select(location_name, fips, y_spend_pc = spend_pc)

# Lagged Medicaid predictors
med_lags <- med %>%
  filter(year_id < target_year) %>%
  pivot_wider(id_cols = c(location_name, fips),
              names_from = year_id,
              values_from = c(spend_pc, spend_bene, spend_vol, vol_pc, vol_bene),
              names_glue = "{.value}_{year_id}")

# Lagged predictors for everyone else
allp_lags <- allp %>%
  filter(year_id < target_year) %>%
  pivot_wider(id_cols = c(location_name, fips),
              names_from = year_id,
              values_from = allpayer_pc,
              names_glue = "allpayer_pc_{year_id}")

model_df <- y %>%
  inner_join(med_lags,  by = c("location_name", "fips")) %>%
  inner_join(allp_lags, by = c("location_name", "fips"))

dim(model_df)
colSums(is.na(model_df))
