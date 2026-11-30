# Code extracted from visible R source blocks in report.html.
# This is not the original Rmd. Hidden chunks and chunk options cannot be recovered.
# It is an archive of displayed code, not a verified standalone script.

# ---- Displayed code block 1 ----
# Load some packages & data
library(tidyverse)
library(fivethirtyeight)
data("candy_rankings")

# ---- Displayed code block 2 ----
candy_rankings <- candy_rankings %>% 
  column_to_rownames("competitorname")

# ---- Displayed code block 3 ----
heatmap(scale(data.matrix(candy_rankings)), Colv = NA)

# ---- Displayed code block 4 ----
library(factoextra)
library(cluster)
hier_model <- hclust(dist(scale(candy_rankings)), method = "complete")
fviz_dend(hier_model, horiz = TRUE, cex = 0.5)

# ---- Displayed code block 5 ----
fviz_dend(hier_model, horiz = TRUE, cex = 0.5,k = 4, k_colors =c("red","blue","orange","green"))

# ---- Displayed code block 6 ----
candy_rankings %>% 
  mutate(hier_cluster_k = as.factor(cutree(hier_model, k = 4))) %>% 
  group_by(hier_cluster_k) %>%
  summarize_all(mean)
## # A tibble: 4 × 13
##   hier_cluster_k chocolate fruity caramel peanutyalmondy nougat crispedricewafer
##   <fct>              <dbl>  <dbl>   <dbl>          <dbl>  <dbl>            <dbl>
## 1 1                  1      0      0.5            0.167    0                1   
## 2 2                  0.95   0      0.2            0.6      0.35             0   
## 3 3                  0.103  0.744  0.0769         0.0256   0                0   
## 4 4                  0.4    0.45   0.2            0        0                0.05
## # ℹ 6 more variables: hard <dbl>, bar <dbl>, pluribus <dbl>,
## #   sugarpercent <dbl>, pricepercent <dbl>, winpercent <dbl>

# ---- Displayed code block 7 ----
fviz_dend(hier_model, horiz = TRUE, cex = 0.5,k = 3, k_colors =c("red","blue","orange"))

# ---- Displayed code block 8 ----
candy_rankings %>% 
  mutate(hier_cluster_k = as.factor(cutree(hier_model, k = 3))) %>% 
  group_by(hier_cluster_k) %>%
  summarize_all(mean)
## # A tibble: 3 × 13
##   hier_cluster_k chocolate fruity caramel peanutyalmondy nougat crispedricewafer
##   <fct>              <dbl>  <dbl>   <dbl>          <dbl>  <dbl>            <dbl>
## 1 1                  1      0       0.5           0.167    0              1     
## 2 2                  0.95   0       0.2           0.6      0.35           0     
## 3 3                  0.203  0.644   0.119         0.0169   0              0.0169
## # ℹ 6 more variables: hard <dbl>, bar <dbl>, pluribus <dbl>,
## #   sugarpercent <dbl>, pricepercent <dbl>, winpercent <dbl>

# ---- Displayed code block 9 ----
hier_model2 <- hclust(dist(scale(candy_rankings)), method = "centroid")
fviz_dend(hier_model2, horiz = TRUE, cex = 0.5)

# ---- Displayed code block 10 ----
hier_model3 <- hclust(dist(scale(candy_rankings)), method = "single")
fviz_dend(hier_model3, horiz = TRUE, cex = 0.5,k = 4, k_colors =c("red","blue","orange","green"))

# ---- Displayed code block 11 ----
K_candy_rankings <- na.omit(candy_rankings)

set.seed(253)
kmeans_model <- kmeans(scale(K_candy_rankings), centers = 2)

# ---- Displayed code block 12 ----
kmeans_model$tot.withinss
## [1] 703.9851

# ---- Displayed code block 13 ----
fviz_nbclust(scale(K_candy_rankings), kmeans, method='silhouette')

# ---- Displayed code block 14 ----
set.seed(253)
kmeans_model <- kmeans(scale(K_candy_rankings), centers = 4)

# ---- Displayed code block 15 ----

cluster_data <- K_candy_rankings %>% 
  mutate(kmeans_cluster_k = kmeans_model$cluster) %>%
  group_by(kmeans_cluster_k) %>%
  summarize_all(mean)
cluster_data
## # A tibble: 4 × 13
##   kmeans_cluster_k chocolate fruity caramel peanutyalmondy nougat
##              <int>     <dbl>  <dbl>   <dbl>          <dbl>  <dbl>
## 1                1    0.966   0      0.310          0.448   0.241
## 2                2    0.269   0.5    0.0769         0.0385  0    
## 3                3    0.0667  0.867  0.0667         0       0    
## 4                4    0.0667  0.8    0.133          0       0    
## # ℹ 7 more variables: crispedricewafer <dbl>, hard <dbl>, bar <dbl>,
## #   pluribus <dbl>, sugarpercent <dbl>, pricepercent <dbl>, winpercent <dbl>

# ---- Displayed code block 16 ----
candy_rankings_PCA <- candy_rankings %>%
  select(-winpercent)
pca_candy <- prcomp(candy_rankings_PCA, scale = TRUE, center = TRUE)

# ---- Displayed code block 17 ----

fviz_pca_ind(pca_candy, repel = TRUE)

# ---- Displayed code block 18 ----
library(tidymodels)
pca_candy %>% 
  tidy(matrix = "eigenvalues") %>% 
  rbind(0) %>% 
  ggplot(aes(y = cumulative, x = PC)) + 
    geom_point(size = 2) + 
    geom_line() + 
    labs(y = "CUMULATIVE % of variance explained")

# ---- Displayed code block 19 ----
# Loadings plot
library(factoextra)
fviz_pca_var(pca_candy, repel = TRUE)

# ---- Displayed code block 20 ----
# Bar plot
library(reshape2)
melt(pca_candy$rotation) %>%
  filter(Var2 == "PC1") %>% 
  ggplot(aes(x = Var1, y = value)) +
    geom_bar(stat = "identity") +
    labs(y = "loadings", x = "original features")

# ---- Displayed code block 21 ----
melt(pca_candy$rotation) %>%
  filter(Var2 == "PC2") %>% 
  ggplot(aes(x = Var1, y = value)) +
    geom_bar(stat = "identity") +
    labs(y = "loadings", x = "original features")

# ---- Displayed code block 22 ----
library(fivethirtyeight)
data("candy_rankings")
candy_final <- candy_rankings %>% 
  select(-competitorname) %>% 
  mutate_if(is.logical, as.factor)

# ---- Displayed code block 23 ----
candy_final$candy_id = 1:nrow(candy_final)

lm_spec <- linear_reg() %>% 
  set_mode("regression") %>% 
  set_engine("lm")

pcr_recipe <- recipe(winpercent ~ ., data = candy_final) %>% 
  update_role(candy_id, new_role = "id") %>%
  step_dummy(all_nominal_predictors()) %>% 
  step_normalize(all_predictors()) %>%
  step_pca(all_predictors(), num_comp = tune())

pcr_workflow <- workflow() %>% 
  add_recipe(pcr_recipe) %>% 
  add_model(lm_spec)

set.seed(253)
pcr_models <- pcr_workflow %>% 
  tune_grid(
    grid = grid_regular(num_comp(range = c(1, 11)), levels = 11),
    resamples = vfold_cv(candy_final, v = 10),
    metrics = metric_set(mae)
  )

# ---- Displayed code block 24 ----
autoplot(pcr_models) + 
  scale_x_continuous() + 
  xlab(expression(num_comp)) 

# ---- Displayed code block 25 ----
# Final model
final_pcr <- pcr_workflow %>% 
  finalize_workflow(parameters = list(num_comp = 1)) %>% 
  fit(data = candy_final)
# Table of coefficients
final_pcr %>% 
  tidy()
## # A tibble: 2 × 5
##   term        estimate std.error statistic  p.value
##   <chr>          <dbl>     <dbl>     <dbl>    <dbl>
## 1 (Intercept)    50.3      1.31      38.5  9.89e-55
## 2 PC1            -4.32     0.664     -6.51 5.28e- 9

# ---- Displayed code block 26 ----
final_pcr %>% 
  fit_resamples(
    resamples = vfold_cv(candy_final,v = 10),
    metrics = metric_set(mae)
  ) %>% collect_metrics()
## # A tibble: 1 × 6
##   .metric .estimator  mean     n std_err .config             
##   <chr>   <chr>      <dbl> <int>   <dbl> <chr>               
## 1 mae     standard    9.92    10   0.682 Preprocessor1_Model1

# ---- Displayed code block 27 ----
library(tidymodels)

# STEP 1: LASSO model specification
lasso_spec <- linear_reg() %>% 
  set_mode("regression") %>% 
  set_engine("glmnet") %>% 
  set_args(mixture = 1, penalty = tune())

# STEP 2: variable recipe
lasso_recipe <- recipe(winpercent ~ ., data = candy_final) %>% 
  step_dummy(all_nominal_predictors())

# STEP 3: workflow
lasso_workflow <- workflow() %>% 
  add_recipe(lasso_recipe) %>% 
  add_model(lasso_spec)
  
# STEP 4: Estimate multiple LASSO models using a range of possible lambda values
set.seed(253)
lasso_models <- lasso_workflow %>% 
  tune_grid(
    grid = grid_regular(penalty(range = c(-5, 1)), levels = 50),
    resamples = vfold_cv(candy_final, v = 10),
    metrics = metric_set(mae)
  )

# ---- Displayed code block 28 ----
parsimonious_penalty <- lasso_models %>% 
  select_by_one_std_err(metric = "mae", desc(penalty))

parsimonious_penalty
## # A tibble: 1 × 9
##   penalty .metric .estimator  mean     n std_err .config            .best .bound
##     <dbl> <chr>   <chr>      <dbl> <int>   <dbl> <chr>              <dbl>  <dbl>
## 1    3.24 mae     standard    9.95    10   0.619 Preprocessor1_Mod…  9.26   10.0

# ---- Displayed code block 29 ----
final_lasso <- lasso_workflow %>% 
  finalize_workflow(parameters = parsimonious_penalty) %>% 
  fit(data = candy_final)
    
final_lasso %>% 
  tidy() %>% 
  filter(estimate != 0)
## # A tibble: 3 × 3
##   term                 estimate penalty
##   <chr>                   <dbl>   <dbl>
## 1 (Intercept)             44.9     3.24
## 2 chocolate_TRUE.         11.9     3.24
## 3 peanutyalmondy_TRUE.     1.29    3.24

# ---- Displayed code block 30 ----
# Calculate the MAE
final_lasso %>% 
  fit_resamples(
    resamples = vfold_cv(candy_final,v = 10),
    metrics = metric_set(mae)
  ) %>% collect_metrics()
## # A tibble: 1 × 6
##   .metric .estimator  mean     n std_err .config             
##   <chr>   <chr>      <dbl> <int>   <dbl> <chr>               
## 1 mae     standard    9.90    10   0.708 Preprocessor1_Model1
