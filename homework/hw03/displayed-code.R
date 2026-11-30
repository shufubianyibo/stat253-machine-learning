# Code extracted from visible R source blocks in report.html.
# This is not the original Rmd. Hidden chunks and chunk options cannot be recovered.
# It is an archive of displayed code, not a verified standalone script.

# ---- Displayed code block 1 ----
# Load packages
# (You might need to install ggridges)
library(ggridges) # for joy plots
library(tidymodels)
library(tidyverse)

# Load data
music <- read_csv("https://bcheggeseth.github.io/253_spring_2024/data/spotify_new.csv")

# ---- Displayed code block 2 ----
range(music$popularity)
## [1] 21 98
min(music$popularity)
## [1] 21
max(music$popularity)
## [1] 98

# ---- Displayed code block 3 ----
music_atp <- music %>%
  select(title,artist,popularity)
head(arrange(music_atp,desc(popularity)),6)
## # A tibble: 6 × 3
##   title                                         artist      popularity
##   <chr>                                         <chr>            <dbl>
## 1 Circles                                       Post Malone         98
## 2 Ayy Macarena                                  Tyga                91
## 3 I Don't Care (with Justin Bieber)             Ed Sheeran          90
## 4 Goodbyes (feat. Young Thug)                   Post Malone         90
## 5 Sunflower - Spider-Man: Into the Spider-Verse Post Malone         88
## 6 Sunflower - Spider-Man: Into the Spider-Verse Post Malone         87

# ---- Displayed code block 4 ----
ggplot(music, aes(x = popularity, y = artist)) +
  geom_density_ridges() + 
  theme_ridges()

# ---- Displayed code block 5 ----
music_sub <- music %>%
   select(-title, -artist, -album_release, -album_name, -mode)

# ---- Displayed code block 6 ----
lasso_spec <- linear_reg() %>%             
  set_mode("regression") %>% 
  set_engine("glmnet") %>%                 
  set_args(mixture = 1, penalty = tune())  
variable_recipe <- recipe(popularity ~ ., data = music_sub) %>% 
  step_dummy(all_nominal_predictors())
lasso_workflow <- workflow() %>% 
  add_recipe(variable_recipe) %>% 
  add_model(lasso_spec)
set.seed(253)
lasso_models <- lasso_workflow %>% 
  tune_grid(
    grid = grid_regular(penalty(range = c(-5, 1)), levels = 100),  
    resamples = vfold_cv(music_sub, v = 10),   
    metrics = metric_set(mae)
  )

parsimonious_penalty <- lasso_models %>% 
  select_by_one_std_err(metric = "mae", desc(penalty))

final_lasso <- lasso_workflow %>% 
  finalize_workflow(parameters = parsimonious_penalty) %>% 
  fit(data = music_sub)

final_lasso %>% 
  tidy()
## # A tibble: 16 × 3
##    term             estimate penalty
##    <chr>               <dbl>   <dbl>
##  1 (Intercept)      45.3       0.933
##  2 danceability     17.2       0.933
##  3 energy           -5.83      0.933
##  4 loudness          0.0854    0.933
##  5 speechiness       3.95      0.933
##  6 acousticness      0         0.933
##  7 instrumentalness  0         0.933
##  8 liveness          0         0.933
##  9 valence           0         0.933
## 10 tempo             0         0.933
## 11 duration_ms       0         0.933
## 12 genre_latin       0         0.933
## 13 genre_pop        11.5       0.933
## 14 genre_r.b         0         0.933
## 15 genre_rap         0.00935   0.933
## 16 genre_rock        0         0.933

# ---- Displayed code block 7 ----
parsimonious_penalty <- lasso_models %>% 
  select_by_one_std_err(metric = "mae", desc(penalty))
parsimonious_penalty
## # A tibble: 1 × 9
##   penalty .metric .estimator  mean     n std_err .config            .best .bound
##     <dbl> <chr>   <chr>      <dbl> <int>   <dbl> <chr>              <dbl>  <dbl>
## 1   0.933 mae     standard    12.5    10   0.297 Preprocessor1_Mod…  12.1   12.5

# ---- Displayed code block 8 ----
final_lasso <- lasso_workflow %>% 
  finalize_workflow(parameters = parsimonious_penalty) %>% 
  fit(data = music_sub)

final_lasso %>% 
  tidy()
## # A tibble: 16 × 3
##    term             estimate penalty
##    <chr>               <dbl>   <dbl>
##  1 (Intercept)      45.3       0.933
##  2 danceability     17.2       0.933
##  3 energy           -5.83      0.933
##  4 loudness          0.0854    0.933
##  5 speechiness       3.95      0.933
##  6 acousticness      0         0.933
##  7 instrumentalness  0         0.933
##  8 liveness          0         0.933
##  9 valence           0         0.933
## 10 tempo             0         0.933
## 11 duration_ms       0         0.933
## 12 genre_latin       0         0.933
## 13 genre_pop        11.5       0.933
## 14 genre_r.b         0         0.933
## 15 genre_rap         0.00935   0.933
## 16 genre_rock        0         0.933

# ---- Displayed code block 9 ----
set.seed(253)
final_lasso %>% 
  fit_resamples(
    resamples = vfold_cv(music_sub, v = 10),   
    metrics = metric_set(mae)
  ) %>% collect_metrics()
## # A tibble: 1 × 6
##   .metric .estimator  mean     n std_err .config             
##   <chr>   <chr>      <dbl> <int>   <dbl> <chr>               
## 1 mae     standard    12.5    10   0.297 Preprocessor1_Model1

# ---- Displayed code block 10 ----
lasso_spec <- linear_reg() %>%             
  set_mode("regression") %>% 
  set_engine("glmnet") %>%                 
  set_args(mixture = 1, penalty = tune())  
variable_recipe <- recipe(popularity ~ ., data = music_sub) %>% 
  step_dummy(all_nominal_predictors())
lasso_workflow <- workflow() %>% 
  add_recipe(variable_recipe) %>% 
  add_model(lasso_spec)
set.seed(253)
lasso_models <- lasso_workflow %>% 
  tune_grid(
    grid = grid_regular(penalty(range = c(-5, -0.1)), levels = 100),  
    resamples = vfold_cv(music_sub, v = 10),   
    metrics = metric_set(mae,rsq)
  )
autoplot(lasso_models) + 
  scale_x_continuous() + 
  xlab(expression(lambda))

# ---- Displayed code block 11 ----
# Get output for each LASSO model
all_lassos <- final_lasso %>% 
  extract_fit_parsnip() %>%
  pluck("fit")

# Plot coefficient paths as a function of lambda
plot(all_lassos, xvar = "lambda", label = TRUE, col = rainbow(20))

# ---- Displayed code block 12 ----

# Codebook for which variables the numbers correspond to
rownames(all_lassos$beta)
##  [1] "danceability"     "energy"           "loudness"         "speechiness"     
##  [5] "acousticness"     "instrumentalness" "liveness"         "valence"         
##  [9] "tempo"            "duration_ms"      "genre_latin"      "genre_pop"       
## [13] "genre_r.b"        "genre_rap"        "genre_rock"

# ---- Displayed code block 13 ----
music_sub %>% 
  ggplot( aes(x = genre, y = popularity)) +
    geom_boxplot()

# ---- Displayed code block 14 ----
music_sub %>% 
  ggplot( aes(x = danceability, y = popularity)) +
    geom_point()

# ---- Displayed code block 15 ----
music_sub %>% 
  ggplot( aes(x = energy, y = popularity)) +
    geom_point()

# ---- Displayed code block 16 ----
music_sub %>% 
  ggplot( aes(x = loudness, y = popularity)) +
    geom_point()

# ---- Displayed code block 17 ----
music_sub %>% 
  ggplot( aes(x = speechiness, y = popularity)) +
    geom_point()
