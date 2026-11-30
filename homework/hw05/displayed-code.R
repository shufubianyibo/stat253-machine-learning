# Code extracted from visible R source blocks in report.html.
# This is not the original Rmd. Hidden chunks and chunk options cannot be recovered.
# It is an archive of displayed code, not a verified standalone script.

# ---- Displayed code block 1 ----
# Load packages
library(tidyverse)
library(tidymodels)

# ---- Displayed code block 2 ----
# Load & process weather data for Sydney
# For SIMPLICITY we'll only keep days with complete information
# (we could instead, but won't, impute these missing data points)
library(rattle)
data("weatherAUS")
sydney <- weatherAUS %>% 
  filter(Location == "Sydney", !is.na(RainTomorrow)) %>% 
  select(-Location, -Date, -RISK_MM, -WindGustDir, -WindGustSpeed) %>% 
  na.omit()

# ---- Displayed code block 3 ----
# There are 18 possible predictors of RainTomorrow!
head(sydney, 3)
## # A tibble: 3 × 19
##   MinTemp MaxTemp Rainfall Evaporation Sunshine WindDir9am WindDir3pm
##     <dbl>   <dbl>    <dbl>       <dbl>    <dbl> <ord>      <ord>     
## 1    19.5    22.4     15.6         6.2      0   S          SSW       
## 2    19.5    25.6      6           3.4      2.7 W          E         
## 3    21.6    24.5      6.6         2.4      0.1 ESE        ESE       
## # ℹ 12 more variables: WindSpeed9am <dbl>, WindSpeed3pm <dbl>,
## #   Humidity9am <int>, Humidity3pm <int>, Pressure9am <dbl>, Pressure3pm <dbl>,
## #   Cloud9am <int>, Cloud3pm <int>, Temp9am <dbl>, Temp3pm <dbl>,
## #   RainToday <fct>, RainTomorrow <fct>
dim(sydney)
## [1] 3828   19

# ---- Displayed code block 4 ----
# STEP 0: Organize the RainTomorrow categories 
# (Ensure that "Yes" is treated as the category of interest, and "No" is not)
sydney <- sydney %>%
  mutate(RainTomorrow = relevel(RainTomorrow, ref = "No"))

# ---- Displayed code block 5 ----
# STEP 1: Specify the logistic regression algorithm
# You will use this for all 3 models!
logistic_spec <- logistic_reg()%>%
  set_mode("classification") %>% 
  set_engine("glm")

# ---- Displayed code block 6 ----
# STEP 2: Build the 3 models (take note of the predictors in each)
# Since we don't have any pre-processing steps, we can skip the recipe and workflow steps!
model_1 <- logistic_spec %>% 
  fit(RainTomorrow ~ RainToday, data = sydney)
model_2 <- logistic_spec %>% 
  fit(RainTomorrow ~ Humidity9am, data = sydney)
model_4 <- logistic_spec %>%  # "model_4" is not a typo
  fit(RainTomorrow ~ ., data = sydney)

# ---- Displayed code block 7 ----
# CV for model_1
set.seed(253)
model_1_cv <- logistic_spec %>% 
  fit_resamples(
    RainTomorrow ~ RainToday,
    resamples = vfold_cv(sydney, v = 10), 
    control = control_resamples(save_pred = TRUE, event_level = 'second'),
    metrics = metric_set(accuracy, sensitivity, specificity)
)
model_1_cv %>% 
  collect_metrics()
## # A tibble: 3 × 6
##   .metric     .estimator  mean     n std_err .config             
##   <chr>       <chr>      <dbl> <int>   <dbl> <chr>               
## 1 accuracy    binary     0.744    10 0.00877 Preprocessor1_Model1
## 2 sensitivity binary     0.346    10 0.0758  Preprocessor1_Model1
## 3 specificity binary     0.882    10 0.0261  Preprocessor1_Model1

# ---- Displayed code block 8 ----
# CV for model_2
# Store as model_2_cv
set.seed(253)
model_2_cv <- logistic_spec %>% 
  fit_resamples(
    RainTomorrow ~ Humidity9am,
    resamples = vfold_cv(sydney, v = 10), 
    control = control_resamples(save_pred = TRUE, event_level = 'second'),
    metrics = metric_set(accuracy, sensitivity, specificity)
)
model_2_cv %>% 
  collect_metrics()
## # A tibble: 3 × 6
##   .metric     .estimator  mean     n std_err .config             
##   <chr>       <chr>      <dbl> <int>   <dbl> <chr>               
## 1 accuracy    binary     0.761    10 0.00605 Preprocessor1_Model1
## 2 sensitivity binary     0.166    10 0.00639 Preprocessor1_Model1
## 3 specificity binary     0.957    10 0.00379 Preprocessor1_Model1

# ---- Displayed code block 9 ----
# CV for model_4
# Store as model_4_cv
set.seed(253)
model_4_cv <- logistic_spec %>% 
  fit_resamples(
    RainTomorrow ~ .,
    resamples = vfold_cv(sydney, v = 10), 
    control = control_resamples(save_pred = TRUE, event_level = 'second'),
    metrics = metric_set(accuracy, sensitivity, specificity)
)
model_4_cv %>% 
  collect_metrics()
## # A tibble: 3 × 6
##   .metric     .estimator  mean     n std_err .config             
##   <chr>       <chr>      <dbl> <int>   <dbl> <chr>               
## 1 accuracy    binary     0.837    10 0.00736 Preprocessor1_Model1
## 2 sensitivity binary     0.566    10 0.0168  Preprocessor1_Model1
## 3 specificity binary     0.928    10 0.00398 Preprocessor1_Model1

# ---- Displayed code block 10 ----
# Plot the relationship
ggplot(sydney, aes(x = RainToday, fill = RainTomorrow)) + 
  geom_bar()

# ---- Displayed code block 11 ----
# model_1 coefficients
model_1%>%
  tidy()
## # A tibble: 2 × 5
##   term         estimate std.error statistic   p.value
##   <chr>           <dbl>     <dbl>     <dbl>     <dbl>
## 1 (Intercept)     -1.62    0.0502     -32.3 2.46e-229
## 2 RainTodayYes     1.63    0.0822      19.9 5.93e- 88

# ---- Displayed code block 12 ----
new_days <- data.frame(Day = c(1, 2), RainToday = c("No", "Yes"))
new_days
##   Day RainToday
## 1   1        No
## 2   2       Yes

# ---- Displayed code block 13 ----
# Probability of rain on Day 1 (calculate from scratch)
exp(-1.623237)/(exp(-1.623237)+1)
## [1] 0.1647589

# ---- Displayed code block 14 ----
# Probability of rain on Day 2 (calculate from scratch)
exp(-1.623237+1.633819)/(exp(-1.623237+1.633819)+1)
## [1] 0.5026455

# ---- Displayed code block 15 ----
# Confirm calculations using a built-in R function
predict_days <- model_1 %>%
  augment(new_data = new_days)
predict_days
## # A tibble: 2 × 5
##   .pred_class .pred_No .pred_Yes   Day RainToday
##   <fct>          <dbl>     <dbl> <dbl> <chr>    
## 1 No             0.835     0.165     1 No       
## 2 Yes            0.497     0.503     2 Yes

# ---- Displayed code block 16 ----
in_sample_classifications <- model_1 %>% 
  augment(new_data = sydney)
in_sample_confusion <- in_sample_classifications %>% 
  conf_mat(truth = RainTomorrow, estimate = .pred_class)
in_sample_confusion
##           Truth
## Prediction   No  Yes
##        No  2408  475
##        Yes  470  475

# ---- Displayed code block 17 ----
# Overall accuracy
(475 + 2408)/(2408 + 475 + 470 + 475)
## [1] 0.7531348

# Sensitivity
475/(475+475)
## [1] 0.5

# Specificity
2408/(2408+470)
## [1] 0.8366921

# ---- Displayed code block 18 ----
summary(in_sample_confusion, event_level = "second")
## # A tibble: 13 × 3
##    .metric              .estimator .estimate
##    <chr>                <chr>          <dbl>
##  1 accuracy             binary         0.753
##  2 kap                  binary         0.337
##  3 sens                 binary         0.5  
##  4 spec                 binary         0.837
##  5 ppv                  binary         0.503
##  6 npv                  binary         0.835
##  7 mcc                  binary         0.337
##  8 j_index              binary         0.337
##  9 bal_accuracy         binary         0.668
## 10 detection_prevalence binary         0.247
## 11 precision            binary         0.503
## 12 recall               binary         0.5  
## 13 f_meas               binary         0.501

# ---- Displayed code block 19 ----
in_sample_classifications <- model_4 %>% 
  augment(new_data = sydney)
in_sample_confusion <- in_sample_classifications %>% 
  conf_mat(truth = RainTomorrow, estimate = .pred_class)
in_sample_confusion
##           Truth
## Prediction   No  Yes
##        No  2687  402
##        Yes  191  548
(2687+548)/(2687 + 402 + 191 + 548)
## [1] 0.8450888

# ---- Displayed code block 20 ----
set.seed(253)
model_4_cv <- logistic_spec %>% 
  fit_resamples(
    RainTomorrow ~ .,
    resamples = vfold_cv(sydney, v = 10), 
    control = control_resamples(save_pred = TRUE, event_level = 'second'),
    metrics = metric_set(accuracy)
)
model_4_cv %>% 
  collect_metrics()
## # A tibble: 1 × 6
##   .metric  .estimator  mean     n std_err .config             
##   <chr>    <chr>      <dbl> <int>   <dbl> <chr>               
## 1 accuracy binary     0.837    10 0.00736 Preprocessor1_Model1

# ---- Displayed code block 21 ----
model_4_predictions <- model_4 %>%
  augment(new_data = sydney) %>% 
  select(RainTomorrow, .pred_Yes)
head(model_4_predictions)
## # A tibble: 6 × 2
##   RainTomorrow .pred_Yes
##   <fct>            <dbl>
## 1 Yes              0.920
## 2 Yes              0.582
## 3 Yes              0.900
## 4 Yes              0.896
## 5 Yes              0.322
## 6 Yes              0.921

# ---- Displayed code block 22 ----
ggplot(model_4_predictions, aes(y = .pred_Yes, x = RainTomorrow))+
  geom_boxplot()+
  geom_hline(yintercept = 0.25)

# ---- Displayed code block 23 ----
# NOTE the information needed to run this function!
model_4_predictions %>% 
  roc_curve(truth = RainTomorrow, .pred_Yes, event_level = "second")%>%
  filter(specificity >= 0.75)%>%
  head(1)
## # A tibble: 1 × 3
##   .threshold specificity sensitivity
##        <dbl>       <dbl>       <dbl>
## 1      0.181       0.750       0.836

# ---- Displayed code block 24 ----
# ROC curve
model_4_predictions %>% 
  roc_curve(truth = RainTomorrow, .pred_Yes, event_level = "second") %>% 
  autoplot()

# ---- Displayed code block 25 ----

# AUC
model_4_predictions %>% 
  roc_auc(truth = RainTomorrow, .pred_Yes, event_level = "second")
## # A tibble: 1 × 3
##   .metric .estimator .estimate
##   <chr>   <chr>          <dbl>
## 1 roc_auc binary         0.880

# ---- Displayed code block 26 ----
# STEP 1: Specify the LASSO algorithm 
lasso_spec <- logistic_reg() %>%
  set_mode("classification") %>% 
  set_engine("glmnet")%>%                 
  set_args(mixture = 1, penalty = tune())

# ---- Displayed code block 27 ----
# STEP 2: Variable recipe
# Remember that the LASSO requires us to pre-process categorical predictors


variable_recipe <- recipe(RainTomorrow~ ., data = sydney) %>% 
  step_dummy(all_nominal_predictors()) %>%
  step_normalize(all_numeric_predictors())

# ---- Displayed code block 28 ----
# STEP 3: Workflow (algorithm + recipe)
lasso_workflow <- workflow() %>% 
  add_recipe(variable_recipe) %>% 
  add_model(lasso_spec)

# ---- Displayed code block 29 ----
# STEP 4: Estimate 50 LASSO models
set.seed(253)
lasso_models <- lasso_workflow %>% 
  tune_grid(
    grid = grid_regular(penalty(range = c(-2,-0.75)), levels = 50),  
    resamples = vfold_cv(sydney, v = 10),   
    metrics = metric_set(roc_auc)
  )
lasso_models
## # Tuning results
## # 10-fold cross-validation 
## # A tibble: 10 × 4
##    splits             id     .metrics          .notes          
##    <list>             <chr>  <list>            <list>          
##  1 <split [3445/383]> Fold01 <tibble [50 × 5]> <tibble [0 × 3]>
##  2 <split [3445/383]> Fold02 <tibble [50 × 5]> <tibble [0 × 3]>
##  3 <split [3445/383]> Fold03 <tibble [50 × 5]> <tibble [0 × 3]>
##  4 <split [3445/383]> Fold04 <tibble [50 × 5]> <tibble [0 × 3]>
##  5 <split [3445/383]> Fold05 <tibble [50 × 5]> <tibble [0 × 3]>
##  6 <split [3445/383]> Fold06 <tibble [50 × 5]> <tibble [0 × 3]>
##  7 <split [3445/383]> Fold07 <tibble [50 × 5]> <tibble [0 × 3]>
##  8 <split [3445/383]> Fold08 <tibble [50 × 5]> <tibble [0 × 3]>
##  9 <split [3446/382]> Fold09 <tibble [50 × 5]> <tibble [0 × 3]>
## 10 <split [3446/382]> Fold10 <tibble [50 × 5]> <tibble [0 × 3]>

# ---- Displayed code block 30 ----
autoplot(lasso_models) + 
  scale_x_continuous() + 
  xlab(expression(lambda)) + 
  geom_errorbar(data = collect_metrics(lasso_models),
  aes(x = penalty, ymin = mean - std_err, ymax = mean + std_err), alpha = 0.5)

# ---- Displayed code block 31 ----
parsimonious_penalty <- lasso_models %>% 
  select_by_one_std_err(metric = "roc_auc", desc(penalty))

model_3 <- lasso_workflow %>% 
  finalize_workflow(parameters = parsimonious_penalty) %>% 
  fit(data = sydney)

# ---- Displayed code block 32 ----
model_3 %>% 
  tidy() %>% 
  filter(estimate != 0)
## # A tibble: 7 × 3
##   term          estimate penalty
##   <chr>            <dbl>   <dbl>
## 1 (Intercept)    -1.43    0.0324
## 2 Rainfall        0.0409  0.0324
## 3 Sunshine       -0.499   0.0324
## 4 Humidity3pm     0.566   0.0324
## 5 Cloud3pm        0.250   0.0324
## 6 WindDir3pm_04   0.104   0.0324
## 7 RainToday_Yes   0.152   0.0324

# ---- Displayed code block 33 ----
# model_1 CV metrics
set.seed(253)
model_1_cv <- logistic_spec %>% 
  fit_resamples(
    RainTomorrow ~ RainToday,
    resamples = vfold_cv(sydney, v = 10), 
    control = control_resamples(save_pred = TRUE, event_level = 'second'),
    metrics = metric_set(accuracy, sensitivity, specificity)
)
model_1_cv %>% 
  collect_metrics()
## # A tibble: 3 × 6
##   .metric     .estimator  mean     n std_err .config             
##   <chr>       <chr>      <dbl> <int>   <dbl> <chr>               
## 1 accuracy    binary     0.744    10 0.00877 Preprocessor1_Model1
## 2 sensitivity binary     0.346    10 0.0758  Preprocessor1_Model1
## 3 specificity binary     0.882    10 0.0261  Preprocessor1_Model1

# model_2 CV metrics
set.seed(253)
model_2_cv <- logistic_spec %>% 
  fit_resamples(
    RainTomorrow ~ Humidity9am,
    resamples = vfold_cv(sydney, v = 10), 
    control = control_resamples(save_pred = TRUE, event_level = 'second'),
    metrics = metric_set(accuracy, sensitivity, specificity)
)
model_2_cv %>% 
  collect_metrics()
## # A tibble: 3 × 6
##   .metric     .estimator  mean     n std_err .config             
##   <chr>       <chr>      <dbl> <int>   <dbl> <chr>               
## 1 accuracy    binary     0.761    10 0.00605 Preprocessor1_Model1
## 2 sensitivity binary     0.166    10 0.00639 Preprocessor1_Model1
## 3 specificity binary     0.957    10 0.00379 Preprocessor1_Model1

# model_3 CV metrics
set.seed(253)
model_3_cv <- logistic_spec %>% 
  fit_resamples(
    RainTomorrow ~ Rainfall + Sunshine + Humidity3pm + Pressure9am + Cloud3pm + WindDir3pm + RainToday,
    resamples = vfold_cv(sydney, v = 10), 
    control = control_resamples(save_pred = TRUE, event_level = 'second'),
    metrics = metric_set(accuracy, sensitivity, specificity)
)
model_3_cv %>% 
  collect_metrics()
## # A tibble: 3 × 6
##   .metric     .estimator  mean     n std_err .config             
##   <chr>       <chr>      <dbl> <int>   <dbl> <chr>               
## 1 accuracy    binary     0.833    10 0.00662 Preprocessor1_Model1
## 2 sensitivity binary     0.547    10 0.0138  Preprocessor1_Model1
## 3 specificity binary     0.928    10 0.00493 Preprocessor1_Model1

# model_4 CV metrics
set.seed(253)
model_4_cv <- logistic_spec %>% 
  fit_resamples(
    RainTomorrow ~ .,
    resamples = vfold_cv(sydney, v = 10), 
    control = control_resamples(save_pred = TRUE, event_level = 'second'),
    metrics = metric_set(accuracy, sensitivity, specificity)
)
model_4_cv %>% 
  collect_metrics()
## # A tibble: 3 × 6
##   .metric     .estimator  mean     n std_err .config             
##   <chr>       <chr>      <dbl> <int>   <dbl> <chr>               
## 1 accuracy    binary     0.837    10 0.00736 Preprocessor1_Model1
## 2 sensitivity binary     0.566    10 0.0168  Preprocessor1_Model1
## 3 specificity binary     0.928    10 0.00398 Preprocessor1_Model1

# ---- Displayed code block 34 ----
all_model_predictions <- rbind(
  augment(model_1, new_data = sydney),
  augment(model_2, new_data = sydney),
  augment(model_3, new_data = sydney),
  augment(model_4, new_data = sydney)
) %>% 
  mutate(model = rep(c("model 1", "model 2", "model 3", "model 4"), each = nrow(sydney))) %>% 
  select(model, RainTomorrow, .pred_Yes)

# ---- Displayed code block 35 ----
# Plot the ROC curves on one plot
all_model_predictions %>% 
  group_by(model) %>% 
  roc_curve(truth = RainTomorrow, .pred_Yes, event_level = "second") %>% 
  autoplot()

# ---- Displayed code block 36 ----
# Calculate AUC for all 4 models
all_model_predictions %>% 
  group_by(model) %>% 
  roc_auc(truth = RainTomorrow, .pred_Yes, event_level = "second")
## # A tibble: 4 × 4
##   model   .metric .estimator .estimate
##   <chr>   <chr>   <chr>          <dbl>
## 1 model 1 roc_auc binary         0.668
## 2 model 2 roc_auc binary         0.726
## 3 model 3 roc_auc binary         0.861
## 4 model 4 roc_auc binary         0.880
