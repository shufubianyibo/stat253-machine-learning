# Code extracted from visible R source blocks in report.html.
# This is not the original Rmd. Hidden chunks and chunk options cannot be recovered.
# It is an archive of displayed code, not a verified standalone script.

# ---- Displayed code block 1 ----
# Load packages
library(tidymodels)
library(tidyverse)
library(rpart)
library(rpart.plot)
library(vip)

# Load data
survey_data <- read.csv("https://bcheggeseth.github.io/253_spring_2024/data/pulse_of_the_nation_processed.csv") %>% 
  mutate_if(is.character, as.factor) %>% 
  mutate(trump_approval = case_when(
    trump_approval == "Strongly disapprove" ~ "1",
    trump_approval == "Somewhat disapprove" ~ "2",
    trump_approval == "Neither approve nor disapprove" ~ "3",
    trump_approval == "Somewhat Approve" ~ "4",
    trump_approval == "Strongly Approve" ~ "5",
    .default = as.factor(trump_approval)
  ))

# ---- Displayed code block 2 ----
tree_spec <- decision_tree() %>%
  set_mode("classification") %>% 
  set_engine(engine = "rpart") %>% 
  set_args(cost_complexity = tune(), min_n = 2, tree_depth = 30)
variable_recipe <- recipe(climate_change ~ ., data = survey_data)
tree_workflow <- workflow() %>% 
  add_recipe(variable_recipe) %>% 
  add_model(tree_spec)
set.seed(253)
tree_models <- tree_workflow %>% 
  tune_grid(
    grid = grid_regular(cost_complexity(range = c(-5, 0.1)), levels = 10),
    resamples = vfold_cv(survey_data, v = 10),
    metrics = metric_set(accuracy)
  ) 

tree_models %>% 
  collect_metrics()
## # A tibble: 10 × 7
##    cost_complexity .metric  .estimator  mean     n std_err .config              
##              <dbl> <chr>    <chr>      <dbl> <int>   <dbl> <chr>                
##  1       0.00001   accuracy multiclass 0.589    10 0.0150  Preprocessor1_Model01
##  2       0.0000369 accuracy multiclass 0.589    10 0.0150  Preprocessor1_Model02
##  3       0.000136  accuracy multiclass 0.589    10 0.0150  Preprocessor1_Model03
##  4       0.000501  accuracy multiclass 0.589    10 0.0150  Preprocessor1_Model04
##  5       0.00185   accuracy multiclass 0.604    10 0.0187  Preprocessor1_Model05
##  6       0.00681   accuracy multiclass 0.662    10 0.0121  Preprocessor1_Model06
##  7       0.0251    accuracy multiclass 0.666    10 0.00618 Preprocessor1_Model07
##  8       0.0926    accuracy multiclass 0.65     10 0.0120  Preprocessor1_Model08
##  9       0.341     accuracy multiclass 0.65     10 0.0120  Preprocessor1_Model09
## 10       1.26      accuracy multiclass 0.65     10 0.0120  Preprocessor1_Model10

# ---- Displayed code block 3 ----
climate_parameters <- tree_models %>% 
  select_best(metric = "accuracy")
climate_tree <- tree_workflow %>% 
  finalize_workflow(parameters = climate_parameters) %>% 
  fit(data = survey_data)

# ---- Displayed code block 4 ----
climate_tree %>% 
  extract_fit_engine() %>% 
  rpart.plot()

# ---- Displayed code block 5 ----
tree_models %>% 
  autoplot() + 
  scale_x_continuous()

# ---- Displayed code block 6 ----
# Obtain the CV accuracy
tree_models %>% 
  collect_metrics() %>% 
  filter(cost_complexity == climate_parameters$cost_complexity)
## # A tibble: 1 × 7
##   cost_complexity .metric  .estimator  mean     n std_err .config              
##             <dbl> <chr>    <chr>      <dbl> <int>   <dbl> <chr>                
## 1          0.0251 accuracy multiclass 0.666    10 0.00618 Preprocessor1_Model07

# ---- Displayed code block 7 ----
# In-sample confusion matrix
in_sample_confusion <- climate_tree %>% 
  augment(new_data = survey_data) %>% 
  conf_mat(truth = climate_change, estimate = .pred_class)
in_sample_confusion
##                                Truth
## Prediction                      Not Real At All Real and Caused by People
##   Not Real At All                            58                        26
##   Real and Caused by People                  59                       574
##   Real but not Caused by People              38                        50
##                                Truth
## Prediction                      Real but not Caused by People
##   Not Real At All                                          33
##   Real and Caused by People                               111
##   Real but not Caused by People                            51

# ---- Displayed code block 8 ----
tree_spec <- decision_tree() %>%
  set_mode("regression") %>% 
  set_engine(engine = "rpart") %>% 
  set_args(cost_complexity = 0.01, min_n = 2, tree_depth = 30)
age_tree <- tree_spec %>% 
  fit(age ~ ., data = survey_data)

# ---- Displayed code block 9 ----
age_tree %>% 
  extract_fit_engine() %>% 
  rpart.plot()

# ---- Displayed code block 10 ----
set.seed(253)
rf_spec <- rand_forest()  %>%
  set_mode("regression") %>%
  set_engine(engine = "ranger") %>% 
  set_args(
    mtry = 6,
    trees = 1000,
    min_n = 2,
    probability = FALSE,
    importance = "impurity"
  )

age_forest <- rf_spec %>% 
  fit(age ~ ., data = survey_data)

# ---- Displayed code block 11 ----
age_forest
## parsnip model object
## 
## Ranger result
## 
## Call:
##  ranger::ranger(x = maybe_data_frame(x), y = y, mtry = min_cols(~6,      x), num.trees = ~1000, min.node.size = min_rows(~2, x), probability = ~FALSE,      importance = ~"impurity", num.threads = 1, verbose = FALSE,      seed = sample.int(10^5, 1)) 
## 
## Type:                             Regression 
## Number of trees:                  1000 
## Sample size:                      1000 
## Number of independent variables:  15 
## Mtry:                             6 
## Target node size:                 2 
## Variable importance mode:         impurity 
## Splitrule:                        variance 
## OOB prediction error (MSE):       238.3401 
## R squared (OOB):                  0.1380605
sqrt(238.3401)
## [1] 15.43827

# ---- Displayed code block 12 ----
age_forest %>%
  extract_fit_engine() %>%
  pluck("variable.importance") %>% 
  sort(decreasing = TRUE)
##            income             books      transformers         education 
##         52804.971         41052.868         34074.487         17370.106 
##    trump_approval science_is_honest vaccines_are_safe            gender 
##         17149.544         15663.680         15347.078         12556.510 
##             party    fed_sci_budget    climate_change         earth_sun 
##         12002.577         11237.862          9793.066          8434.638 
##       wise_unwise            ghosts            robots 
##          8252.344          7726.622          7095.919
library(vip)
age_forest %>% 
  vip(geom = "point", num_features = 15)

# ---- Displayed code block 13 ----
survey_data %>%
  ggplot(aes(x=income,y=age)) +
    geom_point()

# ---- Displayed code block 14 ----
survey_data %>%
  ggplot(aes(x=transformers,y=age)) +
    geom_point()

# ---- Displayed code block 15 ----
survey_data = survey_data %>%
  mutate(trans_class = cut( transformers ,
        breaks=c(-1,0,1,2,3,4,5) ,
        labels = c("0","1","2","3","4","5")))
survey_data %>%
  ggplot(aes(x=trans_class,y=age)) +
    geom_boxplot()
