
# Part 1 – Set Up Your RStudio Project and GitHub Repository

library(tidyverse)
library(fpp3)
library(glmnet)
library(ranger)
library(xgboost)
library(fredr)
library(pROC)

# Part 2 -Penalized Regression: Forecasting Unemployment with 121 Predictors

## 2.1 - The data

### 2.1a 

fm <- read_csv("data/fredmd_transformed.csv", show_col_types = FALSE)
dim(fm)

fm_u <- fm |>
  mutate(y_next = lead(UNRATE)) |>     # next month's change in the unemployment rate
  filter(!is.na(y_next))

X <- fm_u |> select(-date, -y_next) |> as.matrix()   # predictors: all series this month
y <- fm_u$y_next                                     # target: next month's change

train <- fm_u$date < as.Date("1979-12-01")                                     # 1960-1979
val   <- fm_u$date >= as.Date("1979-12-01") & fm_u$date < as.Date("1989-12-01") # 1980-1989

X_train <- X[train, ]
y_train <- y[train]
X_val   <- X[val, ]
y_val   <- y[val]

### 2.1b - Compute Means of the target

tibble(Sample = c("Training (Apr 1960-Dec 1979)", "Validation (Jan 1980-Dec 1989)"),
       `Mean monthly change in UNRATE (pp)` = target_means) |>
  kable(digits = 4)



