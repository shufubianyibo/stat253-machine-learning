# STAT 253 — Statistical Machine Learning

R/tidymodels coursework and collaborative projects by Han Sun and the teammates credited below. This collection covers regression, classification, cross-validation, regularization, tree ensembles, clustering, and dimensionality reduction.

## Main group projects

### [Flight delay prediction](group-projects/01-flight-delays/)

Arrival-delay modeling for flights departing Minneapolis–Saint Paul, comparing LASSO with GAM/KNN alternatives. The report contains model tuning, feature decisions, residual analysis, and an original contribution statement naming Han and Liz. The original Rmd was recovered directly from the report’s embedded source.

### [Baseball home-run classification](group-projects/02-home-run-classification/)

A collaborative classification study by **Han Sun, Daniel Whitman, and Neel Thakurdas**, comparing logistic/LASSO models with a random forest. It discusses class imbalance, sensitivity and specificity, predictor importance, and modeling limitations. The original team report and embedded Rmd are retained, including the contribution statement.

### [College clustering and principal component analysis](group-projects/03-college-clustering/)

A project by **Han Sun, Evan Burns, and Bowman Wingard** exploring College Scorecard institutions using program mix and earnings. Code and plots cover standardization, PCA scores and loadings, heatmaps, and complete-linkage hierarchical clustering. Some report write-up sections remain placeholders. The HTML is preserved; visible R blocks were extracted because the completed Rmd was not found.

## Homework

| Homework | Focus | Artifacts |
| --- | --- | --- |
| [HW2](homework/hw02/) | Regression workflows and evaluation | Filled HTML report and extracted R code |
| [HW3](homework/hw03/) | Spotify data and regularized regression | Filled HTML report and extracted R code |
| [HW4](homework/hw04/) | ML concepts and workflow interpretation | Answer-containing HTML and displayed example code |
| [HW5](homework/hw05/) | Rain prediction, logistic/LASSO models, CV, ROC/AUC | Filled HTML report and extracted R code |
| [HW6](homework/hw06/) | Trees, random forests, variable importance | Filled HTML report and extracted R code |
| [HW7](homework/hw07/) | Clustering, PCA, PCR, and LASSO | Filled HTML report and extracted R code |

## Reading and running

Download `report.html` and open it locally to see plots and rendered output; GitHub displays HTML as source. The first two group projects include the actual original Rmd recovered from the report's Download Rmd payload. `displayed-code.R` files contain only visible R source blocks, without results; hidden setup chunks and chunk options are unavailable, so these files are not guaranteed to run standalone.

Dependencies vary by analysis and include `tidyverse`, `tidymodels`, `glmnet`, `rpart`, `randomForest`, `factoextra`, and dataset packages. Read the library calls and dataset paths in each source. Flight and baseball CSV inputs were not recovered into this repository; other analyses refer to public course URLs or R datasets. No datasets were fabricated and no model results were recomputed for publication.

## Provenance and collaboration

Recovered on **2026-11-30** from local Downloads files. The user identifies the course term as approximately January–May 2024; retained data URLs refer to the Spring 2024 course. A search of the account's 94 currently accessible GitHub repositories and indexed historical commits did not locate a pre-existing STAT253 project repository. These artifacts were found locally rather than recovered from a course GitHub organization.

Original reports, code, author placeholders, unfinished sections, course scaffolding, and team credits are preserved. This collection does not claim sole authorship or that every report is a final submission. [Originally supplied Rmd files](reference-templates/) are retained separately because several are templates or partial versions. [The recovery manifest](recovery-manifest.json) records original filenames, hashes, and how each source was obtained.
