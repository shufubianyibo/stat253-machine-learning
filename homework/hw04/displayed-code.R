# Code extracted from visible R source blocks in report.html.
# This is not the original Rmd. Hidden chunks and chunk options cannot be recovered.
# It is an archive of displayed code, not a verified standalone script.

# ---- Displayed code block 1 ----
# Specify the algorithm
my_spec <- aaa() %>% 
  set_mode("regression") %>% 
  set_engine(bbb) %>% 
  set_args(ccc)

# Construct the variable recipe
# Include steps to (1) convert categorical predictors to dummy variables ; and (2) standardize quantitative predictors
my_variable_recipe <- recipe(y ~ ., data = my_data) %>% 
  step_dummy(all_nominal_predictors()) %>% 
  step_normalize(all_numeric_predictors())

# Set up the modeling workflow
my_workflow <- workflow() %>% 
  add_recipe(my_variable_recipe) %>% 
  add_model(my_spec)

# ---- Displayed code block 2 ----
set.seed(___)
my_models <- my_workflow %>% 
  tune_grid(
    grid = grid_regular(___(range = c(___, ___)), levels = 75),
    resamples = vfold_cv(my_data, v = 8),
    metrics = metric_set(mae)
  )

# ---- Displayed code block 3 ----
# Identify the tuning parameter which produced the lowest CV MAE
my_parameter <- my_models %>% 
  select_best(metric = "mae")

# Finalize the algorithm using this tuning parameter
my_final_model <- my_workflow %>% 
  finalize_workflow(parameters = my_parameter) %>% 
  fit(data = my_data)
