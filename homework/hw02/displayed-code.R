# Code extracted from visible R source blocks in report.html.
# This is not the original Rmd. Hidden chunks and chunk options cannot be recovered.
# It is an archive of displayed code, not a verified standalone script.

# ---- Displayed code block 1 ----
# Load packages
library(tidyverse)
library(tidymodels)

# Load data
library(rattle)
data(weatherAUS)

# ---- Displayed code block 2 ----
weather_subset <- weatherAUS %>% 
  filter(Location %in% c("Hobart", "Adelaide", "Canberra", "Brisbane", "Melbourne", "Sydney")) %>% 
  mutate(Temp9am = Temp9am*1.8 + 32, Temp3pm = Temp3pm*1.8 + 32) %>% 
  select(Temp3pm, Location, WindSpeed9am, Humidity9am, Pressure9am, 
      Temp9am)

# ---- Displayed code block 3 ----
head(arrange(weather_subset, desc(Temp3pm)),3)
## # A tibble: 3 × 6
##   Temp3pm Location  WindSpeed9am Humidity9am Pressure9am Temp9am
##     <dbl> <chr>            <dbl>       <int>       <dbl>   <dbl>
## 1    117. Adelaide            13          14       1008.    96.4
## 2    114. Melbourne           54          23       1003.    91.6
## 3    112. Sydney              13          62       1003.    84.0

# ---- Displayed code block 4 ----
lm_spec <- linear_reg() %>% 
  set_mode("regression") %>% 
  set_engine("lm")
model_location <- lm_spec %>%
  fit(Temp3pm~Location, data = weather_subset)
model_location %>%
  augment(new_data = weather_subset) %>%
  group_by(Location)%>%
  mae(truth = Temp3pm, estimate = .pred, na.rm = TRUE)
## # A tibble: 6 × 4
##   Location  .metric .estimator .estimate
##   <chr>     <chr>   <chr>          <dbl>
## 1 Adelaide  mae     standard       10.2 
## 2 Brisbane  mae     standard        5.45
## 3 Canberra  mae     standard       10.3 
## 4 Hobart    mae     standard        6.93
## 5 Melbourne mae     standard        8.21
## 6 Sydney    mae     standard        6.27

# ---- Displayed code block 5 ----
ggplot(weather_subset, aes(x = Temp3pm, color = Location)) +
  geom_density()

# ---- Displayed code block 6 ----


weather_subset %>% 
  ggplot( aes(x = Temp3pm, y = Temp9am, color = Humidity9am)) +
    geom_point()+ 
  facet_wrap(~Location)

# ---- Displayed code block 7 ----
lm_spec <- linear_reg() %>% 
  set_mode("regression") %>% 
  set_engine("lm")
weather_model_1 <- lm_spec %>%
  fit(Temp3pm ~ Temp9am + Location + Pressure9am, data = weather_subset)
weather_model_1 %>%
  tidy()
## # A tibble: 8 × 5
##   term               estimate std.error statistic   p.value
##   <chr>                 <dbl>     <dbl>     <dbl>     <dbl>
## 1 (Intercept)       -146.       5.07      -28.8   9.39e-180
## 2 Temp9am              0.951    0.00404   235.    0        
## 3 LocationBrisbane    -2.39     0.124     -19.3   2.47e- 82
## 4 LocationCanberra     3.53     0.123      28.6   2.37e-177
## 5 LocationHobart      -1.29     0.128     -10.1   3.70e- 24
## 6 LocationMelbourne   -0.0935   0.123      -0.759 4.48e-  1
## 7 LocationSydney      -1.12     0.118      -9.43  4.57e- 21
## 8 Pressure9am          0.154    0.00487    31.8   4.20e-217

# ---- Displayed code block 8 ----
weather_model_1 %>% 
  augment(new_data = weather_subset) %>% 
  ggplot(aes(x = .pred, y = .resid)) + 
geom_point() + 
geom_hline(yintercept = 0)

# ---- Displayed code block 9 ----
weather_model_1 %>%
  glance()
## # A tibble: 1 × 12
##   r.squared adj.r.squared sigma statistic p.value    df  logLik     AIC     BIC
##       <dbl>         <dbl> <dbl>     <dbl>   <dbl> <dbl>   <dbl>   <dbl>   <dbl>
## 1     0.757         0.757  5.44    11614.       0     7 -81283. 162584. 162658.
## # ℹ 3 more variables: deviance <dbl>, df.residual <int>, nobs <int>

# ---- Displayed code block 10 ----
weather_model_1 %>%
  augment(new_data = weather_subset) %>%
  mae(truth = Temp3pm, estimate = .pred, na.rm = TRUE)
## # A tibble: 1 × 3
##   .metric .estimator .estimate
##   <chr>   <chr>          <dbl>
## 1 mae     standard        4.24

# ---- Displayed code block 11 ----
weather_subset_2 <- weatherAUS%>%
  select(!Cloud9am)
set.seed(253)
weather_model_1 <- lm_spec %>% 
  fit_resamples(
    Temp3pm ~ Temp9am + Location + Pressure9am, data = weather_subset_2, 
    resamples = vfold_cv(weather_subset_2, v = 10), 
    metrics = metric_set(mae, rsq)
  )
set.seed(253)
weather_model_2 <- lm_spec %>% 
  fit_resamples(
    Temp3pm ~ Temp9am + Location + Pressure9am + WindSpeed9am + Humidity9am, data = weather_subset_2, 
    resamples = vfold_cv(weather_subset_2, v = 10), 
    metrics = metric_set(mae, rsq)
  )

weather_model_1 %>%
  collect_metrics()
## # A tibble: 2 × 6
##   .metric .estimator  mean     n  std_err .config             
##   <chr>   <chr>      <dbl> <int>    <dbl> <chr>               
## 1 mae     standard   2.25     10 0.00505  Preprocessor1_Model1
## 2 rsq     standard   0.812    10 0.000761 Preprocessor1_Model1

weather_model_2 %>%
  collect_metrics()
## # A tibble: 2 × 6
##   .metric .estimator  mean     n  std_err .config             
##   <chr>   <chr>      <dbl> <int>    <dbl> <chr>               
## 1 mae     standard   2.17     10 0.00494  Preprocessor1_Model1
## 2 rsq     standard   0.824    10 0.000715 Preprocessor1_Model1

# ---- Displayed code block 12 ----
melbourne <-read.csv("https://bcheggeseth.github.io/253_spring_2024/data/weather_melbourne.csv")

# ---- Displayed code block 13 ----
melbourne <- read.csv("https://bcheggeseth.github.io/253_spring_2024/data/weather_melbourne.csv")

# ---- Displayed code block 14 ----
temp_model_1 <- lm_spec %>% 
  fit(Humidity3pm ~ Temp9am + Humidity9am, data = melbourne)
temp_model_1 %>%
  tidy()
## # A tibble: 3 × 5
##   term        estimate std.error statistic  p.value
##   <chr>          <dbl>     <dbl>     <dbl>    <dbl>
## 1 (Intercept)   18.5      3.69       5.02  6.28e- 7
## 2 Temp9am        0.108    0.116      0.928 3.54e- 1
## 3 Humidity9am    0.573    0.0366    15.7   2.57e-49
temp_model_1 %>% 
  predict(new_data = data.frame(Temp9am = 15, Humidity9am = 75))
## # A tibble: 1 × 1
##   .pred
##   <dbl>
## 1  63.1

melbourne %>%
  mutate(Temp9amF = 32 + (9/5)*Temp9am)
##           Date  Location MinTemp MaxTemp Rainfall Evaporation Sunshine
## 1   2008-07-02 Melbourne    11.0    14.5      0.6         5.2      4.0
## 2   2008-07-07 Melbourne    11.5    14.3      0.0         3.0      1.0
## 3   2008-07-08 Melbourne     6.9    10.4      5.0         1.2      0.3
## 4   2008-07-09 Melbourne     3.6    14.8      1.2         0.4      6.5
## 5   2008-07-18 Melbourne     9.1    12.4      0.8         1.8      2.1
## 6   2008-07-20 Melbourne     8.3    14.0      0.8         4.6      0.1
## 7   2008-07-21 Melbourne     8.5    13.4     13.8         2.4      4.9
## 8   2008-07-26 Melbourne     4.7    13.3      0.0         2.0      4.0
## 9   2008-07-27 Melbourne     6.6    10.2      8.2         2.0      0.0
## 10  2008-08-08 Melbourne     4.4    14.7      0.4         2.2      8.0
## 11  2008-08-09 Melbourne     5.3    13.4      1.8         2.8      7.6
## 12  2008-08-10 Melbourne     5.6    12.2      4.8         1.6      2.4
## 13  2008-08-12 Melbourne     7.3    13.2      0.6         1.8      4.5
## 14  2008-08-15 Melbourne     9.9    14.2      0.2         2.2      1.4
## 15  2008-08-16 Melbourne     8.5    14.3      2.2         3.6      2.5
## 16  2008-08-21 Melbourne     9.7     9.9      0.0         3.0      0.0
## 17  2008-09-15 Melbourne    12.5    16.8      0.0         8.4      4.9
## 18  2008-09-22 Melbourne    12.9    23.1      0.0        10.6      3.8
## 19  2008-10-03 Melbourne    10.9    26.2      0.0         6.0      5.0
## 20  2008-10-06 Melbourne    10.0    14.3      1.0         4.8      4.4
## 21  2008-10-17 Melbourne    10.7    22.7      0.0         4.2     12.0
## 22  2008-10-21 Melbourne    11.1    17.5      0.0         5.2      5.9
## 23  2008-10-27 Melbourne    17.7    22.0      0.0         9.4      7.5
## 24  2008-11-02 Melbourne    12.5    29.1      0.0         4.4      8.6
## 25  2008-11-03 Melbourne    14.6    18.3      2.8         6.6      0.2
## 26  2008-11-07 Melbourne    12.5    21.5      0.0         6.4      0.0
## 27  2008-11-13 Melbourne    20.7    34.2      0.0        14.2      2.1
## 28  2008-11-19 Melbourne    14.0    21.0      0.4         2.8      0.1
## 29  2008-11-21 Melbourne    10.8    20.6      0.2         4.4      7.1
## 30  2008-11-22 Melbourne     7.9    15.5      5.8         6.4      6.1
## 31  2008-11-28 Melbourne    15.5    20.7      0.4         7.2      1.3
## 32  2008-11-30 Melbourne    10.2    25.2      0.0         3.6      9.7
## 33  2008-12-09 Melbourne    11.5    19.5      0.0         5.6      0.0
## 34  2008-12-12 Melbourne    14.1    22.5      0.0         8.0      0.3
## 35  2008-12-13 Melbourne    15.7    17.1     36.2         4.8      0.0
## 36  2008-12-16 Melbourne    13.0    19.9      0.0         4.0      2.0
## 37  2008-12-17 Melbourne    13.7    21.3      3.4         2.2      1.2
## 38  2008-12-18 Melbourne    14.1    20.3      1.4         3.8      4.3
## 39  2008-12-29 Melbourne    14.8    21.5      0.0         8.6      9.8
## 40  2009-02-24 Melbourne    14.3    21.3      0.0        10.6     12.2
## 41  2009-02-28 Melbourne    16.1    23.2      0.0        12.4      6.3
## 42  2009-03-03 Melbourne    16.8    32.5      0.8         7.6      1.0
## 43  2009-03-04 Melbourne    14.0    19.0      2.4        10.0      4.4
## 44  2009-03-05 Melbourne    12.5    17.6      2.0         4.6      0.2
## 45  2009-03-11 Melbourne    15.8    29.8      0.0         4.6      5.5
## 46  2009-03-12 Melbourne    18.2    25.2      5.4         4.8      2.4
## 47  2009-03-14 Melbourne    18.6    23.3      0.4         6.8      4.1
## 48  2009-03-22 Melbourne    20.4    25.6      0.0        14.8      6.1
## 49  2009-03-24 Melbourne    13.8    21.1      0.0         1.0      3.4
## 50  2009-04-03 Melbourne    21.2    24.7      0.0        10.6      2.1
## 51  2009-04-06 Melbourne     9.2    17.2      0.2         3.4      3.9
## 52  2009-04-07 Melbourne    11.4    18.4      2.2         2.6      2.8
## 53  2009-04-14 Melbourne    12.1    28.8      0.0         6.0     10.5
## 54  2009-04-24 Melbourne    15.1    18.2      0.0         7.4      0.0
## 55  2009-04-25 Melbourne    12.3    19.0      3.4         1.8      3.9
## 56  2009-04-26 Melbourne     9.1    13.6      2.6         5.2      4.2
## 57  2009-04-27 Melbourne     8.4    14.4      1.8         3.0      2.7
## 58  2009-04-28 Melbourne     7.7    14.4      6.6         2.6      5.1
## 59  2009-05-08 Melbourne    12.6    16.9      0.2         1.8      0.1
## 60  2009-05-25 Melbourne    18.0    21.7      0.0         5.4      1.9
## 61  2009-05-28 Melbourne     9.5    16.4      0.6         0.8      1.9
## 62  2009-06-02 Melbourne    10.3    15.1      0.2         0.2      0.0
## 63  2009-06-03 Melbourne    11.7    18.2      1.8         0.6      0.0
## 64  2009-06-07 Melbourne     6.9    14.6      0.6         0.4      1.1
## 65  2009-06-08 Melbourne    10.1    14.3      1.6         2.0      2.7
## 66  2009-06-09 Melbourne     7.1    12.6      3.2         2.4      2.7
## 67  2009-06-10 Melbourne     5.7    12.7      7.0         2.8      3.2
## 68  2009-06-21 Melbourne    10.8    16.1      0.0         1.2      0.0
## 69  2009-06-23 Melbourne     8.6    16.6      0.0         1.8      1.5
## 70  2009-06-30 Melbourne    13.0    19.4      0.0         4.0      4.8
## 71  2009-07-02 Melbourne     9.5    13.5      0.2         2.6      0.2
## 72  2009-07-03 Melbourne     8.1    13.3      7.2         1.0      3.2
## 73  2009-07-10 Melbourne     5.8    15.1      0.0         2.4      0.7
## 74  2009-07-22 Melbourne    12.3    16.8      0.0         4.0      2.8
## 75  2009-07-30 Melbourne    10.2    16.1      0.4         2.2      3.9
## 76  2009-08-02 Melbourne    11.3    16.9      0.4         2.4      3.4
## 77  2009-08-04 Melbourne     8.5    15.0      0.0         3.8      2.5
## 78  2009-08-11 Melbourne     9.5    16.2      0.6         1.2      2.7
## 79  2009-08-16 Melbourne    12.7    17.2      0.0         7.4      5.6
## 80  2009-08-19 Melbourne     9.8    18.6      0.0         2.6      7.8
## 81  2009-08-24 Melbourne    11.1    17.5      0.2         5.6      8.8
## 82  2009-08-25 Melbourne     7.1    14.8      5.6         6.8      7.6
## 83  2009-08-29 Melbourne    12.3    15.5      0.0         6.0      0.5
## 84  2009-08-31 Melbourne     9.1    16.6      0.0         2.8      3.6
## 85  2009-09-03 Melbourne    11.9    21.9      0.0         7.2      8.8
## 86  2009-09-04 Melbourne     9.8    17.3      1.4         5.4      6.5
## 87  2009-09-07 Melbourne     9.6    15.9      0.8         2.8      3.0
## 88  2009-09-17 Melbourne    15.7    18.9      0.0         8.4      0.0
## 89  2009-09-19 Melbourne    12.1    20.9      0.0         4.0      6.8
## 90  2009-09-21 Melbourne     8.7    19.7      0.0         4.0      7.6
## 91  2009-09-24 Melbourne    11.6    20.8      0.4         4.8      5.4
## 92  2009-09-25 Melbourne    12.4    16.2      8.0         4.6      2.1
## 93  2009-09-26 Melbourne     7.8    14.2     11.8         3.0      6.0
## 94  2009-09-27 Melbourne     7.7    12.6      2.0         2.8      3.9
## 95  2009-09-28 Melbourne     8.5    14.7      3.6         3.6      2.9
## 96  2009-10-05 Melbourne    11.1    17.2      0.0         3.2      3.1
## 97  2009-10-13 Melbourne     9.7    19.2      0.8         7.6      4.1
## 98  2009-10-14 Melbourne     9.6    16.4      3.2         5.4      2.8
## 99  2009-10-15 Melbourne    10.8    16.3      1.8         2.2      2.5
## 100 2009-10-16 Melbourne     7.6    18.0      5.4         2.4      2.0
## 101 2009-10-30 Melbourne    16.7    26.5      0.6         6.2      0.2
## 102 2009-10-31 Melbourne    19.3    33.1      4.0         3.0     11.7
## 103 2009-11-20 Melbourne    22.9    38.3      0.0        14.2      1.8
## 104 2009-11-21 Melbourne    18.6    25.9      1.2         6.2      0.0
## 105 2009-11-22 Melbourne    15.2    18.4     45.8         8.6      1.6
## 106 2009-11-25 Melbourne    15.6    25.4      0.0         6.4      8.8
## 107 2009-11-26 Melbourne    17.3    30.0      3.6         6.2      1.5
## 108 2009-11-27 Melbourne    18.8    28.8      5.6         2.8      6.0
## 109 2009-11-28 Melbourne    16.3    22.7      4.8         6.6      6.9
## 110 2009-11-29 Melbourne    12.7    21.8     10.6         6.8      7.1
## 111 2009-12-07 Melbourne    15.3    23.1      0.0         7.0     10.2
## 112 2009-12-08 Melbourne    14.5    17.8      8.2         6.8      1.5
## 113 2009-12-10 Melbourne    15.3    24.4      0.0         7.4      4.6
## 114 2009-12-17 Melbourne    19.7    23.1      0.0        15.2      0.5
## 115 2009-12-24 Melbourne    20.9    25.7      0.0        14.6      0.0
## 116 2009-12-31 Melbourne    20.5    36.7      0.0        15.8     10.1
## 117 2010-01-01 Melbourne    19.2    20.8     10.6        15.4      0.0
## 118 2010-01-17 Melbourne    13.8    21.0      0.0        11.4      9.3
## 119 2010-01-18 Melbourne    10.4    20.6      2.6         7.8      7.0
## 120 2010-01-31 Melbourne    17.1    37.2      0.0        14.8      7.2
## 121 2010-02-04 Melbourne    25.5    30.8      0.0        13.2      0.7
## 122 2010-02-05 Melbourne    17.6    20.9     15.0         2.2      1.6
## 123 2010-02-11 Melbourne    22.2    31.4      0.0         3.4      4.5
## 124 2010-02-13 Melbourne    18.2    21.3      0.0         2.8      0.1
## 125 2010-03-05 Melbourne    20.5    26.7      1.0         7.6      1.5
## 126 2010-03-06 Melbourne    19.8    26.8      1.2         4.0      5.7
## 127 2010-03-07 Melbourne    17.9    27.3     39.2        13.2      3.7
## 128 2010-03-08 Melbourne    16.4    22.5     27.2         7.0      6.4
## 129 2010-03-28 Melbourne    17.8    27.2      0.0         3.8      0.1
## 130 2010-04-06 Melbourne    18.4    25.3      0.0         7.0      0.5
## 131 2010-04-10 Melbourne    15.0    22.6      0.2         1.6      2.6
## 132 2010-04-23 Melbourne    20.8    26.4      0.0         8.0      1.2
## 133 2010-04-28 Melbourne     8.8    18.1      0.8         0.8      4.4
## 134 2010-05-04 Melbourne    11.6    23.5      0.0         7.0      6.8
## 135 2010-05-05 Melbourne     9.1    17.3      4.2         4.0      6.0
## 136 2010-05-07 Melbourne    10.4    19.8      0.0         2.4      0.7
## 137 2010-05-10 Melbourne    14.5    20.6      0.0         4.4      8.2
## 138 2010-05-24 Melbourne     6.2    15.6      0.0         3.0      0.3
## 139 2010-05-25 Melbourne    11.9    15.0      4.2         1.8      0.0
## 140 2010-05-28 Melbourne    10.9    17.0      0.4         2.2      1.1
## 141 2010-06-05 Melbourne     8.2    13.9      0.0         0.2      0.0
## 142 2010-06-06 Melbourne     8.9    15.7     16.8         2.6      4.1
## 143 2010-06-08 Melbourne     9.1    14.3      0.0         2.4      3.2
## 144 2010-06-09 Melbourne     8.2    14.1      2.6         2.8      3.1
## 145 2010-06-11 Melbourne     9.1    14.0      0.6         1.8      2.6
## 146 2010-06-17 Melbourne     7.8    14.3      0.0         1.6      4.8
## 147 2010-06-18 Melbourne     7.3    14.8      4.6         2.6      7.3
## 148 2010-06-20 Melbourne    12.0    14.7      0.6         1.6      1.2
## 149 2010-06-25 Melbourne    12.8    14.7      0.4         3.6      0.1
## 150 2010-06-26 Melbourne     6.7    13.3     11.8         1.6      2.0
## 151 2010-06-29 Melbourne     5.7    10.8      0.0         4.0      0.8
## 152 2010-07-02 Melbourne     8.2    12.4      0.0         0.6      0.7
## 153 2010-07-13 Melbourne     9.7    16.8      0.0         2.4      3.0
## 154 2010-07-14 Melbourne     9.9    12.7      1.2         1.4      3.0
## 155 2010-07-18 Melbourne     7.1    13.6      0.0         2.2      4.0
## 156 2010-07-20 Melbourne     3.2    13.5      0.0         1.2      1.3
## 157 2010-07-22 Melbourne     6.9    12.9      0.0         1.0      0.3
## 158 2010-07-28 Melbourne     5.9    14.9      0.0         2.0      0.1
## 159 2010-07-31 Melbourne    12.0    17.9      0.0         2.2      6.7
## 160 2010-08-01 Melbourne     8.1    13.9      3.4         3.2      4.6
## 161 2010-08-02 Melbourne     8.1    16.5      6.0         5.2      8.0
## 162 2010-08-04 Melbourne     9.5    13.8      0.0         1.2      0.1
## 163 2010-08-05 Melbourne     6.5    14.1      4.8         2.4      4.2
## 164 2010-08-09 Melbourne     6.7    16.9      0.0         2.4      7.2
## 165 2010-08-10 Melbourne     6.4    11.4      1.4         1.4      0.1
## 166 2010-08-11 Melbourne     7.3    11.4      7.2         1.2      0.3
## 167 2010-08-12 Melbourne     8.2    15.0     16.2         3.4      4.1
## 168 2010-08-15 Melbourne    10.8    15.7      0.0         1.4      0.9
## 169 2010-08-16 Melbourne     8.5    12.8      6.0         1.2      6.8
## 170 2010-08-23 Melbourne     6.1    17.1      0.0         3.2      5.8
## 171 2010-08-24 Melbourne     9.1    14.6      1.4         3.6      4.9
## 172 2010-08-31 Melbourne     8.9    14.1      0.0         3.2      0.2
## 173 2010-09-01 Melbourne    11.1    13.3      5.8         1.0      0.0
## 174 2010-09-03 Melbourne     7.3    16.6      0.0         2.4      1.6
## 175 2010-09-04 Melbourne     8.8    19.0      9.6         2.6      1.3
## 176 2010-09-05 Melbourne    10.9    17.1      3.8         2.4      5.8
## 177 2010-09-06 Melbourne     8.4    15.4      1.8         3.0      6.8
## 178 2010-09-09 Melbourne     9.1    18.3      0.0         5.4      5.8
## 179 2010-09-15 Melbourne     9.4    16.5      0.0         3.2      4.6
## 180 2010-09-18 Melbourne    10.1    17.0      0.0         2.2      2.9
## 181 2010-09-27 Melbourne    12.8    17.3      0.2         5.2      1.0
## 182 2010-09-28 Melbourne     8.0    15.2      4.4         6.6      7.2
## 183 2010-10-04 Melbourne    15.5    23.5      0.0         6.8      6.5
## 184 2010-10-06 Melbourne    11.2    23.9      0.0         3.6      5.4
## 185 2010-10-12 Melbourne    18.3    23.4      0.0         8.0      4.2
## 186 2010-10-13 Melbourne    14.3    14.8      9.4         4.0      0.0
## 187 2010-10-14 Melbourne    11.2    21.2      4.0         1.4      5.9
## 188 2010-10-15 Melbourne    12.1    12.7     12.0         5.8      0.0
## 189 2010-10-16 Melbourne     4.7    14.6     22.6         4.6      8.8
## 190 2010-10-18 Melbourne    10.0    18.9      0.0         4.0      6.6
## 191 2010-10-22 Melbourne    12.2    28.9      0.0         6.2     10.0
## 192 2010-10-23 Melbourne    12.8    17.3      6.8         7.4      3.7
## 193 2010-10-26 Melbourne    10.7    22.5      0.0         5.2      6.6
## 194 2010-10-29 Melbourne    13.9    28.4      0.0         7.0      9.6
## 195 2010-10-30 Melbourne    18.8    22.3      2.2         9.0      0.0
## 196 2010-10-31 Melbourne    11.7    17.2     61.4         4.2      0.5
## 197 2010-11-02 Melbourne    10.5    19.0      0.6         4.4      3.2
## 198 2010-11-03 Melbourne    10.3    16.6      4.0         1.6      2.4
## 199 2010-11-12 Melbourne    16.3    31.0      0.0         8.0      2.2
## 200 2010-11-13 Melbourne    15.0    15.8     20.0         6.4      0.0
## 201 2010-11-14 Melbourne    13.1    19.8     15.6         2.8      1.5
## 202 2010-11-18 Melbourne    13.7    17.6      0.0         4.8      2.6
## 203 2010-11-24 Melbourne    21.7    31.5      0.0        11.6      7.4
## 204 2010-11-25 Melbourne    19.6    23.5     23.0        10.0      0.3
## 205 2010-11-26 Melbourne    16.0    25.1      1.8         0.8      4.6
## 206 2010-11-27 Melbourne    17.3    23.8     14.2         5.8      0.0
## 207 2010-12-01 Melbourne    16.5    26.6      0.2         5.4      0.6
## 208 2010-12-02 Melbourne    17.2    27.2      5.0         2.0      5.9
## 209 2010-12-06 Melbourne    18.2    30.9      0.0         5.2      6.1
## 210 2010-12-07 Melbourne    21.5    28.2      2.4         6.0      1.0
## 211 2010-12-08 Melbourne    22.6    25.5      2.8         5.0      0.6
## 212 2010-12-09 Melbourne    16.4    25.0     28.8         5.4      9.7
## 213 2010-12-12 Melbourne    13.2    19.4      0.4         8.2      6.4
## 214 2010-12-17 Melbourne    12.1    23.8      0.0         6.0      7.1
## 215 2010-12-18 Melbourne    12.2    19.0      2.8         4.6      4.3
## 216 2010-12-19 Melbourne    11.3    19.1      2.8         4.2      3.7
## 217 2010-12-21 Melbourne    11.1    18.3      0.0         4.2      6.1
## 218 2011-01-10 Melbourne    18.7    25.0      0.2         4.2      0.0
## 219 2011-01-11 Melbourne    20.1    26.3      7.0         1.0      0.0
## 220 2011-01-12 Melbourne    20.9    27.6     15.4         1.0      2.0
## 221 2011-01-13 Melbourne    22.5    27.8      4.8         3.0      0.0
## 222 2011-01-14 Melbourne    20.5    26.9     28.2         2.8      6.3
## 223 2011-01-23 Melbourne    18.3    29.0      0.0         3.6     11.4
## 224 2011-01-25 Melbourne    14.5    27.7      0.0         5.0      8.6
## 225 2011-02-03 Melbourne    18.6    25.6      0.0         6.0      2.9
## 226 2011-02-06 Melbourne    12.4    20.4       NA         1.8     11.3
## 227 2011-02-07 Melbourne    10.8    21.5     82.2         4.6     12.7
## 228 2011-02-10 Melbourne    14.7    29.5      0.0         4.6      1.3
## 229 2011-02-13 Melbourne    13.4    22.1       NA         4.8      7.4
## 230 2011-02-16 Melbourne    18.8    29.5      0.0         6.6      3.6
## 231 2011-02-20 Melbourne    16.6    22.0       NA         6.8      8.1
## 232 2011-02-25 Melbourne    15.8    23.8       NA         4.8      5.3
## 233 2011-03-09 Melbourne    19.4    23.8      0.2         2.6      0.7
## 234 2011-03-13 Melbourne    20.8    32.5      0.0         6.8      5.7
## 235 2011-03-19 Melbourne    12.8    23.5      0.0         3.6      9.0
## 236 2011-03-24 Melbourne    15.2    19.7      0.0         3.6      0.9
## 237 2011-05-01 Melbourne    13.2    21.0      0.0         4.0      0.4
## 238 2011-05-08 Melbourne     7.8    15.6      0.0         0.8      1.0
## 239 2011-05-10 Melbourne     3.5    14.6      0.0         1.6      3.8
## 240 2011-05-11 Melbourne     6.9    12.2      4.2         2.0      7.0
## 241 2011-05-12 Melbourne     5.6    14.0      6.8         2.0      0.6
## 242 2011-05-13 Melbourne     8.4    15.9     11.0         0.6      2.7
## 243 2011-05-14 Melbourne     7.7    14.9      8.0         0.8      5.4
## 244 2011-05-22 Melbourne    13.8    19.0      0.0         4.4      2.8
## 245 2011-05-23 Melbourne    13.4    18.3      3.4         1.6      2.0
## 246 2011-05-24 Melbourne     9.8    16.6      1.2         0.2      3.2
## 247 2011-05-26 Melbourne     9.6    14.5      0.0         1.8      1.1
## 248 2011-06-05 Melbourne     7.7    16.3       NA         3.0      8.4
## 249 2011-06-07 Melbourne     7.0    10.9      0.0         2.8      2.8
## 250 2011-06-09 Melbourne     6.8    15.8       NA         1.0      3.3
## 251 2011-06-16 Melbourne     4.0    15.7      0.0         1.4      1.9
## 252 2011-06-19 Melbourne    10.4    17.0       NA         1.4      2.2
## 253 2011-06-20 Melbourne    11.0    16.2      2.0         1.8      1.0
## 254 2011-06-21 Melbourne     7.6    12.5      7.2         4.2      6.2
## 255 2011-07-05 Melbourne     9.3    12.7      0.0         3.8      0.9
## 256 2011-07-06 Melbourne     8.9    14.2      1.8         3.8      2.6
## 257 2011-07-11 Melbourne     7.4    13.5       NA         1.8      0.6
## 258 2011-07-13 Melbourne     9.7    13.7      0.4         2.6      1.8
## 259 2011-07-17 Melbourne     4.6    14.1      0.0         1.4      2.5
## 260 2011-07-24 Melbourne     6.7    12.8       NA         0.4      0.4
## 261 2011-07-25 Melbourne     9.1    14.0      4.8         1.2      1.5
## 262 2011-08-07 Melbourne     6.1    14.4       NA         1.2      2.0
## 263 2011-08-09 Melbourne     7.0    12.6      0.2         1.4      0.2
## 264 2011-08-10 Melbourne     8.1    12.6      1.2         0.0      0.0
## 265 2011-08-15 Melbourne     8.6    15.5      0.2         0.8      0.0
## 266 2011-08-17 Melbourne    13.9    15.5      0.0         5.6      0.5
## 267 2011-08-18 Melbourne     8.0    14.1      3.6         1.6      0.2
## 268 2011-09-08 Melbourne     5.4    16.6      0.0         2.8      7.7
## 269 2011-09-09 Melbourne     7.6    15.6      7.8         3.0      6.1
## 270 2011-09-19 Melbourne     9.5    28.3      0.2         3.4      9.7
## 271 2011-09-28 Melbourne    13.7    22.3      0.0         6.4      1.0
## 272 2011-09-29 Melbourne    11.7    16.3     46.8         7.6      1.0
## 273 2011-10-02 Melbourne     9.2    17.6       NA         0.8     10.5
## 274 2011-10-09 Melbourne    12.1    16.1       NA         1.6      6.8
## 275 2011-10-10 Melbourne     7.4    16.1      3.6         3.0      5.6
## 276 2011-10-16 Melbourne    10.5    18.4       NA         5.8     11.9
## 277 2011-10-20 Melbourne    19.7    29.2      0.0        12.6      5.7
## 278 2011-10-23 Melbourne    13.4    30.3       NA         3.2      9.6
## 279 2011-10-24 Melbourne    13.8    18.4      7.2         6.0      0.0
## 280 2011-10-30 Melbourne    10.5    17.4       NA         7.8      1.7
## 281 2011-11-03 Melbourne    11.3    18.1      0.8         1.4      3.9
## 282 2011-11-07 Melbourne    14.6    28.8      0.2         2.8      9.0
## 283 2011-11-09 Melbourne    18.3    29.1      0.4         4.8      6.0
## 284 2011-11-13 Melbourne    15.0    25.3       NA         5.6      0.1
## 285 2011-11-15 Melbourne    12.7    30.1      0.0         4.6     10.7
## 286 2011-11-20 Melbourne    13.1    23.3       NA         2.4     11.9
## 287 2011-11-27 Melbourne    13.0    22.9       NA         1.0      8.2
## 288 2011-11-29 Melbourne    18.4    34.7      0.0         6.8      1.6
## 289 2011-11-30 Melbourne    15.9    19.3      1.8         8.8      3.6
## 290 2011-12-11 Melbourne    14.8    20.5       NA         4.8      4.1
## 291 2011-12-12 Melbourne    12.7    20.9     34.6         5.8      7.0
## 292 2011-12-18 Melbourne    21.9    26.1      0.0         9.6      0.3
## 293 2011-12-27 Melbourne    16.0    22.2       NA         4.6     11.7
## 294 2012-01-03 Melbourne    23.5    29.8      0.0        16.2      5.4
## 295 2012-01-08 Melbourne    19.5    29.8       NA         6.8      6.5
## 296 2012-01-09 Melbourne    14.7    24.6     13.2         8.2     11.1
## 297 2012-01-10 Melbourne    13.8    20.1      1.2         8.6      5.8
## 298 2012-01-11 Melbourne    13.0    19.0      2.8         6.0      9.8
## 299 2012-01-29 Melbourne    20.5    34.9       NA         9.4      9.2
## 300 2012-01-30 Melbourne    22.3    32.5      2.8        10.8      6.9
## 301 2012-02-05 Melbourne    20.7    32.1       NA        13.2      3.9
## 302 2012-02-12 Melbourne    15.6    23.7       NA         3.0      8.2
## 303 2012-02-16 Melbourne    21.9    27.4      0.0        13.4      4.8
## 304 2012-02-26 Melbourne    24.7    33.2       NA        15.2     10.3
## 305 2012-02-27 Melbourne    21.6    25.1     10.0        11.4      0.0
## 306 2012-02-29 Melbourne    16.2    23.3      0.6         2.0      1.5
## 307 2012-03-04 Melbourne    15.0    27.1       NA         0.8      8.5
## 308 2012-03-14 Melbourne    16.8    31.6      0.0         7.4      8.7
## 309 2012-03-15 Melbourne    21.2    27.2      1.8         8.6      2.4
## 310 2012-03-18 Melbourne    13.9    23.2       NA         4.4     11.6
## 311 2012-03-21 Melbourne    17.9    21.1      0.0         8.4      5.1
## 312 2012-04-09 Melbourne    12.2    16.8       NA         3.8      4.9
## 313 2012-04-19 Melbourne    15.3    24.2      0.0         2.0      2.0
## 314 2012-04-22 Melbourne    13.6    23.3       NA         2.4      6.3
## 315 2012-04-23 Melbourne    14.5    19.2      1.4         4.2      6.1
## 316 2012-04-25 Melbourne     9.3    15.9       NA         1.6      0.5
## 317 2012-04-29 Melbourne    11.9    17.9       NA         4.6      7.7
## 318 2012-05-01 Melbourne     8.2    22.6      0.0         2.8      3.5
## 319 2012-05-02 Melbourne    11.8    15.2     19.8         5.0      1.5
## 320 2012-05-03 Melbourne     8.4    13.0      2.8         0.6      0.2
## 321 2012-05-06 Melbourne     9.9    16.2       NA         1.0      3.0
## 322 2012-05-13 Melbourne    10.3    15.0       NA         3.0      3.5
## 323 2012-05-14 Melbourne    10.4    17.4     11.0         2.4      3.6
## 324 2012-05-20 Melbourne     8.5    16.5       NA         0.8      6.8
## 325 2012-05-24 Melbourne    10.9    15.7      0.0         6.0      2.4
## 326 2012-05-27 Melbourne    10.1    15.1       NA         1.8      1.7
## 327 2012-06-03 Melbourne     6.6    14.3       NA         0.6      1.8
## 328 2012-06-04 Melbourne     9.7    14.1      7.0         0.0      0.0
## 329 2012-06-11 Melbourne     4.2    11.6       NA         1.0      9.0
## 330 2012-06-17 Melbourne    10.1    15.3       NA         2.0      3.2
## 331 2012-06-20 Melbourne     4.7    13.6      0.0         2.0      3.2
## 332 2012-06-21 Melbourne     8.7    10.5      8.2         2.8      0.0
## 333 2012-06-24 Melbourne     7.1    16.5       NA         1.4      7.3
## 334 2012-06-25 Melbourne    11.4    15.6      5.2         2.2      3.0
## 335 2012-07-01 Melbourne     6.4    10.5       NA         1.6      0.0
## 336 2012-07-02 Melbourne     7.1    12.4     15.2         2.0      0.9
## 337 2012-07-03 Melbourne     8.9    14.4      1.4         0.4      3.2
## 338 2012-07-10 Melbourne    10.3    14.3      0.4         1.8      0.0
## 339 2012-07-12 Melbourne    11.7    14.0       NA         2.8      0.1
## 340 2012-07-15 Melbourne     7.7    15.5       NA         2.2      7.9
## 341 2012-07-17 Melbourne    11.3    16.6      0.0         2.2      7.6
## 342 2012-07-25 Melbourne     8.1    15.9      0.0         2.0      0.7
## 343 2012-07-26 Melbourne     9.3    13.3      5.0         2.2      7.0
## 344 2012-07-29 Melbourne     7.2    13.2       NA         1.8      4.2
## 345 2012-08-05 Melbourne    10.0    17.2       NA         3.2      6.0
## 346 2012-08-08 Melbourne     9.3    10.8      0.2         5.4      0.1
## 347 2012-08-09 Melbourne     8.1    11.6      3.4         0.8      5.3
## 348 2012-08-12 Melbourne     9.7    15.8       NA         1.2      3.0
## 349 2012-08-14 Melbourne     7.0    14.6      0.0         2.0      0.1
## 350 2012-08-15 Melbourne     5.8    15.4      6.4         2.2      5.0
## 351 2012-08-16 Melbourne     6.8    15.2      1.8         2.0      7.5
## 352 2012-08-19 Melbourne     9.1    13.8       NA         0.0      0.3
## 353 2012-08-23 Melbourne    13.1    17.9      0.0         5.8      7.9
## 354 2012-08-29 Melbourne    11.6    20.9      0.0         5.8      8.2
## 355 2012-08-30 Melbourne     7.9    14.0      1.6         5.0      8.8
## 356 2012-09-06 Melbourne    13.3    19.2      0.0         5.6      8.1
## 357 2012-09-09 Melbourne    10.1    19.0       NA         2.6      7.0
## 358 2012-09-12 Melbourne    11.0    20.9      0.0         4.8      5.4
## 359 2012-09-16 Melbourne     7.6    17.0       NA         2.8      0.7
## 360 2012-09-18 Melbourne     8.7    17.1      0.0         2.4      1.7
## 361 2012-09-23 Melbourne    13.2    20.0       NA         4.8      7.7
## 362 2012-09-28 Melbourne    13.5    16.7      0.6         8.4      1.8
## 363 2012-09-29 Melbourne     6.3    13.5      8.4         3.8      8.0
## 364 2012-10-07 Melbourne     6.8    15.7       NA         2.0      2.3
## 365 2012-10-09 Melbourne     8.3    18.1      0.0         2.0      9.1
## 366 2012-10-10 Melbourne     7.3    15.8      6.4         3.8      6.4
## 367 2012-10-14 Melbourne     8.3    22.5       NA         1.6     11.5
## 368 2012-10-16 Melbourne    12.0    20.6      0.0         4.4      2.8
## 369 2012-10-21 Melbourne    11.2    19.2       NA         4.6      9.8
## 370 2012-10-25 Melbourne    17.9    21.2      0.0         8.2      5.9
## 371 2012-10-28 Melbourne    10.9    18.0       NA         3.2      9.2
## 372 2012-10-31 Melbourne    18.6    30.2      0.0        11.4      3.0
## 373 2012-11-06 Melbourne    20.1    22.9      0.0         6.4      1.6
## 374 2012-11-07 Melbourne    14.8    19.6      1.6         3.2      0.3
## 375 2012-11-11 Melbourne     8.2    27.4      0.0         5.4     12.6
## 376 2012-11-26 Melbourne    13.7    22.2      0.0         5.0      4.5
## 377 2012-11-27 Melbourne    15.2    22.9     17.8         3.8      5.4
## 378 2013-01-28 Melbourne    15.9    24.4       NA         6.0     11.4
## 379 2013-03-17 Melbourne    11.5    19.9       NA         3.8      1.9
## 380 2013-03-18 Melbourne    12.5    21.9     17.4         2.4      4.7
## 381 2013-03-27 Melbourne    19.2    35.6      0.0        11.6      7.7
## 382 2013-03-30 Melbourne    12.0    22.4       NA         2.2      1.9
## 383 2013-04-07 Melbourne    14.1    27.4       NA         6.6      4.3
## 384 2013-04-11 Melbourne    14.6    18.4      0.2         3.0      1.0
## 385 2013-04-14 Melbourne    16.4    22.5       NA         4.0      4.1
## 386 2013-04-18 Melbourne    11.1    18.5      1.0         2.8      1.4
## 387 2013-04-21 Melbourne     6.9    20.7      0.0         3.4      8.5
## 388 2013-04-22 Melbourne    10.9    17.2      1.2         5.4      1.6
## 389 2013-04-25 Melbourne    10.8    21.2       NA         2.8      6.3
## 390 2013-05-01 Melbourne     9.3    16.5      0.0         2.6      3.1
## 391 2013-05-05 Melbourne    11.3    15.1       NA         3.0      0.2
## 392 2013-05-13 Melbourne    14.3    17.0      0.4         5.0      4.5
## 393 2013-05-14 Melbourne     7.8    13.6      2.4         3.8      5.2
## 394 2013-05-15 Melbourne     9.3    16.1      2.2         2.8      3.6
## 395 2013-05-16 Melbourne    10.3    16.0      8.6         2.6      2.1
## 396 2013-05-20 Melbourne    10.7    13.9      0.4         3.4      0.7
## 397 2013-05-29 Melbourne     7.2    18.9      0.0         2.6      2.7
## 398 2013-05-30 Melbourne    12.1    15.7      1.2         2.8      0.0
## 399 2013-06-02 Melbourne    10.3    17.8       NA         1.0      3.6
## 400 2013-06-06 Melbourne    12.5    17.3      0.0         1.8      3.2
## 401 2013-06-12 Melbourne     9.4    13.5      0.4         0.4      0.0
## 402 2013-06-13 Melbourne    10.8    13.0      9.8         1.0      0.0
## 403 2013-06-16 Melbourne     9.3    14.9       NA         0.6      5.9
## 404 2013-06-17 Melbourne     7.2    12.1      2.0         1.4      0.1
## 405 2013-07-01 Melbourne     7.4    18.1      0.0         2.2      0.9
## 406 2013-07-07 Melbourne     6.3    13.6       NA         1.2      4.0
## 407 2013-07-14 Melbourne    10.8    16.1       NA         1.4      0.0
## 408 2013-07-18 Melbourne    12.9    23.3      0.0         1.6      5.5
## 409 2013-07-21 Melbourne     5.7    11.1       NA         1.4      8.4
## 410 2013-07-22 Melbourne     6.4    14.3     20.0         1.4      4.9
## 411 2013-07-28 Melbourne    10.5    18.2       NA         4.4      1.6
## 412 2013-07-29 Melbourne    12.2    19.5      5.0         2.8      9.6
## 413 2013-08-04 Melbourne     8.3    14.1       NA         1.2      5.7
## 414 2013-08-05 Melbourne     9.4    16.1     17.0         2.2      2.7
## 415 2013-08-07 Melbourne     6.9    13.7      0.8         2.2      2.5
## 416 2013-08-08 Melbourne     7.0    15.4     15.8         2.2      7.1
## 417 2013-08-12 Melbourne    10.5    14.7      0.0         2.6      9.2
## 418 2013-08-14 Melbourne    10.7    14.4      0.0         4.0      2.6
## 419 2013-08-22 Melbourne     9.4    15.4      0.0         2.8      3.8
## 420 2013-08-29 Melbourne    13.9    23.1      0.0         4.0      3.4
## 421 2013-09-05 Melbourne    19.7    19.8      0.0         8.2      0.0
## 422 2013-09-11 Melbourne    11.2    17.9      0.2         3.4      6.4
## 423 2013-09-12 Melbourne     8.5    16.0      2.4         3.8      8.4
## 424 2013-09-15 Melbourne    10.4    21.8       NA         1.6      8.3
## 425 2013-09-16 Melbourne    13.0    16.7      3.2         5.6      0.8
## 426 2013-09-18 Melbourne    13.1    20.1      0.0         1.0      2.9
## 427 2013-09-19 Melbourne    10.2    17.3     10.4         4.4      2.0
## 428 2013-09-22 Melbourne    11.2    21.2       NA         4.4      8.9
## 429 2013-09-25 Melbourne    16.5    24.8       NA         6.4     10.1
## 430 2013-09-26 Melbourne    11.6    16.2     33.6         8.4      8.3
## 431 2013-09-29 Melbourne     7.6    21.4       NA         4.2      9.3
## 432 2013-09-30 Melbourne    14.3    23.7      2.4         8.4      0.6
## 433 2013-10-02 Melbourne     9.8    17.1      0.2         5.6      4.7
## 434 2013-10-06 Melbourne    13.5    17.9       NA         3.8      3.2
## 435 2013-10-10 Melbourne    16.4    16.6      0.0        10.2      0.9
## 436 2013-10-13 Melbourne    12.3    17.4       NA         8.4      2.9
## 437 2013-10-14 Melbourne     7.6    15.0      5.4         2.6      8.1
## 438 2013-10-16 Melbourne    12.9    27.4      0.0         6.6      5.3
## 439 2013-10-22 Melbourne    12.3    17.2      0.4         1.2      0.0
## 440 2013-10-23 Melbourne    12.9    16.1     16.0         2.4      3.2
## 441 2013-10-27 Melbourne     9.9    18.2       NA         2.8      3.6
## 442 2013-10-28 Melbourne    11.3    18.2      1.8         3.8      3.6
## 443 2013-11-03 Melbourne    13.3    17.7       NA         6.8      9.0
## 444 2013-11-10 Melbourne     9.7    18.1       NA         3.4      6.9
## 445 2013-11-12 Melbourne    12.4    15.9      1.0         3.8      0.3
## 446 2013-11-13 Melbourne    10.0    14.7     20.0         3.6      0.0
## 447 2013-11-24 Melbourne    11.7    19.6       NA         4.4      4.8
## 448 2013-11-28 Melbourne    21.8    24.2      0.0        13.0      0.0
## 449 2013-12-03 Melbourne    16.9    24.9      0.0        12.0      7.1
## 450 2013-12-04 Melbourne    17.2    21.0      9.0         5.6      1.7
## 451 2013-12-08 Melbourne    16.3    27.8       NA         7.8      2.6
## 452 2013-12-10 Melbourne    12.5    21.0       NA         4.2      8.9
## 453 2013-12-11 Melbourne    13.7    21.1     13.4         5.8      7.3
## 454 2013-12-22 Melbourne    16.6    28.4      0.0         1.6      0.0
## 455 2013-12-23 Melbourne    14.6    18.2      2.6         3.4      0.5
## 456 2014-01-01 Melbourne    16.2    26.3      0.0        10.6      0.0
## 457 2014-01-05 Melbourne    10.9    26.7       NA         5.8     12.0
## 458 2014-01-16 Melbourne    27.0    43.9      0.0        13.0      9.1
## 459 2014-01-23 Melbourne    13.6    30.4      0.0         7.4     12.5
## 460 2014-01-28 Melbourne    24.5    42.0       NA        20.0     12.9
## 461 2014-02-16 Melbourne    17.1    24.1       NA         2.6      6.4
## 462 2014-02-19 Melbourne    17.5    25.4      0.0         7.2      9.3
## 463 2014-03-11 Melbourne    19.3    31.2      0.0         9.4      0.4
## 464 2014-03-16 Melbourne    13.7    20.5       NA         8.2      6.8
## 465 2014-03-23 Melbourne    13.9    19.3       NA         4.0      0.2
## 466 2014-03-26 Melbourne    14.1    27.0      0.0         3.8      7.1
## 467 2014-03-27 Melbourne    17.1    25.4      4.4         4.8      3.0
## 468 2014-04-08 Melbourne    16.6    22.0       NA         5.4      0.0
## 469 2014-04-09 Melbourne    16.7    18.0     14.8         1.8      0.0
## 470 2014-04-10 Melbourne    16.5    19.3     18.6         0.6      0.0
## 471 2014-04-21 Melbourne    12.5    18.5       NA         4.4      3.4
## 472 2014-04-22 Melbourne    13.3    16.8      8.4         8.8      0.9
## 473 2014-04-29 Melbourne    13.9    20.0      0.0         6.0      0.9
## 474 2014-05-04 Melbourne     8.7    14.2       NA         2.6      2.3
## 475 2014-05-06 Melbourne    10.7    16.5      1.0         1.6      2.3
## 476 2014-05-11 Melbourne     9.7    20.0       NA         0.4      6.9
## 477 2014-05-20 Melbourne    14.2    21.8      0.0         4.2      2.9
## 478 2014-05-22 Melbourne    12.5    21.1      0.0         4.0      2.2
## 479 2014-05-27 Melbourne    15.8    20.1      0.0         2.8      2.2
## 480 2014-06-01 Melbourne    11.4    15.1       NA         0.2      0.0
## 481 2014-06-02 Melbourne    11.5    17.4      7.8         1.2      1.0
## 482 2014-06-03 Melbourne    12.6    16.6      3.2         1.0      0.2
## 483 2014-06-04 Melbourne    10.8    18.6      3.0         1.2      5.2
## 484 2014-06-12 Melbourne     9.2    16.3      0.0         2.2      0.0
## 485 2014-06-15 Melbourne     9.9    16.4       NA         1.8      5.5
## 486 2014-06-16 Melbourne    10.4    17.0      2.4         1.0      4.6
## 487 2014-06-23 Melbourne     8.5    14.7      0.0         4.0      3.5
## 488 2014-06-24 Melbourne     7.1    14.5      4.6         1.0      4.6
## 489 2014-06-29 Melbourne     8.8    11.3       NA         2.4      1.0
## 490 2014-07-09 Melbourne     9.3    11.2      0.2         4.4      1.3
## 491 2014-07-13 Melbourne     5.2    15.0       NA         1.6      5.3
## 492 2014-07-15 Melbourne     8.3    13.1      0.0         1.6      0.4
## 493 2014-07-17 Melbourne     8.8    12.3      0.0         2.8      8.1
## 494 2014-07-27 Melbourne     7.0    17.0       NA         1.4      6.2
## 495 2014-07-31 Melbourne    13.7    19.9      0.0         4.8      7.3
## 496 2014-08-04 Melbourne     1.8    15.3       NA         3.2     10.0
## 497 2014-08-07 Melbourne    10.7    14.0      0.8         2.0      0.3
## 498 2014-08-10 Melbourne     9.4    14.0       NA         2.2      4.5
## 499 2014-08-18 Melbourne     9.9    13.6      0.0         2.0      0.0
## 500 2014-08-24 Melbourne    11.0    16.3       NA         3.6      3.5
## 501 2014-09-01 Melbourne    15.0    15.4      0.0         8.2      0.0
## 502 2014-09-09 Melbourne    15.6    20.4      0.0        10.0      5.1
## 503 2014-09-10 Melbourne    11.4    19.7      2.0         4.0      8.1
## 504 2014-09-16 Melbourne    11.2    15.0      0.0         1.6      0.4
## 505 2014-09-18 Melbourne     7.7    14.0      0.4         2.8      3.6
## 506 2014-09-24 Melbourne    15.2    23.7      0.0         8.4      2.3
## 507 2014-09-30 Melbourne    14.2    24.2      0.0         6.2      7.8
## 508 2014-10-06 Melbourne     9.3    25.3      0.0         4.2      0.2
## 509 2014-10-12 Melbourne    10.3    30.0      0.0         4.8     11.6
## 510 2014-10-13 Melbourne    10.2    16.7      5.4         8.0      5.2
## 511 2014-10-16 Melbourne    10.8    17.2      0.0         3.6      3.9
## 512 2014-10-26 Melbourne    13.9    24.6      0.0         4.8      7.2
## 513 2014-10-27 Melbourne    13.8    20.0     25.6         9.4      7.7
## 514 2014-11-06 Melbourne    11.0    23.9       NA         6.2     10.9
## 515 2014-11-16 Melbourne    10.9    19.3       NA         5.8      6.8
## 516 2014-11-23 Melbourne    17.0    25.5       NA         8.0      8.3
## 517 2014-11-25 Melbourne    11.0    22.3       NA         2.6     12.5
## 518 2014-12-03 Melbourne    16.5    23.9      0.0         7.0      1.4
## 519 2014-12-07 Melbourne    13.8    17.9       NA         6.0      0.1
## 520 2014-12-18 Melbourne    12.1    24.6      0.0         7.2      7.0
## 521 2014-12-22 Melbourne    17.9    25.2       NA         8.8      4.0
## 522 2014-12-25 Melbourne    14.4    24.1      0.0         7.0     13.1
## 523 2015-01-03 Melbourne    20.8    38.4      0.0        23.8      8.6
## 524 2017-03-15 Melbourne    20.8    33.2      0.0        10.2     11.3
## 525 2017-03-20 Melbourne    19.3    28.0      0.0         7.8      4.8
## 526 2017-03-21 Melbourne    19.9    26.1      4.4         3.4      2.3
## 527 2017-03-27 Melbourne    19.3    31.9      0.0         6.0      6.1
## 528 2017-03-29 Melbourne    13.9    27.2      0.2         5.2      9.4
## 529 2017-03-30 Melbourne    10.2    17.9      3.4         6.4      8.0
## 530 2017-04-08 Melbourne    18.6    28.1      0.0         9.4      7.1
## 531 2017-04-09 Melbourne    11.7    15.2     10.6         7.8      0.5
## 532 2017-04-10 Melbourne     9.0    17.0     25.4         2.8      0.0
## 533 2017-04-20 Melbourne    14.6    26.5      0.0         7.4      5.1
## 534 2017-04-21 Melbourne    16.5    20.9      9.4         4.0      0.1
## 535 2017-04-24 Melbourne    15.9    24.7      0.0         2.8      4.9
## 536 2017-04-25 Melbourne    16.2    17.7     21.6         3.4      3.6
## 537 2017-04-26 Melbourne    10.1    14.5     20.0         4.2      5.3
## 538 2017-05-01 Melbourne    13.6    20.4      0.0         3.4      1.9
## 539 2017-05-06 Melbourne     9.6    20.0      0.2         2.6      3.9
## 540 2017-05-07 Melbourne     8.9    14.8      1.4         3.0      5.7
## 541 2017-05-08 Melbourne    10.1    15.8      1.8         2.4      2.3
## 542 2017-05-27 Melbourne    11.9    17.8      0.0         1.4      4.1
## 543 2017-05-28 Melbourne    10.2    15.3      6.8         4.2      4.7
## 544 2017-05-29 Melbourne     7.7    14.8      1.4         1.6      6.8
## 545 2017-05-30 Melbourne     9.3    13.1      2.2         2.6      4.6
## 546 2017-06-05 Melbourne     5.6    17.5      0.0         1.4      2.7
## 547 2017-06-08 Melbourne     3.6    15.0      0.0         1.0      7.3
## 548 2017-06-23 Melbourne     7.4    14.9      0.0         1.6      6.0
## 549 2017-06-25 Melbourne     8.6    14.3      0.0         2.8      3.8
## 550 2017-06-29 Melbourne     9.2    13.7      0.0         1.2      0.9
## 551 2017-07-03 Melbourne     3.8    13.9      0.0         3.8      3.4
## 552 2017-07-13 Melbourne     4.8    13.3      0.0         3.2      3.3
## 553 2017-07-18 Melbourne     9.7    14.5      0.2         3.2      3.7
## 554 2017-07-20 Melbourne     7.9    10.7      0.6         1.8      3.8
## 555 2017-07-23 Melbourne     8.4    14.1      0.0         3.4      2.7
## 556 2017-07-25 Melbourne     9.8    17.2      0.0         2.2      8.3
## 557 2017-07-26 Melbourne    10.9    15.0      2.4         1.8      5.6
## 558 2017-07-27 Melbourne     4.4    14.2      2.0         2.0      2.9
## 559 2017-08-03 Melbourne     3.1     9.0      0.0         1.6      0.0
## 560 2017-08-06 Melbourne     9.0    13.0      0.0         4.0      4.7
## 561 2017-08-07 Melbourne     7.7    12.3      4.2         2.2      4.0
## 562 2017-08-11 Melbourne    10.3    16.4      0.0         5.4      6.6
## 563 2017-08-12 Melbourne    10.3    17.9      2.8         4.0      5.3
## 564 2017-08-16 Melbourne    12.1    18.1      0.8         2.2     10.0
## 565 2017-08-17 Melbourne     9.3    15.6      1.8         6.6      4.4
## 566 2017-08-18 Melbourne     8.0    12.2      2.8         4.0      5.3
## 567 2017-08-19 Melbourne     5.9    11.8      7.2         2.6      6.1
## 568 2017-08-21 Melbourne     6.8    12.7      0.6         1.6      2.7
## 569 2017-08-23 Melbourne     8.3    18.1      0.0         3.4      5.1
## 570 2017-08-26 Melbourne     9.9    15.3      0.0         2.4      2.9
## 571 2017-09-05 Melbourne     6.5    13.3      0.2         4.6      5.7
## 572 2017-09-07 Melbourne     7.9    15.2      0.8         1.8      6.3
## 573 2017-09-08 Melbourne     8.0    13.5      3.2         2.6      7.9
## 574 2017-09-12 Melbourne    12.2    19.9      0.2         3.6      1.6
## 575 2017-09-13 Melbourne    13.3    16.4      2.0         2.4      5.2
## 576 2017-09-15 Melbourne     9.6    16.7      0.0         1.8      2.4
## 577 2017-09-24 Melbourne    12.9    19.9      0.4        10.6     10.0
## 578 2017-10-05 Melbourne    11.7    19.4      0.0         7.6      3.5
## 579 2017-10-08 Melbourne    11.1    25.3      0.0         9.4      8.8
## 580 2017-10-11 Melbourne     9.8    25.6      0.0         7.2      1.1
## 581 2017-10-19 Melbourne    21.7    25.6      0.0        12.0      1.7
## 582 2017-10-24 Melbourne    12.1    20.5      0.2         6.2      4.4
## 583 2017-10-29 Melbourne    11.5    28.6      0.0         6.0     12.1
## 584 2017-10-30 Melbourne     8.8    17.0      4.4        13.8      5.9
## 585 2017-11-01 Melbourne    11.9    18.0      0.4         3.8      0.5
## 586 2017-11-02 Melbourne    11.3    17.4      1.4         3.0      1.3
## 587 2017-11-06 Melbourne    10.9    16.1      0.0         6.2      6.7
## 588 2017-11-15 Melbourne    21.5    31.4      0.0        18.4      4.3
## 589 2017-11-16 Melbourne    18.1    21.3      3.6         9.4      0.2
## 590 2017-11-18 Melbourne    16.1    28.1      0.0         7.6      8.6
## 591 2017-11-25 Melbourne    19.3    32.5      0.4         6.6      4.3
## 592 2017-11-26 Melbourne    19.4    28.3      3.4         6.6      5.1
## 593 2017-11-30 Melbourne    22.5    34.9      0.0        14.6      9.3
## 594 2017-12-01 Melbourne    21.5    23.5      1.8        11.4      0.0
## 595 2017-12-02 Melbourne    14.7    16.4     20.6         3.0      0.0
## 596 2017-12-03 Melbourne    11.5    17.1     43.8         4.8      2.4
## 597 2017-12-04 Melbourne    12.4    17.5      5.4         5.0      0.5
## 598 2017-12-07 Melbourne    11.6    21.9      0.0         4.4      7.0
## 599 2017-12-19 Melbourne    19.7    37.4      0.0        10.6      4.4
## 600 2017-12-29 Melbourne    18.6    24.4      0.2         5.8      1.0
## 601 2018-01-12 Melbourne    20.4    30.0      1.0        14.0      0.0
## 602 2018-01-13 Melbourne    16.0    20.9      7.0         4.2      5.1
## 603 2018-01-26 Melbourne    19.4    28.4      0.0         7.0      5.5
## 604 2018-01-29 Melbourne    27.8    33.5      0.0        20.6      1.1
## 605 2018-03-12 Melbourne    16.7    20.9      0.0         7.0      3.3
## 606 2018-03-24 Melbourne    20.2    24.2      0.0        11.6      2.0
## 607 2018-03-25 Melbourne    17.8    25.4     13.0         5.8      7.8
## 608 2018-03-26 Melbourne    10.7    18.5      5.2         8.2      8.8
## 609 2018-04-14 Melbourne    13.5    16.1      0.0        10.8      2.1
## 610 2018-04-15 Melbourne     9.7    19.1     12.2         2.4      0.1
## 611 2018-05-03 Melbourne    14.5    24.4      0.0         7.6      2.9
## 612 2018-05-04 Melbourne    11.5    17.2      6.2         6.8      3.8
## 613 2018-05-09 Melbourne     8.0    18.4      0.0         3.4      4.0
## 614 2018-05-10 Melbourne     9.0    12.8      8.0         5.8      6.3
## 615 2018-05-11 Melbourne     7.4    15.1     18.6        27.4      0.0
## 616 2018-05-12 Melbourne    11.0    16.9      8.4         4.4      5.5
## 617 2018-05-15 Melbourne     8.9    14.6      0.0         1.6      0.4
## 618 2018-05-18 Melbourne    12.3    17.7      0.2         2.2      5.5
## 619 2018-05-20 Melbourne    11.8    16.2      0.0         1.4      0.0
## 620 2018-05-22 Melbourne    13.0    17.0      0.0         1.8      0.0
## 621 2018-05-30 Melbourne     7.7    15.1      0.0         3.4      6.3
## 622 2018-06-04 Melbourne     4.5    14.4      0.0         0.4      8.6
## 623 2018-06-08 Melbourne    12.4    13.6      0.6         4.8      0.0
## 624 2018-06-13 Melbourne     9.5    14.1      0.0         2.4      2.8
## 625 2018-06-14 Melbourne     8.6    14.5      5.6         3.6      5.9
## 626 2018-06-15 Melbourne     9.6    14.0      4.6         3.6      3.1
## 627 2018-06-16 Melbourne     6.9    13.1      2.2         2.4      6.0
## 628 2018-06-17 Melbourne     8.0    13.1     15.6         4.8      0.0
## 629 2018-07-06 Melbourne    12.5    15.2      0.0          NA      6.7
## 630 2018-07-08 Melbourne     9.3    13.9      0.8          NA      3.6
## 631 2018-07-17 Melbourne     9.1    17.5      0.0         5.2      7.6
## 632 2018-07-19 Melbourne     8.7    17.6      0.0         6.6      6.4
## 633 2018-07-24 Melbourne     8.6    15.6      0.6         2.2      5.6
## 634 2018-07-28 Melbourne     8.4    18.6      0.0         4.4      2.9
## 635 2018-07-31 Melbourne     8.3    16.2      0.0         3.2      8.0
## 636 2018-08-03 Melbourne     7.8    18.4      0.0         6.2      2.9
## 637 2018-08-08 Melbourne     9.6    16.0      1.0         4.6      3.6
## 638 2018-08-10 Melbourne     9.4    20.0      0.0         4.0      9.3
## 639 2018-08-11 Melbourne     8.1    14.7     10.4         7.8      2.9
## 640 2018-08-17 Melbourne     7.7    15.9      0.0         3.4      7.9
## 641 2018-08-18 Melbourne     8.9    13.8      2.2         4.0      7.3
## 642 2018-08-19 Melbourne     6.7    11.9      9.2         4.2      4.8
## 643 2018-08-20 Melbourne     5.5    12.4      2.0         1.8      0.5
## 644 2018-08-26 Melbourne     4.9    14.7      0.0         2.0      8.8
## 645 2018-08-30 Melbourne     4.8    16.7      0.0         4.0      0.0
## 646 2018-08-31 Melbourne     8.9    16.0      1.6         3.2      1.2
## 647 2018-09-01 Melbourne    10.5    13.4      2.2         2.0      4.4
## 648 2018-09-06 Melbourne    13.8    20.6      0.0         6.4      5.9
## 649 2018-09-15 Melbourne    10.2    13.7      0.2         8.2      4.8
## 650 2018-09-18 Melbourne    11.0    20.3      0.0        10.4      6.3
## 651 2018-09-28 Melbourne    10.7    15.2      0.0         5.6      2.9
## 652 2018-10-16 Melbourne    20.0    23.1      0.2        12.4      0.2
## 653 2018-10-17 Melbourne    16.1    22.6      5.2         3.4      6.2
## 654 2018-10-19 Melbourne    12.8    27.4      0.0         3.6      9.0
## 655 2018-10-20 Melbourne    11.7    16.1      5.0         9.8      3.0
## 656 2018-11-04 Melbourne     9.2    20.9      0.0         7.8      6.8
## 657 2018-11-05 Melbourne    14.5    28.6      2.8         5.0      6.0
## 658 2018-11-06 Melbourne    16.3    21.4      4.4         4.8      2.2
## 659 2018-11-07 Melbourne    11.1    17.2     35.8         7.2      9.8
## 660 2018-11-13 Melbourne    16.9    30.5      0.0        11.8      2.6
## 661 2018-11-20 Melbourne    22.5    27.6      0.0        14.4      0.2
## 662 2018-11-21 Melbourne    12.3    23.2     24.2         7.4     11.0
## 663 2018-11-22 Melbourne     9.7    16.4      6.2         7.2      7.0
## 664 2018-11-23 Melbourne    11.0    14.5      6.0         4.6      0.0
## 665 2018-12-01 Melbourne    10.3    31.7      0.0         7.0     12.5
## 666 2018-12-08 Melbourne    22.7    30.3      0.0        14.0      1.0
## 667 2018-12-12 Melbourne    16.0    33.6      0.0         7.4      9.8
## 668 2018-12-13 Melbourne    16.9    21.1     16.2        14.2      0.4
## 669 2018-12-14 Melbourne    16.4    22.7     16.6         4.4      3.7
## 670 2018-12-15 Melbourne    17.2    24.8     41.2         3.0      4.7
## 671 2018-12-16 Melbourne    15.8    23.5      3.8         3.8      3.0
## 672 2018-12-21 Melbourne    15.4    20.9      1.0         4.8      2.8
## 673 2018-12-28 Melbourne    21.9    36.4      0.0          NA      6.5
## 674 2019-01-05 Melbourne    17.4    21.2      0.4        15.4      5.8
## 675 2019-01-18 Melbourne    22.3    28.7      0.2         7.8      2.0
## 676 2019-01-30 Melbourne    18.0    38.1      0.0        12.0      9.0
## 677 2019-02-06 Melbourne    18.5    34.7      0.0         2.0      8.7
## 678 2019-02-09 Melbourne    14.6    19.7      0.0         6.8      7.6
## 679 2019-02-12 Melbourne    18.4    21.5      0.0        10.6      6.5
## 680 2019-03-05 Melbourne    18.0    24.3      0.0         6.0      8.6
## 681 2019-03-06 Melbourne    13.2    17.2      1.6         6.4      9.5
## 682 2019-03-22 Melbourne    18.7    28.6      0.0         2.8      6.4
## 683 2019-03-23 Melbourne    19.9    31.3      1.8         6.6      5.8
## 684 2019-03-29 Melbourne    14.6    28.5      0.0        13.4      2.9
## 685 2019-03-30 Melbourne     9.1    15.6      1.8         9.0      2.8
## 686 2019-04-08 Melbourne    12.5    23.1      0.0         6.5      5.7
## 687 2019-04-09 Melbourne    11.1    16.3      1.6         6.0      7.8
## 688 2019-04-25 Melbourne    10.2    21.5      0.0         1.2      9.8
## 689 2019-05-01 Melbourne    15.6    22.8      0.0         8.0      4.2
## 690 2019-05-04 Melbourne    13.0    16.4      0.2         4.6      4.3
## 691 2019-05-07 Melbourne     7.4    18.7      0.0         2.4      9.7
## 692 2019-05-09 Melbourne     9.7    16.2      0.6         3.6      1.4
## 693 2019-05-10 Melbourne    10.2    14.2      7.2         3.8      0.3
## 694 2019-05-24 Melbourne    13.8    20.2      0.0         8.0      2.0
## 695 2019-05-25 Melbourne    13.7    19.8      1.6         4.0      6.8
## 696 2019-05-26 Melbourne     9.5    15.1      6.6         4.6      6.5
## 697 2019-05-28 Melbourne     8.2    15.7      0.2         2.2      0.2
## 698 2019-05-29 Melbourne     8.7    10.6      1.2         3.8      6.8
## 699 2019-05-30 Melbourne     6.7    13.3      5.8         1.8      4.7
## 700 2019-05-31 Melbourne     8.5    14.3      1.4         2.4      1.1
## 701 2019-06-02 Melbourne    11.0    14.5      0.0         1.0      2.3
## 702 2019-06-03 Melbourne     8.2    12.0     15.4         2.4      0.0
## 703 2019-06-09 Melbourne     7.8    18.0      0.0         2.6      6.2
## 704 2019-06-12 Melbourne    11.9    16.5      0.6         3.8      0.0
## 705 2019-06-13 Melbourne     8.8    17.4      2.6         1.4      8.0
## 706 2019-06-14 Melbourne    10.0    17.3      2.2         2.4      5.4
## 707 2019-06-16 Melbourne     8.6    16.7      0.0         0.8      5.4
## 708 2019-06-19 Melbourne     6.6    11.9      0.8         1.0      3.1
## 709 2019-06-20 Melbourne     6.4    11.3      1.6         0.4      0.0
## 710 2019-06-22 Melbourne     6.8    11.8      0.4         1.4      2.3
## 711 2019-06-29 Melbourne    13.0    17.6      0.8         4.2      1.1
## 712 2019-07-07 Melbourne     9.0    18.2      0.2         2.0      0.5
## 713 2019-07-10 Melbourne     9.5    15.4      0.2         2.0      5.6
## 714 2019-07-11 Melbourne     7.8    14.3      6.4         5.2      1.7
## 715 2019-07-12 Melbourne    10.1    15.7      2.4         2.8      3.1
## 716 2019-07-14 Melbourne     7.1    13.1      0.8         1.4      0.7
## 717 2019-07-15 Melbourne     8.9    14.3      4.4         2.4      3.0
## 718 2019-07-18 Melbourne     9.0    14.3      0.4         1.2      5.4
## 719 2019-07-22 Melbourne     7.9    15.6      0.0         1.2      9.5
## 720 2019-07-23 Melbourne     9.9    15.2      1.6         5.0      4.2
## 721 2019-07-26 Melbourne    11.0    14.0      0.0         2.0      0.0
## 722 2019-08-07 Melbourne     9.3    14.1      0.0         4.2      1.9
## 723 2019-08-08 Melbourne     6.7    13.9     10.8         2.6      5.7
## 724 2019-08-09 Melbourne     7.8    10.1      2.0         3.8      2.1
## 725 2019-08-10 Melbourne     5.2    12.5      4.2         1.2      4.4
## 726 2019-08-11 Melbourne     4.8    12.9      6.0         2.8      5.5
## 727 2019-08-16 Melbourne    10.6    16.9      0.0         4.0      3.6
## 728 2019-08-18 Melbourne     8.8    19.4      0.0         3.6      6.0
## 729 2019-08-21 Melbourne    11.5    16.6      0.2         3.0      7.2
## 730 2019-08-24 Melbourne     7.9    18.0      0.0         5.6      8.0
## 731 2019-08-28 Melbourne     8.3    13.4      0.0         2.2      0.0
## 732 2019-09-01 Melbourne    11.1    19.6      0.0         6.4      3.7
## 733 2019-09-04 Melbourne     8.2    18.7      0.0         3.4      8.8
## 734 2019-09-05 Melbourne     8.7    21.2      3.4         3.0      8.7
## 735 2019-09-08 Melbourne     8.2    15.1      0.6         2.6      3.5
## 736 2019-09-09 Melbourne     6.8    12.8      5.6         4.0      6.1
## 737 2019-09-14 Melbourne     9.3    20.0      0.0         2.6     10.8
## 738 2019-09-15 Melbourne    12.4    21.8      1.6         5.6      0.1
## 739 2019-09-21 Melbourne    14.5    19.4      0.0         7.2      3.7
## 740 2019-09-22 Melbourne     7.9    15.5      4.6         3.0      7.0
## 741 2019-09-23 Melbourne     8.9    15.2      2.0         4.4      5.9
## 742 2019-10-04 Melbourne    12.5    15.2      0.0         7.4      3.1
## 743 2019-10-07 Melbourne    11.6    16.4      0.0         5.4      6.3
## 744 2019-10-08 Melbourne     9.5    14.2      2.6         4.2      5.1
## 745 2019-10-16 Melbourne    13.3    20.4      0.0         3.4      0.8
## 746 2019-10-25 Melbourne    16.8    21.6      0.0        16.6      3.9
## 747 2019-10-26 Melbourne     9.6    15.5      3.8         5.6      9.0
## 748 2019-10-27 Melbourne    10.3    17.0      1.2         7.0      3.0
## 749 2019-11-01 Melbourne    20.0    34.3      0.0        15.4      7.9
## 750 2019-11-02 Melbourne    15.8    18.9      4.2        14.8      0.3
## 751 2019-11-03 Melbourne    12.8    20.7     12.4         2.2      0.9
## 752 2019-11-04 Melbourne     9.5    16.2      1.2         0.8      4.3
## 753 2019-11-07 Melbourne    11.5    17.7      0.0        10.4      3.7
## 754 2019-11-08 Melbourne    10.3    15.0      6.8         5.0      6.7
## 755 2019-11-12 Melbourne    11.5    17.4      0.6        14.2      7.7
## 756 2019-11-25 Melbourne    11.4    27.4      0.0         8.2      5.1
## 757 2019-11-29 Melbourne    11.9    19.7      0.0         5.6      6.9
## 758 2019-12-01 Melbourne    12.2    16.8      0.0         3.2      1.5
## 759 2019-12-30 Melbourne    19.7    40.8      0.0        12.8      7.1
## 760 2020-01-04 Melbourne    18.6    26.8      0.0        14.4      9.8
## 761 2020-01-05 Melbourne    12.7    16.7      2.2         6.4      0.0
## 762 2020-01-06 Melbourne    11.9    18.0      8.2         3.0      0.0
## 763 2020-01-10 Melbourne    20.1    32.9      0.0        11.6      0.9
## 764 2020-01-15 Melbourne    19.5    36.8      0.0        13.8      7.5
## 765 2020-01-20 Melbourne    19.1    21.8      0.4         6.2      2.3
## 766 2020-01-22 Melbourne    14.1    31.7      0.0         7.0      3.4
## 767 2020-01-23 Melbourne    12.9    22.6     22.8         8.8      4.8
## 768 2020-02-01 Melbourne    23.5    29.3      0.8        11.8      0.0
## 769 2020-02-14 Melbourne    20.3    33.7      0.0         7.2      4.5
## 770 2020-02-15 Melbourne    18.9    19.3      5.4         5.8      0.0
## 771 2020-02-18 Melbourne    17.6    21.8      0.0         5.4      2.5
## 772 2020-02-19 Melbourne    13.3    19.7     38.0         4.4      4.2
## 773 2020-02-20 Melbourne    14.2    18.7      3.2         3.6      2.1
## 774 2020-02-24 Melbourne    16.8    23.7      0.0         7.8      2.6
## 775 2020-02-25 Melbourne    18.4    31.6      3.6         3.6      2.5
## 776 2020-03-01 Melbourne    13.2    32.1      0.0         5.6      7.4
## 777 2020-03-04 Melbourne    13.6    23.5      0.0         4.4      0.0
## 778 2020-03-05 Melbourne    15.4    20.3     54.6          NA      0.0
## 779 2020-03-29 Melbourne    16.5    26.4      0.0        10.2      3.1
## 780 2020-04-01 Melbourne    11.0    23.1      0.0         4.0      7.1
## 781 2020-04-02 Melbourne    12.4    20.7     23.0         3.6      0.4
## 782 2020-04-03 Melbourne    13.7    23.2     15.8         1.8       NA
## 783 2020-04-04 Melbourne    12.8    16.6     35.2          NA      3.1
## 784 2020-04-05 Melbourne     9.5    16.9      4.4         4.6      1.7
## 785 2020-04-06 Melbourne    10.7    16.5      6.2         1.4      4.6
## 786 2020-04-07 Melbourne    11.9    16.4      1.4         1.8      1.8
## 787 2020-04-10 Melbourne    12.7    22.0      0.2         4.0      4.1
## 788 2020-04-11 Melbourne    13.0    15.7      2.4         4.8      6.1
## 789 2020-04-19 Melbourne    11.2    19.4      0.0         1.4      5.7
## 790 2020-04-25 Melbourne    10.5    21.7      0.0         3.8      5.3
## 791 2020-04-28 Melbourne     7.1    18.9      0.0         2.2      5.4
## 792 2020-04-29 Melbourne    11.2    19.8      3.4         3.2      1.7
## 793 2020-04-30 Melbourne     8.9    15.5     23.6         2.4      2.5
## 794 2020-05-01 Melbourne     7.6    13.0      8.0         1.8      2.3
## 795 2020-05-02 Melbourne     8.3    14.2      1.4         2.0      2.2
## 796 2020-05-09 Melbourne    12.6    14.0      0.6         2.4      2.5
## 797 2020-05-12 Melbourne    10.3    14.8      0.2         2.4      2.5
## 798 2020-05-13 Melbourne    10.4    14.5      1.4         3.0      2.7
## 799 2020-05-19 Melbourne     8.1    17.7      0.0         2.0      0.3
## 800 2020-05-20 Melbourne    10.3    15.8     15.6         2.8      7.4
## 801 2020-05-21 Melbourne     9.4    13.7     12.4         2.4      2.0
## 802 2020-05-23 Melbourne     9.4    13.5      0.0         1.4      0.1
## 803 2020-05-31 Melbourne    12.4    17.8      0.0         4.0      5.0
## 804 2020-06-01 Melbourne     9.3    11.2      5.0         3.0      0.1
## 805 2020-06-13 Melbourne     5.7    16.4      0.0         2.0      0.7
## 806 2020-06-19 Melbourne     6.4    17.8      0.0         2.0      7.5
## 807 2020-06-22 Melbourne     8.1    13.0      0.0         0.8      0.8
## 808 2020-06-25 Melbourne    10.2    15.9      0.0         1.6      4.9
## 809 2020-07-01 Melbourne     9.8    17.4      0.0         4.0      8.6
## 810 2020-07-03 Melbourne     7.7    10.3      0.0         2.4      0.4
## 811 2020-07-04 Melbourne     6.5    14.5      7.8         2.6      1.4
## 812 2020-07-06 Melbourne     8.1    13.1      1.0         0.0      0.6
## 813 2020-07-11 Melbourne     7.3    11.4      0.0         1.6      0.0
## 814 2020-07-12 Melbourne     9.0    14.2      6.8         1.0      3.6
## 815 2020-07-22 Melbourne     8.1    13.3      0.0         0.2      0.8
## 816 2020-08-03 Melbourne     7.5    16.0      0.0         2.8      6.4
## 817 2020-08-04 Melbourne     5.1    10.5      1.2         2.2      7.4
## 818 2020-08-07 Melbourne     3.3    12.7      0.0         1.0      0.0
## 819 2020-08-12 Melbourne     9.4    15.9      0.8         3.4      2.2
## 820 2020-08-14 Melbourne    10.7    18.1      0.8         1.6      1.5
## 821 2020-08-18 Melbourne    10.0    17.2      0.2         2.6      7.7
## 822 2020-08-19 Melbourne     9.7    12.7      1.2         2.4      0.8
## 823 2020-08-21 Melbourne     8.5    14.1      0.4         4.4      8.0
## 824 2020-08-22 Melbourne     5.8    11.1      4.4         3.0      2.2
## 825 2020-08-23 Melbourne     6.8    11.5     25.6         3.2      0.8
## 826 2020-08-27 Melbourne     8.8    20.7      0.0         3.0      8.0
## 827 2020-09-11 Melbourne    10.4    19.4      0.0         5.2      6.5
## 828 2020-09-12 Melbourne    13.3    16.0      1.6         5.6      0.1
## 829 2020-09-23 Melbourne    10.6    15.1      0.2         5.2      5.3
## 830 2020-09-24 Melbourne     8.2    15.0      1.6         3.4      3.1
## 831 2020-09-25 Melbourne     7.2    11.9      3.2         3.4      1.2
## 832 2020-09-26 Melbourne     6.2    13.4      9.4         3.0      7.3
## 833 2020-09-30 Melbourne    10.7    19.4      0.6         5.6      0.9
## 834 2020-10-04 Melbourne    13.5    29.5      0.0        12.2      2.4
## 835 2020-10-06 Melbourne     8.9    12.6      1.0         2.0      0.0
## 836 2020-10-07 Melbourne    10.1    17.2      3.2         1.8      0.0
## 837 2020-10-08 Melbourne    11.4    16.9      5.4         1.4      2.4
## 838 2020-10-15 Melbourne    13.8    24.8      0.0         7.0      0.2
## 839 2020-10-16 Melbourne     9.4    18.2      1.4         2.8      7.0
## 840 2020-10-23 Melbourne    12.9    19.7      0.0         4.6      0.8
## 841 2020-10-24 Melbourne    11.8    14.9     32.2         2.4      1.4
## 842 2020-11-04 Melbourne    21.9    22.8      0.0        12.0      0.1
## 843 2020-11-06 Melbourne     9.5    16.6      0.2         4.0      0.6
## 844 2020-11-11 Melbourne    22.8    28.3      0.0        14.6      0.0
## 845 2020-11-22 Melbourne    16.1    28.2      0.0         4.8      1.7
## 846 2020-11-23 Melbourne    16.6    18.8     30.2         4.2      3.6
## 847 2020-11-28 Melbourne    16.0    22.9      0.0         8.4      0.7
## 848 2020-12-05 Melbourne    13.9    28.4      0.0         7.6      2.1
## 849 2020-12-06 Melbourne    12.9    20.5      1.4         9.4      6.9
## 850 2020-12-07 Melbourne    11.3    17.3      2.6         7.6      5.6
## 851 2020-12-17 Melbourne    15.5    25.7      0.0         5.0      9.9
## 852 2020-12-21 Melbourne    11.2    21.5      0.0         7.4      0.7
## 853 2020-12-22 Melbourne    13.8    20.4     13.2         2.6      1.1
## 854 2020-12-27 Melbourne    16.2    31.9      0.0        11.4      0.5
## 855 2021-01-02 Melbourne    18.4    29.0      0.0         9.4      1.3
## 856 2021-01-03 Melbourne    17.0    26.2     12.6         4.8      7.1
## 857 2021-01-04 Melbourne    16.0    18.6      2.6         3.8      0.0
## 858 2021-01-05 Melbourne    15.9    19.1     11.2         1.0      0.0
## 859 2021-01-15 Melbourne    13.2    20.6      0.0         7.0      7.9
## 860 2021-01-25 Melbourne    22.2    39.2      0.0        13.8      3.5
## 861 2021-01-28 Melbourne    15.4    25.5      0.0         8.0      1.1
## 862 2021-01-29 Melbourne    18.9    21.6      3.6         4.8      0.1
## 863 2021-02-05 Melbourne    17.3    29.8      0.4         7.8      8.9
## 864 2021-02-06 Melbourne    16.9    25.4      1.6         9.0      9.5
## 865 2021-02-11 Melbourne    17.2    32.8      0.0         8.0      5.5
## 866 2021-03-04 Melbourne    13.6    21.4      0.0         4.0      2.6
## 867 2021-03-08 Melbourne    13.7    19.6      0.2         6.0      0.0
## 868 2021-03-13 Melbourne    17.7    27.2      0.0         9.6      0.3
## 869 2021-03-20 Melbourne    14.0    26.0      0.0         5.4      5.3
## 870 2021-03-21 Melbourne    16.7    21.7      1.2         3.0      0.0
## 871 2021-03-22 Melbourne    17.5    24.2      5.6         2.6      1.8
## 872 2021-03-24 Melbourne    17.0    20.3      0.6         2.2      1.7
## 873 2021-03-26 Melbourne    11.2    22.0      0.2         2.8      6.5
## 874 2021-04-08 Melbourne    15.4    29.3      0.0         4.6      4.9
## 875 2021-04-10 Melbourne    12.9    18.3      0.2         2.8      3.9
## 876 2021-04-11 Melbourne     8.1    14.5      3.4         5.2      6.1
## 877 2021-04-20 Melbourne    14.0    18.7      0.0         5.6      1.9
## 878 2021-04-24 Melbourne    13.1    18.3      0.0         3.2      1.8
## 879 2021-04-25 Melbourne     9.9    17.8      2.6         1.2      3.6
## 880 2021-05-03 Melbourne    12.5    18.2      0.2         6.8      0.8
## 881 2021-05-10 Melbourne    11.7    16.9      0.2         3.8      0.5
## 882 2021-05-13 Melbourne     8.1    17.6      0.0         1.2      1.0
## 883 2021-05-14 Melbourne     7.8    15.6      4.2         2.4      4.5
## 884 2021-05-25 Melbourne    10.6    20.9      0.0         5.6      3.2
## 885 2021-06-03 Melbourne    10.4    16.9      0.2         3.4      7.5
## 886 2021-06-07 Melbourne    10.7    17.2      0.0         1.0      2.6
## 887 2021-06-08 Melbourne     9.3    13.2      3.0         4.8      2.3
## 888 2021-06-09 Melbourne     7.8    14.7      4.0         1.6      0.5
## 889 2021-06-11 Melbourne     6.8    15.0      0.4         0.4      1.3
## 890 2021-06-15 Melbourne     7.0    15.6      0.0         0.8      0.0
## 891 2021-06-17 Melbourne     7.8    12.9      0.8         1.0      2.6
## 892 2021-06-18 Melbourne     6.1    13.2      1.6         1.8      0.1
## 893 2021-06-25 Melbourne    10.6    13.2      0.6         2.4      0.3
## 894 2021-07-02 Melbourne     9.7    14.5      0.2         2.8      1.7
## 895 2021-07-13 Melbourne     8.9    14.4      0.4         2.4      2.4
## 896 2021-07-14 Melbourne     9.8    13.9      2.2         3.0      0.5
## 897 2021-07-17 Melbourne     7.6    13.7      0.2         2.8      0.8
## 898 2021-07-20 Melbourne     9.9    11.4      0.6         2.2      0.3
## 899 2021-07-31 Melbourne     9.9    18.1      0.0         7.0      6.3
## 900 2021-08-02 Melbourne     6.5    15.4      0.0         2.8      9.1
## 901 2021-08-11 Melbourne    12.4    19.2      0.0         7.0      3.6
## 902 2021-08-23 Melbourne    10.8    14.3      0.8         7.0      5.4
## 903 2021-08-24 Melbourne     6.4    13.1     10.4         4.0      6.2
## 904 2021-08-25 Melbourne     8.0    14.1      2.2         1.2      5.4
## 905 2021-08-29 Melbourne     9.1    16.2      0.6         6.4      4.3
## 906 2021-09-03 Melbourne    20.1    23.0      0.0        12.0      2.5
## 907 2021-09-04 Melbourne    10.1    14.1     38.2         4.4      4.1
## 908 2021-09-12 Melbourne    10.3    16.2      0.0         5.2      7.3
## 909 2021-09-20 Melbourne    10.7    13.8      0.4         5.6      6.6
## 910 2021-09-29 Melbourne    12.6    19.3      0.0         5.2      0.8
## 911 2021-09-30 Melbourne    13.1    18.1      3.4         2.0      0.4
## 912 2021-10-01 Melbourne    13.6    22.2     21.8         2.8      5.8
## 913 2021-10-04 Melbourne    11.8    18.1      1.0         3.0      8.0
## 914 2021-10-06 Melbourne     8.2    21.6      0.2         4.4      8.6
## 915 2021-10-09 Melbourne    11.5    24.8      0.0         7.2      8.1
## 916 2021-10-13 Melbourne     9.9    18.8      0.0         3.6      3.1
## 917 2021-10-15 Melbourne     9.3    17.1      0.6         4.6      5.0
## 918 2021-10-22 Melbourne    13.7    27.3      0.0         4.6      6.1
## 919 2021-10-23 Melbourne    12.7    16.1     14.6         7.6      0.0
## 920 2021-10-28 Melbourne    15.4    28.3      0.2         9.2      5.4
## 921 2021-11-03 Melbourne    16.5    25.1      0.0        12.6      0.1
## 922 2021-11-06 Melbourne    16.6    27.0      0.0         5.4      4.3
## 923 2021-11-09 Melbourne     8.0    20.3      0.0         4.2      9.2
## 924 2021-11-10 Melbourne    11.7    15.2     10.0         5.0      2.3
## 925 2021-11-12 Melbourne    11.0    14.0      1.0         4.4      0.0
## 926 2021-11-13 Melbourne    10.3    14.6     10.4         5.8      2.2
## 927 2021-11-14 Melbourne     7.6    15.3      1.6         1.2      8.8
## 928 2021-12-01 Melbourne    18.5    32.4      0.0        11.4      5.2
## 929 2021-12-02 Melbourne    18.4    33.0     11.8        12.2      8.8
## 930 2021-12-07 Melbourne    15.0    16.0      0.6         8.6      0.1
## 931 2021-12-08 Melbourne    10.7    17.3      2.0         3.0      8.7
## 932 2021-12-19 Melbourne    15.2    23.1      0.0         8.6      4.2
## 933 2022-01-06 Melbourne    18.3    30.2      0.0         6.6      9.9
## 934 2022-01-07 Melbourne    20.1    25.8      1.4         7.8      5.2
## 935 2022-01-14 Melbourne    20.8    32.8      0.0        10.4      8.9
## 936 2022-01-26 Melbourne    19.6    36.0      0.0         9.2     10.5
## 937 2022-01-27 Melbourne    21.2    32.8      7.0        13.0      9.7
## 938 2022-01-28 Melbourne    21.7    32.8      1.6        13.2      4.6
## 939 2022-02-01 Melbourne    19.8    23.6      0.0         9.6      8.4
## 940 2022-02-02 Melbourne    14.9    19.9      3.2         8.6      1.1
## 941 2022-02-20 Melbourne    12.7    23.8      0.0         7.2      5.6
##     WindGustDir WindGustSpeed WindDir9am WindDir3pm WindSpeed9am WindSpeed3pm
## 1             W            63          W        WSW           30           35
## 2           NNE            57          N          N           28           22
## 3             N            37          N          N           13           11
## 4             N            35          N        WSW           11           17
## 5            SW            56        WNW        WSW           20           19
## 6           NNE            63        NNE          N           43           39
## 7            SW            70        SSW        SSW           31           35
## 8             N            41          N        NNE           24           20
## 9             S            31        WSW        SSW           11           13
## 10          NNW            35        NNW         NW           19           24
## 11          NNW            46          N         NW           17           22
## 12           SW            70          W        WSW           19           24
## 13            W            63        NNW          W           13           26
## 14          WSW            50        WSW        SSE           26           19
## 15          SSW            52         SW        SSW           28           28
## 16          SSW            41          W          S            9           13
## 17          WNW           102          N         NW           39           33
## 18            N            83          N        WSW           56           31
## 19          WNW            59          N          W           35           24
## 20           SW            70        WSW        SSW           20           37
## 21            S            35          N          S            7           24
## 22            S            56         SW          S           26           33
## 23          WSW            56         NW        WSW           22           37
## 24            N            57          N         NW           37           24
## 25            N            56         SW        SSW           31           31
## 26            N            87          N          N           24           46
## 27            W            78          N          N           48           50
## 28          SSE            30          S         SW           15           13
## 29           SW            61        WSW         NW           19           31
## 30            S            72        WSW        SSW           41           35
## 31          SSE            33          S        SSE            4           19
## 32          NNW            59        WNW        NNW           13           26
## 33            S            41        WSW          S           13           20
## 34            N            59          N        ENE           24           15
## 35           SW            76         NW        SSW           17           48
## 36          SSE            33         NW          S            6            9
## 37          SSE            28       <NA>          N           NA            4
## 38           SW            41          W          S            9           26
## 39           SW            54         SW         SW           20           30
## 40          SSE            50         SW        SSE           19           28
## 41            S            48         SW        SSE           17           31
## 42            N            93          N          N           35           61
## 43            W            63         NW          W           15           44
## 44           SW            52         SW          S           28           30
## 45          ESE            39          N        WNW            7            4
## 46            N            59        NNW          N           13           44
## 47          WSW            83          N          E           52            6
## 48            N            48         NW          S           11           28
## 49          SSE            26        WNW        SSE            6           20
## 50         <NA>            NA          N         SW           35           20
## 51           SW            37         SW        SSW           22           19
## 52            S            35         SW          S           19           28
## 53          WNW            50          N        WNW           31           26
## 54            N            76          N          N           35           31
## 55            N            70          N          N           24           41
## 56            W            81        NNW        WNW           28           50
## 57          WNW            50        NNW        NNW           13            7
## 58           SW            41         SW        SSE           28           22
## 59          SSW            30         SW          S           13           17
## 60          NNE            76          N          N           52           37
## 61            S            41        WSW          S            6           26
## 62          NNW            15         SW         SW            2            7
## 63            N            31       <NA>        NNE            0           15
## 64            W            41          N         SW           15            2
## 65            W            57        NNW         NW           26           22
## 66            W            70          N        WSW           22           37
## 67           SW            56        WSW        SSE           26           28
## 68            N            41          N        NNE           19           15
## 69            N            56         NE        NNE           26           22
## 70            N            91        NNE          N           50           52
## 71            W            52        NNW         NW           20           19
## 72          WSW            56        WSW        SSW           30           24
## 73          NNE            63          N        NNE           20           31
## 74          NNW            57         NW        WNW           33           35
## 75            W            37          N        NNW           20           20
## 76          NNW            63        NNW          N           28           30
## 77            N            50          N         NW           35           24
## 78            N            48          W         NE            7            7
## 79            N            98          N         NW           50           28
## 80            N            69          N          N           31           37
## 81           NW            72        WNW         NW           43           41
## 82          WNW           104         NW        NNW           24           43
## 83            N            72          N          W           43           19
## 84          WNW            56        WNW          W           30           30
## 85            N            72          N        NNW           43           50
## 86          WSW            72        NNW         NW           26           24
## 87          NNE            39          N        SSW           19           13
## 88          SSW            54          N        NNW           31           26
## 89            N            69          N        NNW           48           39
## 90          NNE            39        NNW        NNE            4           22
## 91            N            59        NNW         NW           30           15
## 92            N            70        NNE        NNW           41           22
## 93           SW            72          W        WSW           30           39
## 94          WSW            81        WSW         SW           44           48
## 95          WSW            50         SW         SW           24           13
## 96          SSW            43          W         SW           20           22
## 97          WNW            69          N         NW           43           37
## 98          WSW            72          W        WSW           24           37
## 99           SW            81          N         SW           17           41
## 100          SW            44         SW          S           20           20
## 101           N            65          N         NE           24           24
## 102           N            50          N         NW           28           22
## 103          SW            94          N        WSW           20           35
## 104           N            35          S        NNW            9           19
## 105          SW            56         SE        SSW           15           20
## 106         SSE            33          E         SE            7           20
## 107          NW            48          N         NW           11           11
## 108         NNE            46          N          N           26           30
## 109           N            56        NNW          N           28           37
## 110          SW            48         SW        SSW           13           31
## 111           S            43        NNE          S           11           31
## 112          SW            48         SW        SSW           35           17
## 113           W            63         NW         SW           20           43
## 114         WSW            63        WSW          N           15           11
## 115           N            56         NE         NE            6           19
## 116         WSW            76          N          N           41           41
## 117         NNE            63        SSE          S           11           15
## 118         WSW            69          W        WSW           24           39
## 119          SW            57         SW        SSW           43           31
## 120           N            81          N          N           61           44
## 121           N            63          N          N           22           26
## 122           S            43        SSW        SSE           19           31
## 123          SW            72        WNW        NNE            9           20
## 124         SSW            31        SSW          S           11           22
## 125         NNE            48          N        NNE           11           28
## 126         WSW           102         SW        SSW            6           26
## 127         WSW            50         SE         SW           19            7
## 128           N            67          N          N           20           37
## 129           N            61          N          N           31           30
## 130           N            48          N         NE           26           20
## 131           N            37          N          W           24           15
## 132         NNW            56          N        NNW           24           20
## 133          NW            56          N         NW           26           28
## 134           N            80          N        NNW           56           30
## 135         WSW            50          W          W           28           31
## 136           N            41          N         NW           24           22
## 137           N            54          N          N           31           31
## 138           N            37        NNE        ENE           13            9
## 139         ESE            24        ENE        SSE           11           11
## 140         NNE            57          N        NNE           24           20
## 141          SW            44          N         SW            9           26
## 142           S            37        WSW          S           11           20
## 143           N            54          N         NW           22           20
## 144          SW            61        NNW        WSW           22           31
## 145         WSW            41        WNW        SSW           13           22
## 146           W            93          N          W           26           35
## 147           N            57          N          N           26           33
## 148           W            33          W        SSE           20           17
## 149           N            65          N          N           39           22
## 150          SW            37          W        SSW           20           28
## 151           N            76          N          N           35           39
## 152           N            37          N        WNW           24           13
## 153         NNE            67          N        NNE           22           31
## 154          SW            69        NNW        NNW           26           24
## 155           N            65          N          N           41           20
## 156           N            31          N        NNW           24           11
## 157          SW            31        WNW         SW           13           17
## 158           N            15          N          S            4            9
## 159           N            50        WNW        WNW           20           30
## 160           W            67          W        WSW           20           37
## 161          SW            74         SW          S           24           37
## 162           N            46        NNW        WNW           15           20
## 163         WSW            56          W        WSW           22           26
## 164           N            41        NNE         NE           13            9
## 165           N            26         SW        ENE            6            9
## 166           N            37        NNW        NNW           22           15
## 167          SW            70         SW        SSW           30           33
## 168         WSW            56          N          W           35           26
## 169          SW            67          W        WSW           33           33
## 170           N            52          N        NNW           28           26
## 171           N            72        NNW          N           20           48
## 172           N            76          N          N           33           41
## 173           N            54          N        NNW           13           11
## 174         NNE            30        WNW         NE            7           11
## 175         WNW            72          N          N           37           50
## 176           W            91          W          W           35           30
## 177         SSW            52        WNW        WSW           20           28
## 178           N            72          N          N           52           37
## 179           W            52          W        WSW           31           30
## 180          SW            44        WSW          S           17           24
## 181          SW            52        NNW         SW           20           30
## 182         WSW            54          W        WSW           28           24
## 183         NNE            61          N        NNE           41           43
## 184         WSW            70          N          N           43           48
## 185           N            72          N          N           52           39
## 186         SSW            22          S          S           13           17
## 187           N            57          N        NNW            9           33
## 188           S            61        SSW        SSW           28           37
## 189          SW            67        WSW         SW           31           33
## 190         WSW            56        WNW        WSW           20           37
## 191         WNW            61          N          N           30           37
## 192         WNW            50         SW        SSE           26           20
## 193           N            43          N          S           31           19
## 194           N            61          N          N           33           41
## 195           N            50          N          W           17           19
## 196         WSW            52        WNW        WSW           24           31
## 197         WSW            44        WSW        WSW           15           20
## 198           S            35        SSW        SSE           17           19
## 199           N            72          N          N           43           46
## 200           S            37          S        SSW           19           28
## 201          SW            37        WNW         SW           13           15
## 202         SSW            39        WNW          S           15           24
## 203         NNW            67          N          N           28           33
## 204           N            35          N         SE           20           19
## 205          NW            46          N          S            7           20
## 206           N            52        NNE        WSW           22           20
## 207          NE            41          W        SSE           11           11
## 208         NNE            65          N         NW           20           19
## 209         NNE            35        ENE          N            6           15
## 210         NNE            67          N        NNE           35           26
## 211           N            65          N        WNW           37           20
## 212          SW            31        SSW        NNE           11           13
## 213           W            54        WNW         SW           31           33
## 214           W            57          N        NNW           20           30
## 215          SW            52          W        WSW           28           26
## 216         WNW            74          N        WSW           24           20
## 217          SW            52          W          S           24           22
## 218         SSE            19        WSW        WSW            9            7
## 219          SE            33        ENE        ESE            9            9
## 220         NNE            59        NNE          N           20           39
## 221         NNE            59          N          E           24           20
## 222           N            72        WSW         SE           24            9
## 223         SSE            30         SW          S            9           17
## 224           S            31         SE        NNW            2           15
## 225         SSE            26        SSW        SSE           15            6
## 226         WSW            56        WSW          S           28           30
## 227           S            37        WSW          S            9           22
## 228           N            54          N          N           28           30
## 229           S            44        NNE          S            4           26
## 230         NNE            41          N          N           24           24
## 231         WSW            57        WNW         SW           17           31
## 232         SSE            26         SE          S            7           13
## 233           N            43        SSW          N            7           24
## 234           W            57          N          W           33           24
## 235           S            26        SSW        SSE            9           15
## 236         WSW            54          W        WSW           19           30
## 237           N            26          W        SSE            9           13
## 238           S            48         SW          S            9           33
## 239         WNW            37        WNW          W           11           11
## 240         WSW            59          W          W           28           30
## 241         WSW            43          N        WSW           24           20
## 242          SW            65        WNW         SW           20           44
## 243           S            52        WSW          S           24           28
## 244           N            67          N          N           30           28
## 245         WSW            50          N        SSW           13           24
## 246           S            50         SW        SSW           35           31
## 247          SW            39        WSW        WSW           19           11
## 248         NNW            61          N         NW           20           22
## 249           W            59          N         SW           35           28
## 250           S            46         SW        SSW           17           26
## 251         NNE            48          N          N           24           20
## 252           N            57          N        NNW           20           31
## 253           N            76          N          N           24           33
## 254           N            65          W        WSW           31           20
## 255           W            72        WNW        WSW           41           39
## 256         NNW            50          N         NW           24           22
## 257           W            46          W         SW           28           24
## 258         WSW            56        WNW        WSW           15           30
## 259           N            57          N        NNE           30           28
## 260           N            46          N          N           28           30
## 261          SW            39          N        WSW           11           19
## 262           N            35          N        NNW           17           13
## 263           N            30         NW        WSW           13            9
## 264           S            48          N          S            9           15
## 265           N            78          N          N           15           24
## 266           N            76        NNE          N           17           20
## 267           N            30          N          N           17           19
## 268         SSE            33         SW        SSE            7           17
## 269         SSW            67        WSW        SSW           15           39
## 270           N            89          N        NNE           46           35
## 271        <NA>            NA          N        NNE           46           37
## 272           W            76        WNW          W           11           46
## 273           S            50          S          S           17           28
## 274          SW            54          W         SW           17           31
## 275         WNW            41          W          W           19           26
## 276         WSW            67          W        WSW           30           43
## 277           N            70          N          N           52           28
## 278         NNW            44         NE        NNW           11           22
## 279         SSW            37         SW          S           20           24
## 280         SSW            57        WSW        SSW           37           39
## 281          SW            31         SW          S           20           15
## 282         SSE            37         NE          S            9           26
## 283           N            65          N        NNW           43           39
## 284          NW            48          N        NNW           24           24
## 285         NNW            43        NNE         NW           17           19
## 286           W            57        WSW          W           20           33
## 287         WSW            48         SW          E           24            9
## 288           N            70          N        WNW           52           22
## 289          SW            76          W        SSE           20            9
## 290         SSE            43         SW          S           17           28
## 291         SSW            44        SSW          S           20           20
## 292         NNE            78        NNE        NNE           17           46
## 293         SSE            50          S          S           24           28
## 294           W            41        ENE          S            9           19
## 295           N            61        NNW          W           22           39
## 296         WNW            52          W          W           31           28
## 297          SW            46          W          W           26           31
## 298         WSW            74        WSW        SSW           46           37
## 299           N            59         NE        NNE            9           15
## 300          SW            74          N        NNW           22           37
## 301           N            98          N        WSW           44           50
## 302         SSE            50        SSE          S           17           28
## 303           N            46          N        SSE           30           30
## 304          NW            98          N        NNE           44           39
## 305           N            81          N          S           31           17
## 306         SSE            31        SSE        SSW           17            7
## 307          NW            43        NNW        WNW           15           19
## 308           N            69          N          N           28           30
## 309           N            65          N          N           26           28
## 310         SSE            35          S        SSE            7           22
## 311           N            74         SW         SW           28           31
## 312          SW            65        WSW        SSW           24           28
## 313           N            30          W          N            7           17
## 314           N            56          N        NNW           28           22
## 315           W            72          N        WSW           26           33
## 316         WSW            54        WSW        SSW           35           26
## 317          SE            33        WSW          S            9           24
## 318           N            61          N          N           39           37
## 319           S            50        WSW        SSW           20           28
## 320         WSW            48          W          W           28           20
## 321         WSW            31        WSW        WSW           22           13
## 322         SSW            57         SW        SSW           28           22
## 323           S            41        SSE        SSE           11           24
## 324           N            26         NW          E           11            9
## 325           N            35        WSW        SSE            9           15
## 326         SSW            39        WSW        SSW           19           20
## 327          SW            24          W        WSW           11            9
## 328         SSE            70          S         SE           15           22
## 329           N            26          N         SE           13            7
## 330         WSW            50        WNW        WSW           17           30
## 331           N            83          N          N           30           46
## 332           N            56          N          N           24           28
## 333         WNW            46        NNW          W           20           26
## 334         WSW            46        NNW          S           15           28
## 335         WSW            46          N        ENE           26           13
## 336          SW            41        WSW         SW           28           22
## 337          SW            28        WSW        SSW           11           15
## 338           N            54         NE        NNE            7           19
## 339           N            59          N         NE           35           13
## 340          NW            57          N        NNW           26           39
## 341           N            65          N        NNW           28           33
## 342           N            48          N          N           31           26
## 343           N            59          N          N           39           43
## 344          SW            37        WSW        SSW           19           15
## 345           W            70          N        WNW           20           35
## 346           N            89          N          N           56           37
## 347         SSW            78        WSW        SSW           30           30
## 348           S            31        SSW          S            9           20
## 349           N            61          N        NNW           31           20
## 350         NNW            48        NNW        NNW           15           30
## 351         NNE            61          N          N           19           37
## 352           N            30        WSW          W           15            9
## 353           N            78          N          N           31           43
## 354           N            67          N         NW           44           28
## 355           W            65          W          W           31           39
## 356         WNW            72        NNW        NNW           17           35
## 357          SW            33        WSW        WSW           15            9
## 358         NNW            74          N          N           52           30
## 359           N            26          N          W           17            9
## 360           N            28        NNE          W           15            9
## 361           N            80        WSW          W           20           37
## 362          NW            59          N         NW            4           33
## 363         WSW            85          W          W           39           26
## 364          SW            35        WSW          S           20           17
## 365          SW            41        WSW        WSW           19           15
## 366         WSW            31          W         NW           15           11
## 367           N            44          N        WSW           13            7
## 368          SW            69          N        WNW           24           22
## 369          SW            67         SW        WSW           20           33
## 370         WSW            63        WNW          W           24           35
## 371         SSE            33          S        SSE            6           17
## 372          SW            76          N          N           48           13
## 373           N            57         SW         NE           19           11
## 374         SSE            26          W        SSE            9           17
## 375           N            61          N        NNE           48           35
## 376           S            31          S        SSE            9           13
## 377           W            74        WSW          S           19           26
## 378         SSE            50         SW          S           11           26
## 379           S            54          S          S           26           33
## 380           S            33        SSE          S            7           26
## 381           N            70          N          N           48           41
## 382         NNW            39          N        NNW           24           24
## 383           N            50          N         NE           35           15
## 384           S            30         NW         SE           11           15
## 385         SSE            30          N          S            7           20
## 386         SSW            52        SSW          S           11           31
## 387           N            56          N        NNE           28           35
## 388           N            57          N          N           37           20
## 389          NW            43        NNW        NNW           15           20
## 390          SW            59         NW        SSW           15           30
## 391         SSE            33         SW        SSE            9           24
## 392           W            54          N          W           20           33
## 393         NNW            52          N        NNW           30           22
## 394          NW            59          N          N           33           37
## 395         WSW            67          W         SW           31           31
## 396           N            48          N        NNW           33           20
## 397           N            52          N        NNW           26           28
## 398           N            41          N          N           28           24
## 399           S            41         SW          S           24           22
## 400           N            57          N        NNW           26           31
## 401         SSE            26          W          S            9           15
## 402         SSE            48        SSE          S           20           20
## 403         SSE            41         SW          S           11           17
## 404           S            26        WSW          S           13           17
## 405           W            48        NNW        WNW           24           17
## 406           N            35          N          N           30           28
## 407           N            70          N          N           35           41
## 408          NW            80          N          N           28           37
## 409           N            57          N          N           37           35
## 410         NNW            46          N         NW           11           19
## 411           N            70          N          N           37           37
## 412           N            43          N        NNW           26           24
## 413           W            39        WNW        WNW           17           22
## 414           N            69          N          N           28           35
## 415         NNE            41          N          N           24           24
## 416           N            44        WSW        SSE           20           11
## 417         WSW            87        WNW        WSW           30           48
## 418         WSW            80          N          W           35           33
## 419           W            48        WNW        NNW           28           19
## 420         NNE            76          N          N           26           52
## 421           N            72          N        ESE           31            9
## 422           W            46          W          W           31           30
## 423         SSE            48        SSW          S           22           20
## 424         NNE            44          N          N           22           26
## 425         NNE            48         NE          N           24           30
## 426           W            63          N        NNW           13           39
## 427           W            59          W          W           26           15
## 428           N            56          N          N           20           22
## 429           N            54         NW        WSW           24           28
## 430           W            83          W        WSW           50           50
## 431           N            72          N          N           35           37
## 432          NW            96          N          N           48           35
## 433           N            89        NNW        NNW           39           28
## 434          SW            46        SSW         SW            7           30
## 435           N            56         SW          S            9            7
## 436         SSW            67          W         SW            6           35
## 437         WSW            48        WSW          S           30           11
## 438         NNW            74          N        NNW           52           50
## 439         ENE            39          W        SSW            2           13
## 440          SW            69        WSW        SSW           44           15
## 441         SSE            24         SW        SSE            9            9
## 442         SSW            37          S         SE            2            9
## 443          SW            61         SW        SSW           35           35
## 444           S            50        SSW          S           13           30
## 445          SE            48         SE          S           30           19
## 446           W            48          W        WSW           28           26
## 447           S            50        WSW          S           24           28
## 448           N            61          W          W           26            7
## 449           S            37        WSW          S           11           19
## 450          SW            50          N         SW           17           26
## 451           N            74          N          N           56           24
## 452         WNW            61          W          W           31           37
## 453          SW            61        WNW        WSW           31           28
## 454         NNW            54         NE        NNW            9           19
## 455         WSW            37         SW          S           19           20
## 456           N            80          N          N           43           35
## 457          SW            78        NNW         NW           26           46
## 458           N            39          N         SE           19           11
## 459           N            46        WSW          S            9           26
## 460           N            70          N        NNW           46           31
## 461           S            50        SSW          S           26           30
## 462           W            67         NW        WSW           13           17
## 463          NW            46          W        NNE           26           22
## 464         WNW            70        NNW        WNW           20           30
## 465         SSE            37        SSW          S           13           20
## 466           E            35        WNW         SE            9           15
## 467           N            39        NNE          N            4           22
## 468           N            59          N        NNE           39           11
## 469          NE            31        ENE        NNE           11           13
## 470           S            28        ENE          E           13           11
## 471           N            74          N        NNE           43           26
## 472           N            72          N        NNW           31            9
## 473        <NA>            NA          N          N           44           17
## 474          SW            52         SW        SSW           30           19
## 475          SW            37         SW          S           20           24
## 476           N            24          N        WSW           13            4
## 477         WSW            48          N        SSW           22           30
## 478           N            63          N          N           44           22
## 479           N            61          N        NNW           24           22
## 480           N            30       <NA>          N            0           13
## 481           N            22          W        WSW            7           11
## 482         WSW            31        WSW        WSW           19           13
## 483           N            37          N          N           28           19
## 484           N            63          N          N           26           31
## 485          SW            41        WSW         SW           20           19
## 486           W            41          N          W           24           28
## 487           N            85          N         NW           54           30
## 488         WSW            96        NNW         SW           31           48
## 489           W            57          W        WSW           28           31
## 490           N            76          N          W           35            9
## 491          SW            31        WNW         SW           15           19
## 492           N            57          N          N           26           30
## 493           W            70        NNW        WNW           24           35
## 494           N            57        NNW         NW           19           15
## 495          NW            89          N         NW           44           46
## 496           N            31          N         NW           24            7
## 497         WSW            28          N          W           11           19
## 498         SSW            57        WSW        WSW           17           19
## 499         SSE            37          S          S           17           20
## 500           N            59          N        WSW           13           22
## 501           N            70          N          W           35           11
## 502           N            83          N         NW           57           19
## 503         WNW            50          W        WNW           26           26
## 504         SSW            39        WSW         SW           22           24
## 505         SSE            41         SW        SSW           22           20
## 506           N            74          N          N           37           33
## 507         WSW            87          N         NW           37           43
## 508          NW            74          N         NW           24           28
## 509           N            52          W        WNW            2           26
## 510         SSW            69        WSW          S           31           28
## 511         WSW            43          W        SSE           20           17
## 512           N            52        SSW         SW           11            7
## 513         WSW            70        WSW        WSW           20           46
## 514           S            35        SSW        WSW            9            7
## 515          SW            54         SW         SW           26           30
## 516           S            37          S        SSE            7           22
## 517         WSW            52        WSW          W           26           30
## 518         WSW            43         NW        WNW            7            4
## 519          SE            41        SSE        SSE           28           28
## 520          SW            74         NW        WSW           17           24
## 521           S            28       <NA>          S            0           15
## 522         SSE            50         NE        SSW            9           19
## 523         NNE            85          N          N           54           50
## 524         NNW            52          N        NNE           19           19
## 525         SSW            31        NNE        SSW            9           15
## 526          NE            28       <NA>        NNE            0           11
## 527         NNW            69        NNE        WSW           13           17
## 528         SSW            54          N        NNW           19           22
## 529         SSW            43         SW          S            9           20
## 530           N            44          N          N           19           22
## 531         WSW            44          W        WNW           17           13
## 532           S            63        SSW        SSW           26           15
## 533         NNW            43          N        NNE           11           19
## 534         NNW            43        NNE          N           11           17
## 535           N            28        NNE        NNE            9           13
## 536          NW            30        WNW          S            9            6
## 537         SSW            59          S         SW           20           13
## 538           N            41          N        NNW           15           20
## 539           N            43          N        WNW           19            9
## 540         SSW            35          W        SSW            7           11
## 541           S            37        WSW          S            6           13
## 542           N            54          N          N           20           19
## 543           W            44         NW        WNW           13           11
## 544           N            33         NW        WNW           11            9
## 545           S            50          W        SSW           11           15
## 546          NW            28        NNE          W            9            6
## 547         SSW            30         NE        WSW            7            9
## 548         NNW            44          N          N           17           19
## 549          NW            35          N        NNW           13           17
## 550         WSW            31        NNW          W            7           13
## 551         NNE            39        NNE          N            7           13
## 552           N            56          N        NNE           17           17
## 553         NNW            41          N        NNW           15           13
## 554         SSW            39        WNW         SW            9            9
## 555           N            44          N        SSW           17           13
## 556           N            48          N          N           20           26
## 557          SW            37          W          S           13           11
## 558           N            52        NNE          N           13           28
## 559         NNE            15        NNE          E            7            2
## 560         NNE            54          N        NNW           15           20
## 561          SW            41         NW        WSW           13           13
## 562         NNW            44         NW        WNW           13           15
## 563         NNW            41          N          W           13           13
## 564          NW            54        WNW        WNW           13           24
## 565          NW            52          N         NW            7           24
## 566         WSW            39         NW        WSW           19           11
## 567           S            30          W         SW            7           11
## 568           N            33          N        NNW           11           13
## 569         SSW            41          N        NNW           13           19
## 570         NNW            33         NW          W           13           13
## 571          NW            50         NW        WNW           15           17
## 572         NNW            41         NW          W           11           11
## 573          SW            41        WSW        SSW           13           15
## 574         NNW            39        NNW        WSW           17            9
## 575         WSW            50         NW        WNW           13            9
## 576         WSW            35        WNW        WNW           13            9
## 577         NNW            56        NNW        NNW           17           24
## 578         WSW            48          N         SW           13           19
## 579         NNW            57        NNE          N           17           26
## 580         NNW            57        NNE          N            7           24
## 581          SW            43          N          S           17            7
## 582         SSW            26          N        SSW            7           13
## 583           N            61          N          N           19           30
## 584           W            46        NNW        WNW           17           11
## 585         SSW            26         SW        SSW            7           11
## 586         SSE            26        SSE        SSW            9           13
## 587           S            43        SSE        SSW           17           19
## 588           N            52          N          W           15           11
## 589         NNE            26       <NA>        NNE            0           11
## 590          SE            39          E        SSW            2           13
## 591           N            37        NNE        NNE            9           22
## 592         SSW            44        ESE         NE            7            9
## 593           N            52          N          N           22           19
## 594           N            41        NNW        SSW           13           15
## 595         SSW            56          S        SSW           17           20
## 596           S            44          W        SSW           13           20
## 597         SSE            37        SSE          S           15           13
## 598         SSW            39       <NA>        SSW            0           11
## 599           S            50        NNW          N            9           24
## 600         SSW            35          E        SSW            6           13
## 601         SSW            37       <NA>        NNW            0            6
## 602           S            59          W        SSW            9            6
## 603         SSW            31       <NA>        SSW            0           17
## 604           N            48          N          S           17           17
## 605         SSE            35        SSW          S           15           17
## 606           N            37          W          N           11           11
## 607           N            50        NNW        WNW           20           11
## 608         WNW            39         NW        SSW           11           13
## 609           N            67          N         NW           30           26
## 610         WNW            43        NNW         NW           19           17
## 611         NNW            57          N          N           20           20
## 612          NW            46        NNW          W            7           17
## 613         NNW            37        NNW          N           13           15
## 614         WSW            41         NW          W           13           11
## 615         SSW            65        SSE        SSW            6           31
## 616         SSE            41        SSE          S           13           17
## 617         SSW            31        WSW        SSW            9           19
## 618         WSW            28        WNW        SSW            7            9
## 619           W            33         NW          W            9           11
## 620           W            33          W        WSW            9           11
## 621         NNW            39         NW         NW            6           17
## 622           S            17       <NA>          S            0            9
## 623           N            50          N        NNE           20           11
## 624           N            43        NNW          N           11           20
## 625           N            54        NNW          N           22           20
## 626          NW            43        NNW         NW           13           19
## 627          NW            33        NNW        WNW           19           11
## 628           S            54          W          S           15           22
## 629          NW            48        WNW         NW           17           20
## 630           W            39          W        WSW           13           11
## 631           N            69          N          N           22           35
## 632           N            52          N        NNW           26           19
## 633           N            57          N        NNW           19           28
## 634           N            33         NE          N            9           20
## 635           N            57          N        NNW           15           24
## 636         NNW            61          N        NNW            9           19
## 637         NNW            48          N        WSW           17           11
## 638           N            70          N          N           26           30
## 639         NNW            39        WNW        WNW            7           13
## 640           N            52          N        NNW           11           19
## 641         WNW            52        NNW        WNW           15           20
## 642           S            48          W        SSW           15           13
## 643          NW            30        WNW        WNW            9            7
## 644         WSW            33       <NA>         SW            0           11
## 645           N            37        NNE        NNE            9           13
## 646           N            56          N          N           15            6
## 647           W            30          W        SSW           11            9
## 648         NNE            54        NNE          N           22           24
## 649         WNW            50          W        WSW           24           17
## 650           N            59          N         NW           30           17
## 651           S            44         NW        SSW           11           13
## 652         NNE            54        NNE          N           15           15
## 653         NNW            39        NNE        NNW            9           20
## 654           N            46        NNW          N           20           22
## 655         WSW            41        WSW        SSE            6           13
## 656         WSW            26        NNW          S            4            9
## 657         NNW            43        NNE        NNW            9           20
## 658         SSW            35        NNW        SSW            9            6
## 659         SSW            44        WSW        SSW           11           19
## 660           N            50        NNW          N            2           28
## 661           W            46         NE         NE            7            9
## 662          NW            41          W          S            6            7
## 663         SSW            46          N          S           22           13
## 664         WSW            48          W          W           13           13
## 665           N            52        NNE          N           11           24
## 666         SSW            35       <NA>         NE            0            7
## 667          SW            44        NNE          N           11           17
## 668         SSW            39          W        SSE            9           13
## 669           N            28         NW        SSW            7           11
## 670         NNW            41          N        NNW            4           22
## 671         NNW            43          N         NW           15           20
## 672           S            44         SE          S            7           13
## 673         NNW            33         NE          S            9            9
## 674         SSW            39          S          S           13           11
## 675         SSW            33        NNW        SSW           11           13
## 676           N            54        NNE          W            9            7
## 677          SW            41          N        SSE            7            9
## 678         SSW            46        NNW        SSW           15           20
## 679          SW            46        NNW        WNW           19           17
## 680         SSE            28        SSW          S            4           15
## 681           W            54        WNW        SSW           13           13
## 682         NNW            31        NNE         SW            6            9
## 683         SSW            46          N          N           13           26
## 684           N            56          N         NW           20           13
## 685         WNW            39          W         SW           15           15
## 686         NNW            48          N        NNW            9           15
## 687         SSW            37          W        SSW           13           15
## 688         NNW            24          N        WSW            9            7
## 689           N            46          N          N           20           19
## 690           S            37        WSW        SSW            9           15
## 691         NNW            57        NNE          N            9           20
## 692           N            57          N          N           22           20
## 693           S            50       <NA>          S            0           22
## 694           N            50        NNW          N           22           22
## 695          NW            44        NNW        NNW            7           20
## 696         WSW            50          N        NNW           11           22
## 697          NW            44          N          N           19            9
## 698          NW            50        WNW          W           13           15
## 699          SW            31        WSW         SW            9           13
## 700         SSW            31         SW        SSW            9            9
## 701         WNW            41        WNW         NW            6            7
## 702           S            35        SSE          S            7           11
## 703           N            39          N          N           17           20
## 704         NNW            44        NNW         NW           19            9
## 705         NNW            35        NNW          N           17           22
## 706          NW            39        NNW        NNW           13           22
## 707         NNE            20         NE        WSW            7            9
## 708         SSW            24          W        SSW            7           11
## 709          SW            22          W        SSW            2            9
## 710         WSW            20        WNW         SW            2            6
## 711           N            52         NE        NNE           13           20
## 712           N            31          N          N            6           13
## 713           N            72          N          N           15           28
## 714         NNW            39          N        NNW           13           17
## 715          NW            44          N        WNW           17           17
## 716         WNW            48        NNW        WNW           13           11
## 717         WSW            35          W        WSW            9           13
## 718           N            41        NNW          N            9           19
## 719           N            56          N          N           22           19
## 720         NNW            57          N        NNW           11           24
## 721           N            37          N        NNW           19            9
## 722           N            33        NNW          S           13            9
## 723         NNW            48          N         NW           13           13
## 724         WNW            52          W          W           19           17
## 725         SSW            43        WSW        SSW           11           13
## 726           S            41        WNW          S            9            9
## 727           N            50          N        WNW           22            7
## 728           N            67        NNE        WNW           20           11
## 729         WSW            46        WSW          W           19           13
## 730           N            52          N          N           22           24
## 731         SSW            39          N        WSW           15           11
## 732         NNW            48          N          N           17           20
## 733         WSW            26        NNE        SSW           13           11
## 734         NNE            28         NE        NNW            9           13
## 735           W            48        WNW          W            9           15
## 736         SSW            57        SSW        SSW           17           19
## 737           N            24         SW        SSW            7            7
## 738           N            52          N          N           22           20
## 739         NNW            61          S        NNW           11           24
## 740           N            33        NNW        NNW           15           15
## 741           W            30          W         SW           11            4
## 742           S            28         SW        SSE            9           13
## 743        <NA>            NA          W          S            9            9
## 744        <NA>            NA          W          S            7           22
## 745         SSW            33          N          N            6            7
## 746           N            46         SW        NNE           13           17
## 747         WNW            54         NW        WNW           15           15
## 748         SSW            31          W        WNW           11            9
## 749         NNW            59          N        NNW           19           28
## 750         SSW            41        NNE         NE            9           15
## 751           S            39          N         SE            6            6
## 752         WSW            35         NW          W            9           11
## 753           N            48         NW         SW           17           11
## 754         SSW            54          W          W           13           17
## 755         SSW            48         SW        WNW           13           17
## 756         NNW            39          N          S           19            9
## 757          SW            35         NE          S            2           15
## 758         NNW            43          N        NNW           20           19
## 759           N            67          N          N           19           33
## 760         SSW            48         SW          S            7           13
## 761         SSE            35        SSE        SSE            9           15
## 762         SSW            24        SSE          W            2            7
## 763         SSW            57        NNW          S           19           19
## 764         WSW            50          N          N           13           19
## 765         SSW            39        SSW          S            9           17
## 766           N            59          N          N           20           26
## 767         NNW            46        NNW        NNW            9           22
## 768         SSW            28          N          S            7           13
## 769         NNW            31         NE        WSW            7           19
## 770         SSW            37        SSW        SSW           11            9
## 771          SW            52         SE        WSW            4            6
## 772         SSW            46        SSW        SSW           15           22
## 773           S            33          S        SSW           11           15
## 774         SSW            24        NNE        SSW            7            9
## 775         NNW            43        NNE        NNW            7           20
## 776           N            46        NNE        NNW            9           22
## 777          SE            19        NNE        ESE            7            7
## 778         SSW            20        WSW        WSW            6            2
## 779         NNW            48          N          W           11           17
## 780         SSE            20         NE         SW            9            9
## 781         NNW            30       <NA>        WSW            0            4
## 782           N            46          N          N            9           22
## 783         WSW            56          W          W           13           17
## 784        <NA>            NA        NNW        WNW           22            9
## 785           S            24        WSW        SSW            9           11
## 786           S            24        ENE        SSW            2           11
## 787          NW            31        NNW        NNW           17           15
## 788         WSW            59          W        WSW           15           15
## 789         NNW            31        NNE         NE            4            7
## 790           N            43          N        NNW           13           20
## 791         NNW            43        NNE          N            9           17
## 792           N            35          N        WSW           17            7
## 793         WNW            44         NW          W            6           13
## 794          NW            46        WSW          W            9           17
## 795         WNW            44          W        SSW           15           15
## 796          SW            39          W        WSW           17            9
## 797           N            41          N          N           17           19
## 798         SSW            30        WSW        SSW            7           13
## 799         NNW            33          N          N           13           19
## 800         NNW            56        NNW         NW           11           17
## 801           S            31        WSW        SSW            4           15
## 802         SSE            33        SSE        SSW            6           13
## 803           N            44        NNW        NNW            9           15
## 804          SW            48         NW          W           11           11
## 805           N            37          N          N           17           19
## 806           N            46          N        NNW           20           20
## 807         WSW            26          W        WSW           11           11
## 808           N            30        NNW          N           13           15
## 809           N            50          N          N           17           28
## 810           N            33          N          S           17           15
## 811         WSW            28         NW        WNW            7            7
## 812         SSW            20       <NA>         SW            0            9
## 813           N            15          E         NE            2            7
## 814         SSE            20        SSE        SSW            9            2
## 815         SSW            22         NW          S            6            7
## 816         SSW            33        NNW          W           13           11
## 817          SW            41         NW          W           15           19
## 818         ESE            37       <NA>         SE            0           13
## 819           N            41          N        NNW           15           22
## 820           N            35        NNE       <NA>            9            0
## 821         NNW            41        NNE          N           15           19
## 822           N            31          N         SW           15            6
## 823         NNW            46         NW        NNW           15           24
## 824           W            46         NW         SW           11           11
## 825           S            37          W          S            6           17
## 826         SSW            61          N          N           20           24
## 827           N            56          N          N           19           26
## 828           N            35          N          N           13            9
## 829         WSW            35        WNW         SW           15           15
## 830           N            46        WNW          N           13           20
## 831         WSW            35        WNW        WSW            6           15
## 832           W            44        SSW        SSW           19            9
## 833           N            56          N          N           20           22
## 834         SSW            44          W          N            9           19
## 835         SSW            33        SSE          S           11           13
## 836         SSW            17       <NA>        SSW            0            6
## 837           N            59          N          N           22           33
## 838         SSW            54          N          N           22           13
## 839          SE            31         SE         SW           13            7
## 840          SE            19          E        SSW            9           11
## 841         SSW            52          S          S           11           17
## 842           N            39        NNW        SSW           13            7
## 843           S            28         SW        SSW            7           13
## 844         NNE            35        NNE          W           19           13
## 845           S            31        SSW        NNW            6           13
## 846           S            39        SSW        SSW            7           13
## 847         SSW            46        NNE        SSW           17            9
## 848           N            63        NNE        NNW            9           30
## 849         NNW            52        NNW         NW           15           24
## 850         WNW            43         NW          W           11            9
## 851           S            33          W        SSW            4           13
## 852         SSW            30        NNE        SSW            4            6
## 853         SSW            50          W        SSW            7           15
## 854           S            70        NNE         NW            2           11
## 855         NNW            30        NNW         SW           17            4
## 856         WSW            33        WSW        SSW            4            2
## 857         SSE            41        SSE        SSW           11           17
## 858         SSE            35        SSE        SSE           13           19
## 859         WSW            50         NW        WNW            9           13
## 860           W            54          N        WSW           13           11
## 861          SE            20        SSE         SE            4            7
## 862           N            31        NNE          N            6           13
## 863         NNW            52        NNE        NNE           19           24
## 864          NW            39          N         NW           17           11
## 865           N            46        NNE          N            9           22
## 866         WSW            35        WSW        SSW           11            7
## 867         SSW            31        WSW        SSW            6            4
## 868           N            41          N         SW           17            6
## 869           E            31       <NA>        ESE            0           13
## 870         ESE            17          S       <NA>            2            0
## 871         NNE            31        NNE          N            6           13
## 872           S            33          W          S            4           17
## 873           N            33         NE        NNW            9           17
## 874         NNW            43          N        NNW            9           17
## 875         WSW            54        WNW         SW           11           17
## 876           S            56        WNW        SSW           11           19
## 877         SSW            44          N          W            9            6
## 878          NW            30        NNW        SSE           15            2
## 879         SSW            24          N        SSW            2            4
## 880           S            28         SW        SSW            7            9
## 881           N            41          N        NNW           19           13
## 882         NNW            39          N         NW           15            9
## 883           W            35         NW        WSW           11            6
## 884           N            57        NNE          N           20           22
## 885           N            24         NE        SSW            7            9
## 886           N            59          N          N           22           28
## 887           N            48        NNE          W            9           11
## 888           S            67        SSW          S            4           20
## 889         WNW            22          N        SSW            6            7
## 890           N            24        NNE        NNE            7            9
## 891           N            20          N          N            9            4
## 892         SSW            26          S        SSW            2            9
## 893           N            37          N       <NA>           13            0
## 894           N            43          N          N            9           22
## 895           N            37          N          N           11           19
## 896           N            44          N          N           13           24
## 897         NNW            33          N          W           13           11
## 898          SW            54          N        SSW           13           13
## 899           N            54          N          N           20           22
## 900           N            50        NNE        NNW           15           24
## 901         NNW            54          N        WNW           28           17
## 902          NW            50        WSW        WSW           11            9
## 903           S            39        SSE          S           17           17
## 904           S            37        SSE        SSW           15           17
## 905         NNE            33          N          S           13            6
## 906           N            57          N        NNW           35            9
## 907           S            43          S          S            9           17
## 908         WSW            39         NW          S           17           11
## 909           W            50        WNW        WNW           17           17
## 910          SE            33       <NA>          S            0            7
## 911         NNW            24       <NA>       <NA>            0            0
## 912         SSE            30        NNE        SSE           13            7
## 913           W            63          N         NW           15           13
## 914         NNW            39          N        NNW           11           19
## 915           N            43          N        NNW           19           19
## 916          SW            43        NNE        NNE           11           17
## 917           W            44        WNW        WNW            7           11
## 918           N            41         NE        NNW            2           15
## 919         SSW            39        SSW        SSW            9           11
## 920          NE            50       <NA>          N            0           11
## 921         NNW            52          N        NNE           20           11
## 922           N            43          N        NNW           22           24
## 923         SSW            22        NNE        SSW            6           11
## 924         SSW            26          S         SW            7            7
## 925         SSE            50        SSE        SSE           15           19
## 926         SSW            46          S         SW           15           13
## 927          NW            46        NNW        WSW           22           13
## 928         WSW            43        NNE          N           11           13
## 929           S            41          N         SW           13            9
## 930         SSW            33          W          S           11           13
## 931           S            43        SSE        SSW           17           20
## 932          SW            65        NNE          W            9           20
## 933         NNW            39        NNE        WNW            6           11
## 934         WSW            28        NNE          W           11            4
## 935         NNE            35       <NA>        NNW            0           20
## 936          NW            46       <NA>        WSW            0            6
## 937         NNW            52          N          N           17           22
## 938           S            43          N          S           15           17
## 939         SSW            50         SW          S            9           17
## 940           S            41          S        SSW           11           15
## 941         SSW            39       <NA>        SSW            0           13
##     Humidity9am Humidity3pm Pressure9am Pressure3pm Cloud9am Cloud3pm Temp9am
## 1            66          52      1013.4      1016.2        7        4    11.8
## 2            73          63      1016.3      1012.9        8        7    12.2
## 3            80          71      1017.1      1017.0        8        7     7.3
## 4            95          61      1023.1      1019.6        1        7     4.2
## 5            87          70      1008.2      1009.0        8        7     9.3
## 6            63          60      1004.4      1001.5        8        7    12.4
## 7            78          44      1011.7      1017.7        7        6    10.0
## 8            79          54      1017.3      1013.7        4        7     6.6
## 9            91          80      1013.5      1012.5        7        7     7.8
## 10           61          41      1021.8      1018.9        2        6     6.8
## 11           73          44      1021.0      1016.7        1        7     7.2
## 12           83          66      1013.9      1013.0        8        6     5.7
## 13           60          69      1020.2      1019.0        6        7     9.8
## 14           77          80      1018.5      1015.9        7        7    11.4
## 15           87          60      1017.6      1018.9        7        6     9.5
## 16           74          86      1018.3      1018.7        8        8     9.8
## 17           57          61       998.5       998.7        7        6    12.7
## 18           31          85      1000.3      1000.1        6        8    18.8
## 19           40          81      1011.4      1013.4        1        7    21.7
## 20           84          72      1010.4      1012.9        7        7    10.0
## 21           69          52      1023.4      1021.3        1        0    14.5
## 22           44          49      1028.0      1027.4        7        5    13.6
## 23           45          47      1010.2      1012.5        7        7    20.7
## 24           68          26      1018.2      1012.9        7        7    16.8
## 25           72          73      1014.2      1015.7        8        7    15.7
## 26           70          75      1008.1      1003.1        7        8    15.7
## 27           23          16      1008.8      1006.3        7        7    28.2
## 28           80          68      1011.4      1006.8        8        7    15.8
## 29           56          33      1002.3       996.5        7        7    13.6
## 30           78          50       996.9       998.1        8        7     9.5
## 31           75          63      1004.8      1004.4        8        7    17.2
## 32           59          24      1010.7      1005.5        6        6    14.6
## 33           72          85      1007.6      1008.1        7        8    15.6
## 34           68          82      1007.4      1003.7        8        8    18.1
## 35           96          93       988.9       993.6        8        8    16.6
## 36           66          67      1013.1      1012.3        7        7    17.0
## 37           82          51      1013.1      1009.9        7        6    15.5
## 38           85          61      1006.3      1005.7        7        7    15.2
## 39           50          40      1008.2      1008.3        5        7    17.3
## 40           51          34      1018.9      1019.2        4        2    16.0
## 41           66          43      1013.2      1012.2        7        2    17.6
## 42           71          36      1009.4      1000.8        7        7    19.2
## 43           43          44      1012.6      1012.1        3        7    15.3
## 44           83          65      1016.0      1016.4        7        7    13.2
## 45           81          40      1021.4      1018.2        7        5    18.4
## 46           78          60      1019.2      1017.2        8        7    20.3
## 47           64          90      1008.1      1006.8        7        7    22.7
## 48           25          69      1010.3      1012.8        5        4    25.5
## 49           72          58      1017.7      1015.4        6        7    15.9
## 50           55          90      1015.3      1015.6        7        8    24.6
## 51           61          52      1025.8      1025.2        5        7    12.8
## 52           94          62      1030.0      1028.1        8        7    12.3
## 53           53          15      1013.9      1008.7        1        1    16.8
## 54           68          81      1002.8       998.5        8        7    17.5
## 55           70          55      1000.9       994.2        7        7    14.4
## 56           55          63       997.2       999.0        6        7    10.5
## 57           65          57      1011.5      1010.6        6        7    10.5
## 58           70          50      1020.0      1021.0        6        5     9.8
## 59           72          71      1030.8      1028.9        7        7    14.5
## 60           50          49      1019.1      1015.4        7        7    18.3
## 61           82          80      1025.1      1024.4        7        7    11.6
## 62           86          70      1029.1      1026.6        8        7    11.8
## 63           87          66      1022.8      1018.8        7        7    13.0
## 64           90          80      1005.5      1003.8        7        7    10.1
## 65           73          61      1006.5      1004.8        7        7    11.2
## 66           87          57      1006.9      1006.0        7        7     7.9
## 67           88          71      1019.2      1021.0        7        7     7.1
## 68           99          75      1019.3      1018.0        7        7    11.0
## 69           77          61      1017.5      1013.4        7        7    11.1
## 70           61          50       999.0       989.9        7        7    15.9
## 71           68          65      1005.2      1002.4        7        8    10.6
## 72           84          77      1009.2      1011.8        6        7     9.0
## 73           72          55      1025.5      1020.5        7        8     9.3
## 74           56          82      1003.8      1002.4        3        7    13.3
## 75           73          52      1023.0      1019.0        7        7    11.3
## 76           69          46      1024.4      1020.1        7        7    13.1
## 77           58          62      1017.7      1015.6        7        7    10.2
## 78           80          59      1009.3      1008.3        8        7    10.8
## 79           49          49      1001.0      1001.5        7        6    16.8
## 80           59          40      1024.3      1019.5        0        3    12.4
## 81           77          33       999.5       996.2        5        7    11.8
## 82           55          45      1004.5       999.1        1        6    10.0
## 83           70          63       997.7       996.9        7        7    14.3
## 84           62          73      1014.2      1013.5        7        7    13.0
## 85           31          44      1010.6      1006.9        1        7    18.0
## 86           59          55      1010.9      1009.8        3        7    13.3
## 87           70          64      1003.8      1003.4        7        7    12.4
## 88           36          88      1008.8      1008.2        8        8    18.3
## 89           33          46      1013.9      1011.6        7        7    16.5
## 90           60          37      1014.2      1006.3        2        7    13.6
## 91           68          34      1010.7      1008.1        7        7    13.9
## 92           60          72      1002.6       999.0        7        7    14.2
## 93           61          71      1002.0      1002.5        7        7     9.9
## 94           64          68      1009.1      1010.3        6        7    10.2
## 95           87          54      1014.6      1013.3        8        7    10.3
## 96           59          52      1022.2      1021.9        7        7    13.6
## 97           62          28       995.4       992.0        7        7    10.7
## 98           70          67       999.9      1002.2        6        7    12.2
## 99           72          71      1005.2      1007.0        7        6    12.8
## 100          78          52      1015.9      1017.2        7        4    11.7
## 101          64          61      1019.2      1017.9        7        7    21.6
## 102          51          49      1019.7      1016.4        1        2    24.3
## 103          30          57      1004.4      1006.9        7        7    29.5
## 104          78          61      1009.2      1005.9        8        8    19.3
## 105          93          69       998.1      1007.5        8        8    15.3
## 106          48          52      1021.7      1018.0        5        6    19.5
## 107          90          87      1012.7      1007.3        8        8    19.0
## 108          69          54      1007.4      1006.1        7        7    20.7
## 109          50          34      1003.4      1000.1        4        7    18.8
## 110          72          59      1001.7      1004.2        7        5    16.2
## 111          64          51      1012.9      1013.0        7        6    18.3
## 112          93          71      1008.6      1009.1        8        8    15.5
## 113          39          76      1007.3      1005.2        7        7    19.9
## 114          62          87      1008.9      1007.9        7        8    22.8
## 115          49          60      1003.1      1006.6        8        8    25.3
## 116          43          28      1012.6      1007.5        1        7    29.3
## 117          91          77      1010.8      1009.2        8        8    19.2
## 118          51          35      1009.6      1008.3        5        7    16.9
## 119          85          61      1009.8      1011.3        7        7    12.4
## 120          38          24      1009.6      1006.4        1        4    28.6
## 121          35          83      1008.9      1008.7        7        7    28.5
## 122          95          69      1014.6      1016.5        8        7    18.0
## 123          67          64      1014.4      1009.0        6        7    24.2
## 124          83          76      1011.9      1010.4        8        7    18.9
## 125          61          57      1006.6      1004.2        7        7    22.8
## 126          73          96      1009.6      1010.2        7        8    22.9
## 127          92          47      1013.8      1008.5        8        7    18.2
## 128          89          60      1006.3      1004.3        6        7    18.2
## 129          56          42      1012.2      1009.6        7        8    21.4
## 130          42          36      1014.8      1011.7        7        7    22.3
## 131          77          62      1009.1      1006.5        7        7    17.4
## 132          44          62      1014.5      1011.8        7        7    22.6
## 133          60          56      1018.8      1015.3        7        7    12.9
## 134          43          37      1011.4      1006.5        6        7    19.9
## 135          64          60      1015.3      1015.2        4        7    11.4
## 136          73          58      1020.8      1018.1        7        7    13.6
## 137          60          53      1016.9      1011.4        2        6    16.2
## 138          54          83      1015.3      1011.8        7        8    13.0
## 139          85          91      1008.2      1005.2        7        7    13.4
## 140          76          61      1016.2      1011.9        7        7    12.6
## 141          88          80      1019.5      1017.4        7        8     8.9
## 142          93          65      1023.1      1023.3        7        5    10.1
## 143          68          43      1021.8      1016.7        7        7    10.2
## 144          89          74      1009.9      1009.2        7        6     8.2
## 145          83          80      1021.6      1020.3        2        7    10.9
## 146          60          54      1004.2      1006.9        4        6    13.9
## 147          76          66      1015.9      1013.4        1        7     8.0
## 148          89          73      1025.3      1026.6        7        6    12.9
## 149          80          82      1016.6      1014.7       NA        8    14.1
## 150          79          68      1022.9      1022.6        7        6     7.1
## 151          65          61      1015.9      1014.6        7        7     7.6
## 152          74          84      1025.0      1022.6        7        7     9.8
## 153          63          54      1011.5      1002.5        6        7    11.7
## 154          62          74      1003.4      1003.0        5        7    10.1
## 155          71          75      1018.3      1015.5        5        8     9.4
## 156          73          90      1023.8      1023.4        7        7     6.0
## 157          83          92      1032.6      1032.0        8        8     9.7
## 158          87          70      1027.2      1021.9        7        7     7.5
## 159          73          35      1011.6      1012.7        7        5    12.2
## 160          87          44      1012.6      1012.4        7        7     8.2
## 161          72          76      1023.5      1024.9        1        6    12.2
## 162          68          74      1016.1      1014.0        7        8    10.9
## 163          73          49      1019.0      1018.8        7        7     9.4
## 164          65          37      1021.5      1018.6        6        4     8.0
## 165          90          87      1016.1      1009.8        8        7     7.4
## 166          79          89      1003.3       998.4        7        8    10.1
## 167          74          68      1010.2      1012.7        5        7    11.3
## 168          78          78       999.9      1001.6        7        7    11.5
## 169          71          46      1011.5      1014.5        6        4     9.8
## 170          59          41      1014.4      1010.7        3        7    10.5
## 171          57          48      1009.6      1003.7        3       NA    10.8
## 172          56          55      1021.7      1015.0        7        8    12.4
## 173          90          84      1014.1      1014.3        8        8    11.7
## 174          73          48      1021.9      1015.7        6        7     9.0
## 175          87          71       997.3       990.8        8        6    16.5
## 176          65          56      1008.9      1011.4        6        7    12.3
## 177          56          48      1018.8      1018.8        4        7    10.8
## 178          63          51      1011.5      1005.8        5        6    13.8
## 179          56          80      1014.3      1013.8        6        7    12.1
## 180          77          64      1021.3      1019.8       NA       NA    10.8
## 181          56          76      1010.7      1010.9        7        7    15.3
## 182          47          46      1014.8      1014.5        7        7    11.9
## 183          54          47      1021.8      1018.2        7        5    18.6
## 184          73          66      1016.4      1011.9        3        7    15.6
## 185          55          54      1023.0      1019.8        7        7    20.0
## 186          91          92      1017.4      1015.0        8        8    14.6
## 187          76          41      1012.0      1006.3        7        6    13.0
## 188          92          87       993.4       992.4        8        8    12.3
## 189          77          81      1006.0      1009.0       NA       NA     6.9
## 190          60          39      1020.1      1019.8        7        7    12.1
## 191          49          30      1017.1      1013.2        1        5    20.8
## 192          92          55      1017.9      1020.0       NA       NA    12.8
## 193          40          47      1015.1      1014.3        6        7    18.5
## 194          52          33      1013.3      1008.7        3        5    20.9
## 195          82          96      1006.2      1005.4       NA       NA    19.8
## 196          94          51      1007.7      1011.8       NA       NA    12.0
## 197          78          77      1018.4      1016.9       NA       NA    13.4
## 198          68          47      1021.8      1021.3        7        7    12.1
## 199          44          46      1006.2      1004.3        7        6    25.4
## 200          96          94      1015.0      1014.7       NA       NA    15.2
## 201          78          69      1014.1      1013.5       NA       NA    15.7
## 202          58          80      1015.3      1018.0        7        8    17.3
## 203          49          35      1017.8      1016.1        7        7    25.3
## 204          89          76      1016.0      1016.6        7        8    19.8
## 205          80          76      1017.1      1013.4        7        5    18.2
## 206          85          86      1009.5      1007.7       NA       NA    19.6
## 207          76          55      1015.7      1013.1        7        7    19.4
## 208          84          81      1015.0      1013.5        8        7    19.5
## 209          67          45      1012.0      1007.7        7        7    22.2
## 210          52          85      1007.3      1006.3        7        7    25.4
## 211          67          69      1003.4      1003.8        7        8    25.3
## 212          60          46      1010.2      1007.0        4        7    19.2
## 213          49          81      1005.0      1006.9       NA       NA    16.4
## 214          49          28      1003.1       999.4        2        7    17.7
## 215          86          57      1001.7      1002.5       NA       NA    12.4
## 216          49          44       996.5       994.4       NA       NA    15.9
## 217          65          50      1010.3      1013.2        7        7    14.9
## 218          88          75      1015.7      1012.4       NA       NA    20.1
## 219          87          72      1011.2      1008.9       NA       NA    22.6
## 220          88          68      1004.0      1002.6        7        7    22.6
## 221          75          91      1007.8      1004.5       NA        8    26.4
## 222          87          68      1001.4      1004.0        8        4    20.5
## 223          80          51      1009.9      1006.0       NA       NA    21.1
## 224          55          40      1008.8      1006.0        3        7    18.1
## 225          89          58      1014.8      1013.7        8        5    18.6
## 226          53          40      1020.3      1024.2       NA       NA    14.8
## 227          57          45      1026.0      1024.2        3        1    15.0
## 228          72          52      1016.8      1013.3        7        7    20.9
## 229          70          55      1023.0      1023.0       NA       NA    14.7
## 230          64          48      1017.0      1013.1        7        7    23.4
## 231          54          41      1009.2      1012.9       NA       NA    20.3
## 232          73          54      1016.1      1013.8        7        7    17.4
## 233          80          67      1012.6      1011.5        7        8    21.3
## 234          69          87      1016.5      1015.6       NA       NA    24.4
## 235          71          51      1016.2      1013.0       NA       NA    14.0
## 236          81          82      1003.3      1004.3        7        8    16.5
## 237          76          72      1018.7      1016.7       NA       NA    14.4
## 238          76          74      1015.8      1015.3       NA       NA    11.8
## 239          77          47      1020.3      1015.0        7        7     7.1
## 240          71          76      1010.5      1009.1        7        7     8.4
## 241          95          91      1012.3      1010.2        8        7     8.4
## 242          77          88      1012.5      1011.1       NA       NA    13.2
## 243          87          64      1022.9      1024.3       NA       NA     8.4
## 244          60          67      1010.6      1006.1       NA       NA    16.9
## 245          88          85      1001.2      1001.3        7        7    14.5
## 246          73          54      1010.2      1012.5        7        5    13.2
## 247          70          77      1020.8      1018.7        7        7    11.5
## 248          59          33      1014.8      1009.4       NA       NA     9.0
## 249          61          58      1014.0      1013.5        7        6     9.3
## 250          72          67      1020.8      1020.4       NA       NA    12.0
## 251          78          56      1021.3      1016.6        7        7     6.3
## 252          78          60      1013.4      1009.6       NA       NA    11.7
## 253          75          58      1008.8      1003.7        6        7    12.0
## 254          63          70       999.7      1002.6        4        6     9.1
## 255          61          65      1004.7      1005.5        7        7    10.7
## 256          65          59      1005.5      1001.7        6        7    10.9
## 257          76          55      1022.3      1022.8       NA       NA     9.1
## 258          82          81      1019.3      1019.1       NA       NA    10.5
## 259          75          69      1020.3      1017.8       NA       NA    10.7
## 260          90          70      1018.1      1014.9       NA       NA     9.2
## 261          91          78      1015.7      1015.1        8        6    10.3
## 262          84          56      1014.5      1011.8       NA       NA     8.4
## 263          84          80      1009.4      1005.9        7        7     8.9
## 264          82          87      1008.6      1008.6        7        8     9.9
## 265          79          72      1022.5      1019.3        8       NA    10.2
## 266          62          85      1005.5      1003.8        7        7    14.8
## 267          78          67      1007.8      1007.3        8        7    10.0
## 268          64          39      1022.9      1019.0       NA       NA    10.0
## 269          90          46      1015.1      1015.3       NA       NA     8.2
## 270          38          21      1008.5      1000.5        3       NA    20.4
## 271          35          70      1001.3       997.6        7        7    22.3
## 272          86          61       992.9       993.4        7        7    12.1
## 273          65          41      1022.4      1021.6       NA       NA    12.5
## 274          73          39      1009.4      1010.5       NA       NA    13.7
## 275          62          64      1011.1      1009.1        7        7    10.2
## 276          57          34      1017.9      1021.7       NA       NA    12.6
## 277          32          26      1021.4      1018.7        5        7    22.8
## 278          88          28      1018.7      1013.1       NA       NA    13.8
## 279          83          93      1007.6      1011.2        8        8    18.3
## 280          84          72      1016.1      1020.4       NA       NA    11.7
## 281          54          56      1016.5      1016.7        6        7    14.6
## 282          74          46      1013.5      1009.5        6        3    16.8
## 283          63          48      1007.7      1004.8        7        5    22.9
## 284          70          31      1012.8      1010.5       NA       NA    17.4
## 285          56          26      1015.3      1012.4        0        5    18.2
## 286          63          28      1013.5      1012.9       NA       NA    15.7
## 287          78          52      1011.4      1011.7       NA       NA    15.3
## 288          34          15      1005.8      1003.7        7        7    27.7
## 289          80          78      1008.2      1015.3        7        7    16.1
## 290          75          55      1008.0      1007.5       NA       NA    15.7
## 291          52          40      1010.2      1009.7        7        7    15.4
## 292          40          51      1009.7      1006.5       NA       NA    24.6
## 293          55          45      1014.3      1014.1       NA       NA    17.3
## 294          59          50      1012.0      1011.1        7        7    26.4
## 295          83          48      1000.6       999.6       NA       NA    21.9
## 296          46          36      1009.2      1008.3        6        7    18.5
## 297          49          41      1011.9      1009.6        2        7    16.7
## 298          62          42      1006.8      1012.9        7        6    14.5
## 299          68          33      1007.1      1000.9       NA       NA    24.6
## 300          83          51       992.4       990.6        7        5    23.7
## 301          32          34       994.2       991.8       NA       NA    26.9
## 302          70          81      1017.0      1016.2       NA       NA    18.5
## 303          63          61      1013.8      1012.0        7        6    22.9
## 304          50          43      1013.1      1009.7       NA       NA    26.8
## 305          91          88      1011.6      1011.9        8        7    22.0
## 306          59          55      1015.7      1011.7        7        7    19.0
## 307          87          39      1007.6      1007.7       NA       NA    18.9
## 308          60          37      1014.3      1011.0        6        7    21.7
## 309          74          69      1010.1      1007.8        7        7    22.1
## 310          78          45      1025.7      1023.6       NA       NA    16.7
## 311          68          68      1004.8      1008.2        7        5    18.1
## 312          74          47      1018.7      1021.0       NA       NA    13.3
## 313          72          57      1017.9      1014.3        7        7    18.7
## 314          80          52      1007.8      1003.9       NA       NA    17.4
## 315          62          72      1008.0      1007.4        7        7    16.8
## 316          92          69      1016.7      1017.2       NA       NA    11.2
## 317          53          44      1025.5      1024.2       NA       NA    13.6
## 318          55          42      1021.0      1017.2        7        6    16.7
## 319          91          55      1024.2      1023.9        8        6    12.1
## 320          75          84      1020.6      1019.1        7        8    11.1
## 321          79          43      1018.4      1016.6       NA       NA    11.2
## 322          82          80      1017.5      1019.0       NA       NA    10.5
## 323          88          65      1026.5      1026.4        7        7    12.0
## 324          74          42      1027.6      1024.8       NA       NA     8.8
## 325          53          65      1016.1      1014.5        3        7    11.8
## 326          73          58      1024.6      1024.7       NA       NA    11.3
## 327          86          65      1018.2      1014.3       NA       NA     9.8
## 328          92          89      1007.4      1006.8        7        8    12.2
## 329          99          71      1026.8      1023.3       NA       NA     5.7
## 330          75          82      1018.1      1019.3       NA       NA    12.2
## 331          56          56      1018.3      1010.4        6        7     9.0
## 332          89          86      1008.0      1002.3        8        8     9.6
## 333          67          55      1027.5      1026.8       NA       NA    11.5
## 334          75          89      1028.3      1028.1        6        7    12.5
## 335          76          92      1012.7      1012.0       NA       NA     7.3
## 336          87          63      1020.8      1022.0        7        7     9.2
## 337          90          67      1024.5      1023.7        7        6    10.5
## 338          74          69      1017.5      1010.8        8       NA    12.2
## 339          78          72      1011.8      1007.6       NA       NA    12.1
## 340          61          53      1017.3      1015.9       NA       NA     8.8
## 341          65          43      1021.5      1017.8        2        7    12.8
## 342          68          53      1017.6      1013.2        7        7    11.3
## 343          77          67      1007.8      1006.5        3        6     9.9
## 344          86          65      1027.4      1026.7       NA       NA     8.2
## 345          72          44      1008.6      1005.7       NA       NA    10.9
## 346          52          80      1014.5      1012.8        7        7    10.6
## 347          68          63      1018.1      1018.9        3        7     9.3
## 348          85          63      1030.5      1028.0       NA       NA    11.0
## 349          51          53      1016.6      1013.8        7        7    12.2
## 350          77          53      1015.3      1012.0        6        7     9.2
## 351          70          47      1011.6      1006.4        4        7     9.5
## 352          60          51      1023.3      1021.4       NA       NA    10.2
## 353          55          51      1000.5       998.7        2        6    14.5
## 354          49          31      1006.2      1002.9        4        2    13.8
## 355          56          70      1010.5      1012.5        3        7     9.2
## 356          60          41      1003.1      1002.2        7       NA    15.1
## 357          70          38      1025.6      1023.8       NA       NA    11.8
## 358          49          45      1016.1      1010.4        2        7    15.7
## 359          66          52      1020.7      1018.0       NA       NA    11.6
## 360          78          82      1016.2      1013.4        7        7    12.5
## 361          73          28      1007.6      1007.6       NA       NA    13.3
## 362          68          61       997.6       995.9        7        7    16.5
## 363          49          58      1008.0      1010.9       NA       NA     9.5
## 364          76          62      1020.4      1019.6       NA       NA     9.6
## 365          64          36      1015.1      1012.2        2        6    11.9
## 366          71          36      1012.6      1009.1        6        7     9.9
## 367          68          38      1025.2      1021.5       NA       NA    12.2
## 368          54          64      1011.5      1009.1        7        7    17.2
## 369          59          27      1017.5      1016.0       NA       NA    13.9
## 370          50          51      1005.9      1010.2        5        7    19.9
## 371          64          50      1025.5      1023.4       NA       NA    12.7
## 372          27          24      1010.4      1009.0        6        7    25.6
## 373          64          53      1009.6      1009.4       NA       NA    20.1
## 374          76          65      1011.5      1009.5        8        8    16.2
## 375          49          23      1024.8      1020.0       NA       NA    17.2
## 376          72          53      1016.7      1014.8        7        6    15.9
## 377          96          64      1015.7      1014.5        8        6    16.9
## 378          67          54      1010.6      1009.2       NA       NA    18.8
## 379          65          40      1022.9      1023.9       NA       NA    13.7
## 380          93          55      1023.9      1023.0        7       NA    13.9
## 381          40          21      1009.1      1005.7        6        7    24.3
## 382          69          44      1016.2      1012.2       NA       NA    14.1
## 383          50          32      1022.3      1019.7       NA       NA    20.4
## 384          74          79      1024.6      1024.3        7        8    16.7
## 385          66          53      1012.5      1008.7       NA       NA    17.4
## 386          93          52      1019.4      1020.2        8        7    13.3
## 387          65          34      1013.6      1008.0       NA       NA    10.9
## 388          87          78      1007.0      1006.9        7        7    12.4
## 389          74          44      1021.2      1018.4       NA       NA    13.9
## 390          66          79      1021.5      1021.6        7        6    12.9
## 391          52          55      1027.3      1025.4       NA       NA    13.2
## 392          56          71      1013.0      1010.7        7        7    15.3
## 393          68          67      1011.4      1009.4        3        7     9.6
## 394          72          59      1007.3      1002.9        5        7    11.5
## 395          72          81      1007.1      1008.8        7        7    12.8
## 396          70          79      1016.0      1013.5        7        7    12.3
## 397          71          37      1026.0      1023.0        7        8    12.1
## 398          69          88      1023.0      1021.7        8        8    15.1
## 399          92          69      1018.0      1019.9       NA       NA    11.1
## 400          70          51      1017.2      1014.1        7        6    13.3
## 401          82          88      1012.2      1008.2        8        8    11.4
## 402          88          91      1008.9      1009.0        8        8    12.8
## 403          78          82      1021.7      1018.9       NA       NA    10.3
## 404          86          82      1016.1      1014.3        7        7     8.8
## 405          63          52      1023.5      1021.0        7        7    14.4
## 406          81          60      1025.3      1024.1       NA       NA     7.1
## 407          74          70      1019.9      1016.4       NA       NA    14.9
## 408          63          47      1011.4      1005.6        6        7    18.0
## 409          76          62      1011.4      1011.2       NA       NA     6.4
## 410          77          44      1015.0      1015.2        7        7     8.0
## 411          43          40      1020.8      1015.7       NA       NA    13.6
## 412          76          48      1017.9      1015.1        1        2    13.4
## 413          72          71      1013.5      1012.6       NA       NA     9.4
## 414          67          59      1012.7      1008.4        6        7    12.3
## 415          67          53      1011.5      1007.7        7        7     9.7
## 416          80          46      1017.7      1016.6        3        5     8.9
## 417          63          39      1000.3      1004.2        6        3    13.9
## 418          58          80      1003.7      1005.3        7        7    12.1
## 419          60          42      1009.0      1006.4        5        7    11.2
## 420          45          32      1011.7      1005.1        8        7    18.7
## 421          53          90      1022.9      1024.0        8        8    19.8
## 422          51          44      1010.7      1011.1        5        7    13.4
## 423          87          37      1017.5      1017.7        7        3     9.5
## 424          66          39      1016.5      1012.8       NA       NA    14.0
## 425          76          76      1008.5      1004.5        7        7    14.6
## 426          69          48       999.9       995.4        7        7    15.5
## 427          63          44      1006.1      1005.2        7        7    12.1
## 428          66          47      1012.3      1009.5       NA       NA    14.4
## 429          39          26      1004.4      1004.4       NA       NA    20.4
## 430          59          36      1002.4      1010.7        6        6    13.2
## 431          49          42      1014.9      1011.0       NA       NA    14.3
## 432          41          32      1005.8      1002.4        7        7    17.9
## 433          54          66      1006.4      1000.8        7        7    12.0
## 434          57          60      1009.1      1008.0       NA       NA    14.5
## 435          81          89      1003.4      1007.0        7        7    16.6
## 436          74          54      1002.2      1003.8       NA       NA    13.8
## 437          68          73      1019.1      1020.0        6        6    10.3
## 438          35          11      1009.1      1002.2        7        7    15.5
## 439          72          82      1013.6      1008.6        8        8    13.3
## 440          93          92      1005.1      1011.5        8        8    13.9
## 441          74          52      1024.6      1022.5       NA       NA    12.3
## 442          76          60      1015.6      1013.2        8        7    13.1
## 443          54          44      1017.5      1020.9       NA       NA    14.6
## 444          49          53      1022.5      1021.4       NA       NA    14.2
## 445          68          81      1017.7      1015.1        7        8    14.9
## 446          94          85      1013.0      1013.4        8        8    10.8
## 447          93          60      1010.1      1011.0       NA       NA    13.2
## 448          36          79      1004.4      1007.2        7        8    24.0
## 449          67          63      1010.1      1008.1        3        7    20.5
## 450          72          82      1000.6      1001.8        8        8    20.9
## 451          35          31      1012.0      1007.8       NA       NA    23.3
## 452          46          35      1007.3      1007.5       NA       NA    15.2
## 453          53          51      1009.0      1009.2        6       NA    16.0
## 454          87          57      1008.0      1005.4       NA       NA    18.9
## 455          96          73      1011.1      1014.1        8        7    14.9
## 456          91          NA      1010.1      1003.7       NA       NA    21.9
## 457          49          23      1006.8      1001.6       NA       NA    16.9
## 458          35          16      1014.7      1010.9        1       NA    31.8
## 459          58          47      1020.3      1014.4        0        1    17.3
## 460          24          15      1013.3      1008.2        1        1    29.7
## 461          89          51      1007.4      1009.5       NA       NA    17.5
## 462          70          42       999.0       996.9        5        7    19.0
## 463          48          35      1019.3      1015.7        7        7    23.9
## 464          60          34      1005.8      1005.5       NA       NA    14.4
## 465          74          49      1018.9      1019.2       NA       NA    14.1
## 466          80          50      1025.1      1021.7        3        7    17.3
## 467          93          54      1017.4      1013.6        8        7    17.8
## 468          54          86      1020.1      1019.1        8        8    20.1
## 469          91          93      1019.7      1016.9        8        8    17.4
## 470          95          89      1013.4      1009.1        8        8    17.5
## 471          48          43      1019.4      1015.8       NA       NA    14.3
## 472          83          75      1015.5      1014.3        8        7    13.3
## 473          67          86      1009.8      1007.7        8        8    19.6
## 474          78          81      1009.5      1011.5       NA       NA    10.2
## 475          60          58      1025.5      1024.4        7        7    12.8
## 476          84          63      1024.4      1024.4       NA       NA    12.8
## 477          73          86      1019.7      1018.8        6        6    16.3
## 478          62          60      1017.7      1014.4        7        7    17.6
## 479          73          55      1005.7      1001.2        7        7    17.5
## 480          93          93      1016.7      1016.7       NA       NA    13.8
## 481          84          67      1019.8      1017.6        7        7    12.6
## 482          93          83      1017.6      1017.5        8        7    13.6
## 483          78          60      1024.2      1023.0        7        7    12.5
## 484          71          58      1018.1      1014.7        8        7    12.3
## 485          87          62      1019.0      1018.6       NA       NA    10.6
## 486          87          78      1018.9      1018.3        7        7    10.7
## 487          67          63      1001.7       997.3        4        6    13.2
## 488          79          57       994.5      1001.5        8        6     8.7
## 489          75          79      1001.8      1006.2       NA       NA    10.0
## 490          68          81       997.8       996.6        7        8     9.5
## 491          77          56      1031.7      1031.1       NA       NA     7.0
## 492          64          62      1019.5      1013.7        7        7    10.3
## 493          60          55      1009.1      1008.5        3        6     9.3
## 494          76          51      1025.0      1020.6       NA       NA     9.7
## 495          61          43      1000.8       996.4        1        7    14.8
## 496          70          33      1034.2      1031.0       NA       NA     4.4
## 497          80          77      1030.8      1029.3        8        7    11.5
## 498          74          61      1024.3      1024.9       NA       NA    10.1
## 499          75          76      1020.9      1020.1        7        8    12.0
## 500          69          40      1026.9      1025.2       NA       NA    12.8
## 501          45          81      1008.8      1008.6        7        8    15.2
## 502          67          59      1005.0      1002.0        5        7    16.2
## 503          53          35      1010.9      1010.5        2        7    14.3
## 504          78          83      1009.7      1010.3        7        7    13.8
## 505          64          65      1022.7      1022.7        7        7    10.9
## 506          39          47      1016.5      1012.9        6       NA    20.5
## 507          47          26      1008.9      1003.6       NA       NA    18.1
## 508          70          43      1008.9      1003.7       NA       NA    12.5
## 509          70          34      1010.7      1004.8       NA       NA    14.4
## 510          61          46      1012.0      1013.0        7        7    12.1
## 511          63          53      1019.2      1019.9        7        6    13.2
## 512          70          48      1014.2      1012.1       NA       NA    14.5
## 513          93          51      1005.1      1008.4        7        6    13.9
## 514          56          35      1017.9      1014.1       NA       NA    14.7
## 515          91          59      1009.0      1009.8       NA       NA    12.8
## 516          66          49      1012.5      1010.2       NA       NA    19.6
## 517          57          32      1018.4      1018.4       NA       NA    15.9
## 518          79          79      1013.6      1012.9        8        8    18.3
## 519          92          80      1008.9      1007.7       NA       NA    14.1
## 520          40          30      1005.8      1005.3       NA       NA    18.9
## 521          72          64      1013.0      1009.5        7       NA    19.9
## 522          63          49      1010.0      1007.3       NA       NA    18.3
## 523          30          17      1012.1      1006.9       NA       NA    30.5
## 524          50          34      1016.3      1011.5        7        7    24.4
## 525          72          72      1015.9      1014.0        8        5    22.5
## 526          98          93      1013.0      1010.1        7        7    20.9
## 527          49          76      1005.0      1009.7        3        7    26.7
## 528          55          36      1009.2      1004.6        6        7    18.8
## 529          72          48      1016.7      1017.7        4        6    12.3
## 530          46          34      1018.6      1012.8        2        5    21.7
## 531          79          72      1007.2      1005.1        7        7    11.7
## 532          82          60      1015.1      1018.0        8        7    14.9
## 533          49          37      1026.1      1022.2        3        7    21.7
## 534          94          76      1020.8      1019.8        8        8    17.1
## 535          93          52      1020.7      1014.7        7        7    16.6
## 536          92          75      1008.1      1006.9        7        7    16.4
## 537          65          72      1009.9      1015.0        7        4    13.2
## 538          62          51      1016.2      1012.7        7        7    15.4
## 539          68          76      1019.6      1018.4        1        7    14.2
## 540          69          50      1028.8      1028.8        1        4    10.9
## 541          90          74      1031.7      1030.1        7        6    11.0
## 542          78          63      1017.5      1012.0        7        7    13.9
## 543          72          65      1008.1      1007.9        5        4    11.8
## 544          71          48      1019.5      1019.2        2        7     9.3
## 545          84          54      1021.6      1023.6        7        5    10.9
## 546          82          57      1025.5      1021.7        7        7     8.7
## 547          86          56      1028.9      1026.9        7        7     6.6
## 548          77          63      1018.8      1013.8        1        7     9.1
## 549          67          56      1017.4      1015.0        7        7     9.3
## 550          74          59      1022.4      1021.1        7        7    10.8
## 551          60          92      1013.2      1007.5        4        7     9.0
## 552          56          54      1023.1      1018.0        7        7    10.9
## 553          75          55      1007.7      1005.5        4        6    10.6
## 554          82          77      1017.5      1019.2        6        5     9.4
## 555          57          90      1012.9      1011.5        7        7    10.2
## 556          72          53      1016.4      1012.1        7        5    11.1
## 557          70          71      1017.1      1020.2        3        5    12.5
## 558          90          55      1022.2      1015.6        7        7     6.2
## 559          89          84      1017.8      1011.4        7        8     4.3
## 560          76          54      1003.7      1001.7        7        6    10.0
## 561          70          79      1004.8      1008.9        5        6     9.4
## 562          59          44      1013.7      1012.7        1        7    12.7
## 563          84          43      1017.8      1017.1        7        7    11.7
## 564          53          39       997.5       999.0        1        3    13.4
## 565          77          47      1002.3      1000.9        8        7     9.5
## 566          64          75      1009.2      1013.1        6        7     9.6
## 567          89          64      1026.2      1026.5        7        6     7.2
## 568          82          61      1017.1      1013.8        8        7     7.3
## 569          65          48      1018.1      1015.0        7        7    13.2
## 570          56          45      1025.0      1021.5        7        7    12.4
## 571          57          45      1008.4      1005.2        5        4     9.0
## 572          64          54      1018.4      1017.3        3        7    12.4
## 573          54          53      1022.3      1021.9        5        6    10.3
## 574          60          59      1009.6      1006.1        8        7    15.2
## 575          62          69      1003.8      1006.2        7        7    14.9
## 576          58          82      1018.5      1016.0        7        6    13.5
## 577          56          40       999.9       997.9        2        5    14.9
## 578          43          55      1013.2      1013.2        8        5    19.1
## 579          40          44      1010.7      1008.2        6        1    20.9
## 580          43          31      1010.2      1003.9        7        7    17.3
## 581          45          71      1015.5      1015.3        7        7    23.8
## 582          74          61      1017.6      1014.8        7        7    15.0
## 583          63          25      1004.3       999.0        1        1    19.0
## 584          62          55      1006.2      1009.4        3        7    12.6
## 585          78          66      1019.3      1017.9        7        7    14.7
## 586          79          56      1017.2      1014.8        7        7    12.7
## 587          66          60      1015.9      1016.5        7        7    13.8
## 588          29          30      1011.5      1009.6        6        7    27.5
## 589          99          87      1010.8      1010.1        7        7    19.0
## 590          64          46      1016.7      1014.8        1        7    21.8
## 591          70          28      1014.3      1010.6        7        7    22.5
## 592          88          62      1011.8      1011.1        7        7    20.2
## 593          44          32      1011.6      1007.9        6        7    29.0
## 594          92          98      1006.3      1006.7        7        7    21.8
## 595          97          93      1006.2      1004.9        7        8    15.1
## 596          79          64      1010.0      1011.9        7        7    13.2
## 597          70          67      1015.3      1014.7        8        8    15.9
## 598          65          48      1004.5      1002.7        7        8    16.9
## 599          41          29       999.6       995.5        7        6    29.6
## 600          78          85      1010.7      1007.3        7        7    19.5
## 601          84          80      1004.2      1003.1        7        8    23.8
## 602          57          85      1005.6      1004.5        4        8    18.1
## 603          81          69      1011.2      1009.2        8        7    22.5
## 604          49          66      1006.6      1005.8        7        7    29.5
## 605          62          57      1023.4      1022.0        7        7    17.4
## 606          52          84      1013.5      1010.7        7        7    22.7
## 607          51          42      1001.3       999.3        7        4    22.0
## 608          63          72      1008.4      1010.1        4        7    13.1
## 609          65          54       997.4       994.9        7        2    13.6
## 610          74          78      1002.3      1005.0        7        7    14.2
## 611          44          26      1011.8      1006.5        7        7    18.3
## 612          68          68      1010.4      1015.4        7        7    12.4
## 613          68          48      1020.3      1015.7        4        7    13.6
## 614          64          57      1010.8      1008.4        3        5    10.5
## 615          96          85      1010.1      1011.3        7        8    11.1
## 616          70          75      1023.0      1023.5        5        7    14.3
## 617          76          63      1026.4      1027.1        7        7    12.7
## 618          81          66      1023.1      1022.4        3        3    14.9
## 619          76          80      1022.9      1021.5        7        7    14.0
## 620          78          73      1024.0      1023.8        8        8    14.8
## 621          71          44      1023.7      1021.6        2        7    10.1
## 622         100          73      1024.1      1023.5        2        4     7.5
## 623          80          89      1019.3      1016.8        8        7    12.6
## 624          60          66      1008.7      1005.7        7        7    11.6
## 625          75          64      1009.2      1007.5        3        7    10.6
## 626          64          53      1008.6      1009.1        2        2    12.1
## 627          72          52      1013.5      1011.2        2        7     8.4
## 628          94          88      1011.9      1015.2        8        6     9.6
## 629          66          44      1005.8      1007.7        7        3    12.5
## 630          77          70      1018.3      1020.0        7        7    11.4
## 631          58          45      1006.1       998.8        1        6    10.7
## 632          53          42      1008.1      1004.5        7        6    10.6
## 633          74          60      1008.6      1004.5        1        4    10.9
## 634          71          47      1013.0      1008.8        4        7    12.3
## 635          66          51      1011.9      1008.4        1        2    10.6
## 636          37          43      1006.0       999.9        7        7    15.6
## 637          71          80      1008.3      1010.4        4        7    11.9
## 638          44          38      1012.3      1006.6        5        4    15.3
## 639          94          45      1006.6      1005.9        7        7     8.5
## 640          64          41      1014.0      1010.5        4        3    10.6
## 641          65          59      1008.5      1008.8        1        6    10.6
## 642          76          64      1018.6      1022.8        7        6     7.1
## 643          67          77      1024.3      1020.1        7        7     8.9
## 644          87          56      1018.6      1017.4        1        7     7.7
## 645          59          72      1017.3      1013.8        7        7     8.9
## 646          65          67       999.8       997.7        8        7    12.3
## 647          68          81      1010.8      1012.9        2        8    12.4
## 648          56          54      1011.6      1006.2        6        7    15.8
## 649          77          52      1003.1      1008.6        8        5    10.2
## 650          31          28      1010.6      1007.1        5        7    14.6
## 651          66          73      1015.7      1015.5        7        7    13.1
## 652          61          60      1013.2      1012.2        7        7    21.0
## 653          81          48      1013.5      1010.9        6        6    17.7
## 654          64          31      1015.0      1009.8        6        7    17.8
## 655          90          74      1014.7      1014.8        7        7    11.8
## 656          59          53      1014.7      1011.4        8        7    14.5
## 657          79          44      1005.9      1003.4        8        7    17.3
## 658          98          73      1001.9      1002.9        8        4    18.5
## 659          55          58      1009.9      1010.5        1        7    13.4
## 660          50          29      1011.1      1007.4        7        7    22.3
## 661          35          40      1006.4      1001.0        7        8    26.8
## 662          68          44      1002.5       998.3        5        6    14.1
## 663          57          67       996.2       997.2        7        7    12.6
## 664          86          91      1005.1      1005.3        7        7    11.2
## 665          57          27      1009.9      1002.4        1        2    17.3
## 666          40          36      1014.9      1014.1        7        7    26.7
## 667          67          27      1009.9      1004.9        5        2    22.0
## 668         100          74       998.5       997.2        8        7    17.0
## 669          85          76      1003.1      1003.6        7        7    17.4
## 670          98          61      1005.0      1003.4        7        6    19.3
## 671          72          58      1005.7      1005.1        7        7    18.6
## 672          86          77      1010.2      1008.6        7        7    17.8
## 673          40          36      1004.9      1005.4        7        6    27.5
## 674          63          58      1013.5      1013.4        7        7    18.0
## 675          50          89      1008.2      1008.8        7        7    27.1
## 676          68          25      1008.6      1001.5        2        6    21.3
## 677          75          37      1014.1      1009.2        5        6    22.3
## 678          55          45       999.4      1003.0        7        7    16.7
## 679          55          41       993.2       997.9        7        7    20.7
## 680          72          66      1013.2      1008.2        7        7    20.4
## 681          66          53      1014.1      1017.4        3        5    13.8
## 682          88          66      1015.4      1011.7        8        2    20.1
## 683          61          37      1009.5      1004.7        8        1    22.3
## 684          35          21      1006.1      1000.3        7        7    21.5
## 685          80          50      1009.9      1009.9        7        3     9.5
## 686          60          40      1014.1      1010.6        7        4    17.2
## 687          58          53      1018.1      1020.3        1        7    12.9
## 688          75          41      1022.4      1017.6        4        1    14.0
## 689          46          58      1012.0      1012.6        7        4    20.2
## 690          72          66      1019.4      1020.5        2        4    14.1
## 691          80          46      1014.6      1008.7        1        2    10.6
## 692          62          47      1013.2      1009.1        6        7    13.4
## 693         100          77      1011.8      1014.5        7        7    11.8
## 694          47          50      1019.7      1014.0        7        5    16.1
## 695          69          53      1014.0      1010.2        7        7    15.6
## 696          64          54      1014.5      1009.9        1        7    11.2
## 697          76          61      1010.3      1004.8        7        7     9.7
## 698          62          63      1002.9      1005.5        3        3     8.9
## 699          71          63      1021.3      1022.2        3        7     8.5
## 700          99          80      1027.1      1027.4        7        7    11.8
## 701          79          67      1028.3      1022.7        7        7    11.3
## 702          97          91      1020.0      1021.6        8        7     9.3
## 703          76          48      1022.0      1018.0        3        3    12.1
## 704          76          83      1013.8      1009.8        8        8    15.6
## 705          72          50      1015.9      1014.3        3        1    11.5
## 706          72          56      1018.3      1015.8        7        7    13.0
## 707          86          67      1023.2      1021.5        7        6    10.4
## 708          78          70      1026.2      1025.9        5        7     7.6
## 709          95          75      1026.6      1024.8        7        7     7.9
## 710          93          78      1031.4      1029.9        7        7     7.8
## 711          86          85      1014.6      1006.0        7        7    14.1
## 712          71          61      1028.7      1025.2        7        7    12.4
## 713          71          59      1012.5      1004.4        2        7    11.1
## 714          67          84      1005.9      1005.5        7        7    10.3
## 715          86          47      1005.1      1003.9        7        6    11.9
## 716          73          74      1020.0      1015.6        7        7     9.8
## 717          83          70      1022.3      1021.3        6        7    10.0
## 718          75          55      1018.4      1015.4        7        5    10.1
## 719          73          53      1014.3      1009.8        0        1    10.0
## 720          78          46      1010.7      1009.0        6        7    10.6
## 721          69          72      1021.2      1020.2        7        8    11.6
## 722          61          63      1011.0      1007.2        5        6    10.8
## 723          78          43      1000.8       997.9        7        7     9.2
## 724          69          74       996.3      1001.2        3        7     9.1
## 725          89          58      1004.5      1004.2        7        3     7.2
## 726          85          85      1007.0      1011.6        7        6     6.4
## 727          56          89      1012.8      1014.2        7        7    11.7
## 728          42          66      1006.6      1004.6        1        8    16.4
## 729          77          49      1019.8      1018.3        3        3    13.1
## 730          51          44      1016.3      1010.9        0        7    11.3
## 731          61          94      1020.8      1019.8        7        8    12.0
## 732          49          42      1017.7      1013.8        7        7    14.2
## 733          81          51      1015.5      1014.0        7        7    12.6
## 734          87          36      1014.8      1009.8        1        7    11.3
## 735          71          83      1016.6      1013.1        6        8    11.0
## 736          74          66      1022.6      1024.7        7        4     8.7
## 737          71          47      1027.1      1022.9        1        0    12.5
## 738          58          48      1018.5      1014.4        7        7    15.0
## 739          79          51      1007.0      1010.1        7        3    14.6
## 740          52          40      1023.4      1021.5        1        7    11.5
## 741          67          88      1023.8      1025.3        6        7    10.8
## 742          75          79      1024.7      1022.2        7        7    12.7
## 743          62          51      1014.9      1012.8        7        7    12.4
## 744          83          62      1016.0      1020.2        7        6    10.0
## 745          73          53      1010.8      1007.8        7        7    14.1
## 746          60          51      1005.8      1004.1        8        6    16.8
## 747          71          64      1002.9      1007.4        4        5    11.3
## 748          58          51      1015.9      1016.4        7        7    13.1
## 749          34          21      1010.1      1006.0        7        7    26.5
## 750          94          98      1009.8      1008.2        7        8    17.0
## 751          86          76      1011.7      1011.6        7        7    17.3
## 752          64          76      1015.6      1015.0        2        7    14.2
## 753          54          79      1004.4      1002.1        7        7    13.8
## 754          73          51      1003.9      1007.6        7        5    12.4
## 755          65          46      1008.3      1009.7        7        7    13.8
## 756          27          39      1008.2      1007.8        3        7    23.7
## 757          81          61      1012.7      1011.0        7        6    15.6
## 758          58          75      1003.3       998.7        7        7    12.6
## 759          27          13      1005.8      1000.1        6        5    33.1
## 760          43          73      1008.1      1014.5        0        7    25.5
## 761          89          64      1023.8      1023.7        8        8    13.0
## 762         100          85      1019.7      1018.8        8       NA    12.9
## 763          46          86      1004.7      1005.4        7        8    28.4
## 764          43          28      1008.2      1003.1       NA        4    25.1
## 765          80          87      1004.0      1003.4        5        8    21.2
## 766          46          30      1002.6       997.9        7        7    23.5
## 767          85          48       997.1       998.6        8        7    15.5
## 768          65         100      1006.7      1009.0        8        8    28.9
## 769          77          81      1007.6      1006.0        6        7    24.2
## 770         100         100      1009.8      1011.3        8        8    19.0
## 771          90          99      1005.6      1004.1        7        7    19.7
## 772          92          63      1009.0      1011.6        7        6    15.6
## 773          65          60      1015.5      1016.5        8        7    15.4
## 774          85          88      1018.7      1017.7        7        7    19.4
## 775          81          38      1011.4      1008.0        7        7    22.1
## 776          83          27      1009.6      1005.3        7        5    16.4
## 777          77          61      1016.8      1012.7        7        8    15.5
## 778         100         100      1003.4      1004.3        8        8    17.9
## 779          43          75      1012.8      1011.7        6        8    22.1
## 780          84          55      1019.3      1014.9        1        7    12.5
## 781          98          85      1008.3      1005.5        8        8    15.9
## 782          98          55      1005.7      1001.4        7        5    14.6
## 783          81          84       997.6      1001.3        8        7    14.4
## 784          70          91      1006.5      1008.2        7        8    13.5
## 785          74          59      1021.4      1021.8        2        7    13.1
## 786          78          58      1024.5      1022.8        7        7    14.1
## 787          79          53      1017.2      1010.9        7        5    17.8
## 788          64          56      1006.5      1009.0        1        3    14.2
## 789          75          37      1016.3      1012.4        3        7    12.8
## 790          75          50      1019.0      1014.9        7        7    15.7
## 791          76          52      1020.0      1014.1        7        7    11.3
## 792          83          98      1005.6      1004.9        7        7    17.5
## 793          78          75      1007.0      1005.0        7        7    10.5
## 794          80          62      1001.7       999.5        8        7     9.0
## 795          81          66      1005.8      1007.7        8        6    10.3
## 796          81          75      1007.2      1009.5        8        3    12.6
## 797          69          66      1024.0      1020.9        7        7    12.1
## 798          90          54      1025.2      1025.3        7        7    10.5
## 799          69          57      1024.4      1019.0        7        8    13.6
## 800          83          43      1013.1      1012.0        5        2    12.5
## 801          99          62      1017.0      1017.9        8        6    10.1
## 802          95          97      1018.7      1016.8        8        8    11.1
## 803          71          48      1012.9      1009.8        6        7    13.1
## 804          84          92      1005.0      1007.1        7        7     9.9
## 805          75          64      1016.0      1010.4        7        7    13.1
## 806          72          61      1025.4      1020.5        3        6    13.7
## 807          80          76      1010.8      1009.0        7        7     9.8
## 808          79          72      1019.5      1018.9        7        7    12.0
## 809          75          45      1015.3      1009.8        6        1    12.1
## 810          78          97      1017.9      1017.5        7        7     8.2
## 811          86          80      1023.9      1022.6        7        7     9.0
## 812          98          81      1031.8      1030.5        7        7     9.0
## 813         100          98      1017.5      1015.0        7        8     9.5
## 814         100          89      1018.9      1019.1        7        7     9.3
## 815          82          73      1029.3      1027.4        7        7    10.6
## 816          74          46      1017.8      1013.3        6        7    10.8
## 817          67          53      1013.0      1012.3        3        6     6.1
## 818         100          58      1020.2      1016.1        8        8     4.7
## 819          86          73      1010.9      1007.6        7        7    11.9
## 820          82          83      1012.7      1010.8        7        7    13.5
## 821          77          63      1001.2       996.9        1        6    12.6
## 822          79          88       990.4       991.0        7        7    10.0
## 823          56          51      1001.6      1000.3        1        4    10.3
## 824          82          92      1001.7      1003.0        7        7     7.0
## 825         100          74      1012.2      1013.4        7        7     8.2
## 826          59          46      1022.5      1013.8        7        5    11.3
## 827          50          48      1027.5      1024.1        3        7    15.5
## 828          76          69      1025.7      1019.8        8        8    13.4
## 829          63          69      1012.0      1011.5        7        7    12.5
## 830          61          41      1013.9      1009.3        4        7    11.0
## 831          85          69      1002.3      1002.2        7        7     8.6
## 832          74          74      1013.7      1014.7        7        4    10.1
## 833          77          56      1011.9      1007.0        7        7    14.5
## 834          42          34      1012.7      1006.8        7        7    21.0
## 835          59          65      1025.0      1023.6        7        8    11.1
## 836         100          90      1019.7      1015.3        7        8    11.5
## 837          76          66      1003.0      1001.4        7        7    15.0
## 838          47          44      1011.5      1009.3        7        8    22.4
## 839          57          53      1019.5      1015.9        1        7    12.3
## 840          82          83      1008.6      1006.6        8        7    14.9
## 841         100          71      1007.2      1009.3        8        7    11.9
## 842          47          85      1012.1      1013.4        7        8    22.0
## 843          60          61      1021.9      1020.4        7        7    13.2
## 844          33          49      1010.3      1009.2        7        8    26.0
## 845          74          45      1014.7      1010.5        7        7    20.6
## 846         100          79      1009.8      1012.3        7        7    17.0
## 847          73          81      1004.3      1005.6        7        8    20.0
## 848          56          32      1003.1       994.9        7        8    17.8
## 849          56          45      1001.9      1001.8        7        6    14.4
## 850          54          58      1005.1      1006.1        6        7    14.2
## 851          70          66      1005.8          NA        1        4    20.2
## 852          73          65      1010.5      1006.1        7        7    14.1
## 853          89          80      1004.4      1005.3        7        7    15.5
## 854          38          23      1005.4      1000.9        7        7    23.9
## 855          52          38      1013.3      1008.5        7        7    23.3
## 856         100          59      1007.7      1005.2        8        4    18.3
## 857          98          82      1010.0      1011.0        8        8    16.2
## 858          96          82      1012.5      1013.3        8        8    17.2
## 859          53          46      1009.0      1009.0        4        7    16.4
## 860          25          47      1001.3       999.6        5        7    30.9
## 861          58          53      1017.3      1015.1        7        8    20.5
## 862          92          92      1011.9      1009.1        8        8    18.9
## 863          62          63      1000.5       997.5        7        7    24.1
## 864          59          45       998.5       999.5        7        7    18.6
## 865          58          31      1008.7      1004.5        6        7    24.3
## 866          60          60      1017.2      1015.3        7        7    15.3
## 867          88          79      1010.4      1010.3        8        8    17.4
## 868          52          87      1007.4      1010.4        7        8    24.5
## 869          90          49      1027.4      1024.3        1        7    16.7
## 870          96          86      1022.6      1020.0        8        8    18.9
## 871          94          72      1018.8      1016.1        7        7    18.9
## 872         100          85       999.9       999.7        7        7    17.5
## 873          77          46      1013.7      1011.0        1        7    13.3
## 874          73          25      1011.0      1005.0        1        7    20.5
## 875          71          53      1007.9      1008.0        6        7    14.1
## 876          75          56      1014.8      1016.9        4        5     9.8
## 877          53          88      1011.0      1011.0        5        7    16.3
## 878          56          58      1023.2      1021.8        7        7    15.1
## 879          83          70      1027.0      1025.2        6        7    12.8
## 880          80          74      1019.6      1017.6        7        7    15.0
## 881          68          56      1010.2      1007.6        7        7    14.3
## 882          65          90      1012.5      1011.1        7        8    14.0
## 883          71          67      1014.5      1013.6        3        3    11.5
## 884          50          76      1015.3      1009.6        6        8    18.4
## 885          93          62      1015.1      1012.9        2        5    12.2
## 886          73          55      1016.7      1009.3        7        7    12.5
## 887          89          72      1005.0      1004.8        7        7     9.3
## 888          83          86      1010.7      1008.8        7        8     9.7
## 889         100          80      1016.0      1013.7        7        7     7.9
## 890          89          60      1017.5      1014.5        7        7     8.5
## 891          83          70      1010.5      1008.8        7        7     9.4
## 892         100          98      1012.6      1014.4        7        7     9.4
## 893          88          94      1010.3      1011.1        7        7    11.0
## 894          83          72      1014.6      1010.4        6        7    12.7
## 895          84          69      1014.2      1011.7        7        7    10.7
## 896          84          73      1005.0      1000.8        7        7    10.3
## 897          67          66       992.8       996.7        7        7     8.7
## 898          80          86      1005.2      1007.4        7        8    10.8
## 899          54          48      1006.1      1002.0        1        6    13.1
## 900          67          43      1016.2      1011.5        1        3    10.2
## 901          47          44      1012.2      1009.8        5        8    14.4
## 902          67          54      1011.1      1012.2        3        5    11.2
## 903          53          55      1021.5      1021.6        7        6    10.8
## 904          73          59      1023.3      1021.8        3        6    12.1
## 905          79          84      1011.4      1010.4        7        7    10.6
## 906          46          86      1012.3      1012.2        7        8    21.7
## 907          87          59      1019.6      1018.8        7        6    11.7
## 908          51          62      1005.9      1005.6        1        7    12.4
## 909          51          62      1011.9      1011.7        4        7    12.4
## 910          77          60      1015.2      1011.1        7        7    13.7
## 911          93         100      1008.5      1004.5        7        8    15.9
## 912          72          51      1005.4      1002.7        7        5    17.0
## 913          63          55       999.4       999.3        7        4    13.1
## 914          68          37      1014.8      1009.8        1        5    12.4
## 915          52          33      1012.2      1008.8        7        6    16.2
## 916          68          56      1011.8      1007.4        7        7    14.1
## 917          76          76      1004.1      1001.7        4        7    12.2
## 918          69          40      1015.3      1011.1        1        7    18.1
## 919          93          83      1015.0      1016.8        8        8    13.5
## 920          77          40      1010.5      1003.1        7        7    16.9
## 921          42          88      1015.3      1016.8        7        8    23.8
## 922          69          55      1009.4      1004.5        6        7    21.3
## 923          63          41      1013.4      1011.7        1        7    14.2
## 924          98          67      1011.4      1010.0        8        7    11.9
## 925          83          91       997.4       997.2        8        8    12.0
## 926          86          70      1004.2      1006.5        8        7    12.2
## 927          62          69      1004.3      1002.5        3        7    11.9
## 928          48          34      1012.4      1010.6        7        4    23.3
## 929          43          70      1013.7      1010.8        5        7    25.6
## 930          75          62      1012.4      1014.5        8        7    15.4
## 931          53          48      1018.1      1017.7        7        2    15.5
## 932          82          82      1001.8      1004.5        7        7    18.5
## 933          62          73      1010.2      1007.6        4        7    22.9
## 934          59          83      1008.1      1007.1        6        5    23.6
## 935          78          44      1005.6      1001.7        7        7    23.7
## 936          67          35      1010.0      1006.1        1        2    24.0
## 937          93          47      1009.5      1006.4        7        1    21.8
## 938          59         100      1008.8      1010.7        6        7    27.9
## 939          73          62      1003.4      1003.3        3        6    20.5
## 940          53          47      1011.7      1012.4        4        7    16.4
## 941          70          66      1008.7      1004.7        6        7    16.1
##     Temp3pm RainToday RISK_MM RainTomorrow Temp9amF
## 1      13.7        No     1.4          Yes    53.24
## 2      13.3        No     5.0          Yes    53.96
## 3      10.3       Yes     1.2          Yes    45.14
## 4      13.1       Yes     3.0          Yes    39.56
## 5      11.7        No     1.6          Yes    48.74
## 6      13.4        No    13.8          Yes    54.32
## 7      11.7       Yes     2.4          Yes    50.00
## 8      12.8        No     8.2          Yes    43.88
## 9       9.9       Yes     1.6          Yes    46.04
## 10     14.0        No     1.8          Yes    44.24
## 11     12.5       Yes     4.8          Yes    44.96
## 12      9.1       Yes    11.4          Yes    42.26
## 13     12.6        No     1.6          Yes    49.64
## 14     13.1        No     2.2          Yes    52.52
## 15     12.8       Yes     4.2          Yes    49.10
## 16      8.6        No    14.0          Yes    49.64
## 17     11.5        No     2.0          Yes    54.86
## 18     13.9        No     6.4          Yes    65.84
## 19     16.7        No     4.4          Yes    71.06
## 20     11.8        No     2.0          Yes    50.00
## 21     20.9        No     1.6          Yes    58.10
## 22     15.9        No     2.6          Yes    56.48
## 23     20.9        No     2.2          Yes    69.26
## 24     28.3        No     2.8          Yes    62.24
## 25     16.4       Yes     2.0          Yes    60.26
## 26     16.4        No     7.6          Yes    60.26
## 27     32.1        No    10.2          Yes    82.76
## 28     19.2        No     4.0          Yes    60.44
## 29     19.3        No     5.8          Yes    56.48
## 30     13.6       Yes    15.2          Yes    49.10
## 31     18.5        No     5.4          Yes    62.96
## 32     24.3        No     1.4          Yes    58.28
## 33     15.7        No     4.8          Yes    60.08
## 34     18.5        No    36.2          Yes    64.58
## 35     15.4       Yes    21.8          Yes    61.88
## 36     18.9        No     3.4          Yes    62.60
## 37     20.8       Yes     1.4          Yes    59.90
## 38     18.6       Yes     4.0          Yes    59.36
## 39     20.4        No     1.8          Yes    63.14
## 40     20.4        No     1.2          Yes    60.80
## 41     22.1        No     1.6          Yes    63.68
## 42     29.1        No     2.4          Yes    66.56
## 43     18.5       Yes     2.0          Yes    59.54
## 44     16.1       Yes     6.6          Yes    55.76
## 45     29.0        No     5.4          Yes    65.12
## 46     23.6       Yes     3.0          Yes    68.54
## 47     18.3        No    20.4          Yes    72.86
## 48     20.7        No     1.6          Yes    77.90
## 49     19.7        No     2.4          Yes    60.62
## 50     16.6        No    18.0          Yes    76.28
## 51     16.2        No     2.2          Yes    55.04
## 52     18.3       Yes     1.6          Yes    54.14
## 53     28.7        No     1.2          Yes    62.24
## 54     16.5        No     3.4          Yes    63.50
## 55     18.4       Yes     2.6          Yes    57.92
## 56     11.9       Yes     1.8          Yes    50.90
## 57     13.4       Yes     6.6          Yes    50.90
## 58     13.1       Yes     1.6          Yes    49.64
## 59     15.9        No     3.2          Yes    58.10
## 60     20.8        No     4.0          Yes    64.94
## 61     13.0        No     1.8          Yes    52.88
## 62     14.5        No     1.8          Yes    53.24
## 63     17.4       Yes     1.8          Yes    55.40
## 64     12.0        No     1.6          Yes    50.18
## 65     13.3       Yes     3.2          Yes    52.16
## 66     11.9       Yes     7.0          Yes    46.22
## 67     10.2       Yes     6.6          Yes    44.78
## 68     15.5        No     1.2          Yes    51.80
## 69     16.1        No     1.6          Yes    51.98
## 70     18.1        No     2.6          Yes    60.62
## 71     12.6        No     7.2          Yes    51.08
## 72     11.4       Yes     1.2          Yes    48.20
## 73     14.0        No     2.2          Yes    48.74
## 74     12.6        No    15.6          Yes    55.94
## 75     15.4        No     7.2          Yes    52.34
## 76     15.5        No     3.2          Yes    55.58
## 77     14.5        No     5.2          Yes    50.36
## 78     14.6        No     5.8          Yes    51.44
## 79     16.0        No     5.4          Yes    62.24
## 80     18.0        No     2.8          Yes    54.32
## 81     16.5        No     5.6          Yes    53.24
## 82     14.6       Yes     4.0          Yes    50.00
## 83     15.2        No     4.2          Yes    57.74
## 84     13.6        No     1.6          Yes    55.40
## 85     20.4        No     1.4          Yes    64.40
## 86     13.6       Yes     2.6          Yes    55.94
## 87     14.9        No     4.8          Yes    54.32
## 88     13.5        No    12.6          Yes    64.94
## 89     19.8        No     2.6          Yes    61.70
## 90     19.0        No    16.6          Yes    56.48
## 91     19.9        No     8.0          Yes    57.02
## 92     14.3       Yes    11.8          Yes    57.56
## 93     10.4       Yes     2.0          Yes    49.82
## 94     11.1       Yes     3.6          Yes    50.36
## 95     14.3       Yes     1.6          Yes    50.54
## 96     17.0        No     3.0          Yes    56.48
## 97     19.2        No     3.2          Yes    51.26
## 98     14.7       Yes     1.8          Yes    53.96
## 99     13.9       Yes     5.4          Yes    55.04
## 100    17.2       Yes     1.2          Yes    53.06
## 101    24.8        No     4.0          Yes    70.88
## 102    26.7       Yes     4.6          Yes    75.74
## 103    26.0        No     1.2          Yes    85.10
## 104    24.6       Yes    45.8          Yes    66.74
## 105    17.5       Yes    16.0          Yes    59.54
## 106    24.3        No     3.6          Yes    67.10
## 107    22.4       Yes     5.6          Yes    66.20
## 108    25.6       Yes     4.8          Yes    69.26
## 109    22.1       Yes    10.6          Yes    65.84
## 110    20.5       Yes    10.6          Yes    61.16
## 111    21.3        No     8.2          Yes    64.94
## 112    15.4       Yes    13.2          Yes    59.90
## 113    19.2        No    11.6          Yes    67.82
## 114    19.6        No    11.2          Yes    73.04
## 115    24.2        No    15.8          Yes    77.54
## 116    35.7        No    10.6          Yes    84.74
## 117    19.7       Yes     5.0          Yes    66.56
## 118    20.7        No     2.6          Yes    62.42
## 119    17.8       Yes     7.2          Yes    54.32
## 120    36.2        No     1.4          Yes    83.48
## 121    22.8        No    15.0          Yes    83.30
## 122    19.2       Yes     2.0          Yes    64.40
## 123    29.1        No    35.2          Yes    75.56
## 124    20.8        No     9.2          Yes    66.02
## 125    26.2        No     1.2          Yes    73.04
## 126    18.2       Yes    39.2          Yes    73.22
## 127    26.9       Yes    27.2          Yes    64.76
## 128    20.3       Yes     7.0          Yes    64.76
## 129    26.0        No     8.0          Yes    70.52
## 130    24.3        No     6.8          Yes    72.14
## 131    21.2        No     3.6          Yes    63.32
## 132    22.7        No     5.0          Yes    72.68
## 133    18.1        No     2.2          Yes    55.22
## 134    22.9        No     4.2          Yes    67.82
## 135    14.5       Yes     2.2          Yes    52.52
## 136    19.5        No     4.8          Yes    56.48
## 137    19.4        No     3.8          Yes    61.16
## 138    13.4        No     4.2          Yes    55.40
## 139    14.3       Yes     1.8          Yes    56.12
## 140    16.7        No     1.8          Yes    54.68
## 141    12.8        No    16.8          Yes    48.02
## 142    14.8       Yes     4.8          Yes    50.18
## 143    13.8        No     2.6          Yes    50.36
## 144    10.8       Yes     2.8          Yes    46.76
## 145    12.3        No     2.8          Yes    51.62
## 146    13.2        No     4.6          Yes    57.02
## 147    12.3       Yes     3.8          Yes    46.40
## 148    14.2        No     1.8          Yes    55.22
## 149    14.1        No    11.8          Yes    57.38
## 150    11.7       Yes     8.0          Yes    44.78
## 151     9.4        No     1.8          Yes    45.68
## 152    10.4        No     3.8          Yes    49.64
## 153    16.7        No     1.2          Yes    53.06
## 154    11.1       Yes     5.2          Yes    50.18
## 155    10.6        No     8.6          Yes    48.92
## 156    10.7        No     5.6          Yes    42.80
## 157    12.2        No     2.0          Yes    49.46
## 158    12.8        No     4.4          Yes    45.50
## 159    16.6        No     3.4          Yes    53.96
## 160    12.9       Yes     6.0          Yes    46.76
## 161    14.0       Yes     4.4          Yes    53.96
## 162    11.7        No     4.8          Yes    51.62
## 163    14.0       Yes     2.2          Yes    48.92
## 164    16.3        No     1.4          Yes    46.40
## 165    10.5       Yes     7.2          Yes    45.32
## 166    10.0       Yes    16.2          Yes    50.18
## 167    13.4       Yes     1.8          Yes    52.34
## 168    15.1        No     6.0          Yes    52.70
## 169    12.6       Yes     1.4          Yes    49.64
## 170    15.4        No     1.4          Yes    50.90
## 171    13.4       Yes     8.2          Yes    51.44
## 172    13.0        No     5.8          Yes    54.32
## 173    12.3       Yes     6.2          Yes    53.06
## 174    15.8        No     9.6          Yes    48.20
## 175    17.2       Yes     3.8          Yes    61.70
## 176    15.4       Yes     1.8          Yes    54.14
## 177    13.3       Yes    11.2          Yes    51.44
## 178    17.2        No     2.6          Yes    56.84
## 179    13.1        No     1.2          Yes    53.78
## 180    13.8        No     3.0          Yes    51.44
## 181    12.5        No     4.4          Yes    59.54
## 182    13.0       Yes     1.2          Yes    53.42
## 183    22.7        No     1.8          Yes    65.48
## 184    21.1        No    17.4          Yes    60.08
## 185    22.8        No     9.4          Yes    68.00
## 186    13.4       Yes     4.0          Yes    58.28
## 187    20.2       Yes    12.0          Yes    55.40
## 188    10.4       Yes    22.6          Yes    54.14
## 189    11.1       Yes     1.6          Yes    44.42
## 190    18.3        No     1.4          Yes    53.78
## 191    27.3        No     6.8          Yes    69.44
## 192    15.6       Yes     1.8          Yes    55.04
## 193    18.9        No     2.4          Yes    65.30
## 194    27.0        No     2.2          Yes    69.62
## 195    16.2       Yes    61.4          Yes    67.64
## 196    17.0       Yes     3.8          Yes    53.60
## 197    16.1        No     4.0          Yes    56.12
## 198    16.2       Yes     5.2          Yes    53.78
## 199    29.4        No    20.0          Yes    77.72
## 200    14.5       Yes    15.6          Yes    59.36
## 201    19.8       Yes     1.2          Yes    60.26
## 202    15.1        No     2.6          Yes    63.14
## 203    28.9        No    23.0          Yes    77.54
## 204    19.9       Yes     1.8          Yes    67.64
## 205    22.5       Yes    14.2          Yes    64.76
## 206    21.3       Yes    21.4          Yes    67.28
## 207    25.0        No     5.0          Yes    66.92
## 208    18.9       Yes     7.8          Yes    67.10
## 209    29.7        No     2.4          Yes    71.96
## 210    23.1       Yes     2.8          Yes    77.72
## 211    23.3       Yes    28.8          Yes    77.54
## 212    23.2       Yes     2.4          Yes    66.56
## 213    16.6        No     4.6          Yes    61.52
## 214    23.5        No     2.8          Yes    63.86
## 215    16.7       Yes     2.8          Yes    54.32
## 216    17.1       Yes    22.2          Yes    60.62
## 217    17.3        No     1.4          Yes    58.82
## 218    24.1        No     7.0          Yes    68.18
## 219    24.4       Yes    15.4          Yes    72.68
## 220    27.3       Yes     4.8          Yes    72.68
## 221    24.1       Yes    28.2          Yes    79.52
## 222    23.3       Yes    22.4          Yes    68.90
## 223    27.0        No     4.6          Yes    69.98
## 224    25.9        No     6.0          Yes    64.58
## 225    23.5        No     2.4          Yes    65.48
## 226    19.0      <NA>    82.2          Yes    58.64
## 227    20.2       Yes     3.2          Yes    59.00
## 228    28.0        No     1.8          Yes    69.62
## 229    20.6      <NA>     4.4          Yes    58.46
## 230    28.2        No     4.6          Yes    74.12
## 231    20.5      <NA>    15.4          Yes    68.54
## 232    22.2      <NA>    11.8          Yes    63.32
## 233    23.6        No    11.2          Yes    70.34
## 234    21.7        No     6.2          Yes    75.92
## 235    21.3        No     2.0          Yes    57.20
## 236    17.3        No     9.4          Yes    61.70
## 237    18.0        No    21.2          Yes    57.92
## 238    14.6        No     6.8          Yes    53.24
## 239    13.7        No     4.2          Yes    44.78
## 240     9.9       Yes     6.8          Yes    47.12
## 241    13.8       Yes    11.0          Yes    47.12
## 242    12.5       Yes     8.0          Yes    55.76
## 243    12.6       Yes     1.4          Yes    47.12
## 244    18.0        No     3.4          Yes    62.42
## 245    13.9       Yes     1.2          Yes    58.10
## 246    14.6       Yes     1.2          Yes    55.76
## 247    13.3        No     1.6          Yes    52.70
## 248    15.6      <NA>     4.8          Yes    48.20
## 249     9.9        No     6.6          Yes    48.74
## 250    13.1      <NA>     2.6          Yes    53.60
## 251    14.5        No     4.4          Yes    43.34
## 252    15.4      <NA>     2.0          Yes    53.06
## 253    15.2       Yes     7.2          Yes    53.60
## 254     9.5       Yes     4.2          Yes    48.38
## 255    11.5        No     1.8          Yes    51.26
## 256    13.4       Yes     2.4          Yes    51.62
## 257    12.9      <NA>     3.2          Yes    48.38
## 258    11.4        No     7.2          Yes    50.90
## 259    13.2        No     9.2          Yes    51.26
## 260    12.2      <NA>     4.8          Yes    48.56
## 261    13.2       Yes     5.2          Yes    50.54
## 262    13.9      <NA>     5.2          Yes    47.12
## 263    11.9        No     1.2          Yes    48.02
## 264    10.8       Yes     3.4          Yes    49.82
## 265    13.6        No     2.8          Yes    50.36
## 266    13.1        No     3.6          Yes    58.64
## 267    13.9       Yes     2.2          Yes    50.00
## 268    14.2        No     7.8          Yes    50.00
## 269    14.4       Yes     8.0          Yes    46.76
## 270    27.6        No     3.8          Yes    68.72
## 271    17.2        No    46.8          Yes    72.14
## 272    14.0       Yes     3.8          Yes    53.78
## 273    16.2      <NA>    13.4          Yes    54.50
## 274    16.1      <NA>     3.6          Yes    56.66
## 275    12.8       Yes     2.0          Yes    50.36
## 276    16.7      <NA>     2.4          Yes    54.68
## 277    27.9        No     4.4          Yes    73.04
## 278    29.1      <NA>     7.2          Yes    56.84
## 279    13.2       Yes     7.6          Yes    64.94
## 280    15.6      <NA>    22.4          Yes    53.06
## 281    17.0        No     1.2          Yes    58.28
## 282    26.2        No     8.4          Yes    62.24
## 283    27.3        No    17.4          Yes    73.22
## 284    25.2      <NA>     4.2          Yes    63.32
## 285    28.2        No     9.4          Yes    64.76
## 286    22.0      <NA>    25.0          Yes    60.26
## 287    22.1      <NA>    39.2          Yes    59.54
## 288    33.9        No     1.8          Yes    81.86
## 289    12.4       Yes     3.4          Yes    60.98
## 290    18.6      <NA>    34.6          Yes    60.26
## 291    20.2       Yes     1.6          Yes    59.72
## 292    23.6        No     7.4          Yes    76.28
## 293    22.2      <NA>    33.0          Yes    63.14
## 294    26.4        No     2.0          Yes    79.52
## 295    27.0      <NA>    13.2          Yes    71.42
## 296    22.5       Yes     1.2          Yes    65.30
## 297    19.6       Yes     2.8          Yes    62.06
## 298    18.1       Yes     2.6          Yes    58.10
## 299    34.0      <NA>     2.8          Yes    76.28
## 300    29.5       Yes     3.4          Yes    74.66
## 301    30.1      <NA>     6.6          Yes    80.42
## 302    19.6      <NA>     7.6          Yes    65.30
## 303    24.3        No     9.4          Yes    73.22
## 304    31.3      <NA>    10.0          Yes    80.24
## 305    22.9       Yes    25.6          Yes    71.60
## 306    22.4        No    14.8          Yes    66.20
## 307    25.9      <NA>    17.0          Yes    66.02
## 308    30.3        No     1.8          Yes    71.06
## 309    24.6       Yes    11.2          Yes    71.78
## 310    22.3      <NA>     3.0          Yes    62.06
## 311    16.8        No    10.0          Yes    64.58
## 312    14.3      <NA>    13.4          Yes    55.94
## 313    23.9        No     5.4          Yes    65.66
## 314    22.8      <NA>     1.4          Yes    63.32
## 315    14.5       Yes     4.4          Yes    62.24
## 316    15.5      <NA>    22.8          Yes    52.16
## 317    16.6      <NA>     1.6          Yes    56.48
## 318    21.8        No    19.8          Yes    62.06
## 319    15.2       Yes     2.8          Yes    53.78
## 320    12.1       Yes     3.0          Yes    51.98
## 321    15.4      <NA>     1.6          Yes    52.16
## 322    12.7      <NA>    11.0          Yes    50.90
## 323    16.2       Yes     2.6          Yes    53.60
## 324    15.6      <NA>     1.6          Yes    47.84
## 325    14.7        No     4.2          Yes    53.24
## 326    14.1      <NA>    34.6          Yes    52.34
## 327    13.8      <NA>     7.0          Yes    49.64
## 328    13.9       Yes    11.2          Yes    53.96
## 329    11.3      <NA>    10.0          Yes    42.26
## 330    13.5      <NA>     4.0          Yes    53.96
## 331    11.7        No     8.2          Yes    48.20
## 332     9.6       Yes    22.4          Yes    49.28
## 333    15.8      <NA>     5.2          Yes    52.70
## 334    12.1       Yes     1.2          Yes    54.50
## 335     8.4      <NA>    15.2          Yes    45.14
## 336    11.9       Yes     1.4          Yes    48.56
## 337    13.0       Yes     2.6          Yes    50.90
## 338    13.9        No     2.0          Yes    53.96
## 339    13.3      <NA>     3.6          Yes    53.78
## 340    14.4      <NA>     3.4          Yes    47.84
## 341    16.0        No     1.2          Yes    55.04
## 342    14.4        No     5.0          Yes    52.34
## 343    12.2       Yes     2.6          Yes    49.82
## 344    12.3      <NA>    21.4          Yes    46.76
## 345    16.2      <NA>     2.2          Yes    51.62
## 346     9.2        No     3.4          Yes    51.08
## 347    10.9       Yes     8.2          Yes    48.74
## 348    14.0      <NA>     3.6          Yes    51.80
## 349    14.2        No     6.4          Yes    53.96
## 350    14.3       Yes     1.8          Yes    48.56
## 351    14.0       Yes     3.6          Yes    49.10
## 352    13.5      <NA>     7.8          Yes    50.36
## 353    16.0        No     3.2          Yes    58.10
## 354    20.4        No     1.6          Yes    56.84
## 355    10.8       Yes     9.6          Yes    48.56
## 356    18.0        No    10.2          Yes    59.18
## 357    18.7      <NA>     2.4          Yes    53.24
## 358    18.8        No     5.6          Yes    60.26
## 359    16.4      <NA>     2.8          Yes    52.88
## 360    14.2        No     4.6          Yes    54.50
## 361    18.2      <NA>     1.4          Yes    55.94
## 362    15.5        No     8.4          Yes    61.70
## 363    10.5       Yes     1.4          Yes    49.10
## 364    13.5      <NA>     5.0          Yes    49.28
## 365    16.8        No     6.4          Yes    53.42
## 366    14.6       Yes     2.4          Yes    49.82
## 367    21.2      <NA>     1.8          Yes    53.96
## 368    18.3        No     2.0          Yes    62.96
## 369    18.2      <NA>     4.2          Yes    57.02
## 370    19.3        No     1.6          Yes    67.82
## 371    17.9      <NA>     5.2          Yes    54.86
## 372    30.0        No     3.2          Yes    78.08
## 373    21.8        No     1.6          Yes    68.18
## 374    19.3       Yes     1.6          Yes    61.16
## 375    25.3        No     5.4          Yes    62.96
## 376    20.5        No    17.8          Yes    60.62
## 377    22.6       Yes     4.8          Yes    62.42
## 378    24.0      <NA>     7.2          Yes    65.84
## 379    17.9      <NA>    17.4          Yes    56.66
## 380    20.4       Yes     1.6          Yes    57.02
## 381    34.1        No    17.4          Yes    75.74
## 382    22.0      <NA>     4.0          Yes    57.38
## 383    26.4      <NA>     5.2          Yes    68.72
## 384    16.5        No     1.2          Yes    62.06
## 385    20.9      <NA>     7.2          Yes    63.32
## 386    16.5        No     4.8          Yes    55.94
## 387    20.0        No     1.2          Yes    51.62
## 388    15.6       Yes     3.6          Yes    54.32
## 389    19.6      <NA>     2.4          Yes    57.02
## 390    14.2        No     1.8          Yes    55.22
## 391    13.7      <NA>     2.0          Yes    55.76
## 392    12.8        No     2.4          Yes    59.54
## 393    11.5       Yes     2.2          Yes    49.28
## 394    14.8       Yes     8.6          Yes    52.70
## 395    12.1       Yes     3.8          Yes    55.04
## 396    13.3        No     5.2          Yes    54.14
## 397    18.5        No     1.2          Yes    53.78
## 398    14.5       Yes     9.2          Yes    59.18
## 399    15.6      <NA>    57.8          Yes    51.98
## 400    17.0        No    17.0          Yes    55.94
## 401    13.2        No     9.8          Yes    52.52
## 402    12.5       Yes    10.2          Yes    55.04
## 403    11.7      <NA>     2.0          Yes    50.54
## 404    11.8       Yes     1.6          Yes    47.84
## 405    17.7        No     1.6          Yes    57.92
## 406    13.4      <NA>     4.4          Yes    44.78
## 407    15.4      <NA>    18.0          Yes    58.82
## 408    21.8        No     7.0          Yes    64.40
## 409     9.7      <NA>    20.0          Yes    43.52
## 410    13.9       Yes     3.2          Yes    46.40
## 411    17.8      <NA>     5.0          Yes    56.48
## 412    18.9       Yes     2.2          Yes    56.12
## 413    12.5      <NA>    17.0          Yes    48.92
## 414    14.8       Yes     6.2          Yes    54.14
## 415    13.5        No    15.8          Yes    49.46
## 416    14.3       Yes     6.4          Yes    48.02
## 417    14.0        No     1.6          Yes    57.02
## 418     9.5        No     1.2          Yes    53.78
## 419    15.0        No     3.2          Yes    52.16
## 420    22.6        No     3.6          Yes    65.66
## 421    15.0        No     3.2          Yes    67.64
## 422    16.4        No     2.4          Yes    56.12
## 423    15.6       Yes     2.0          Yes    49.10
## 424    20.9      <NA>     3.2          Yes    57.20
## 425    15.6       Yes    23.8          Yes    58.28
## 426    18.1        No    10.4          Yes    59.90
## 427    15.6       Yes     1.8          Yes    53.78
## 428    20.4      <NA>     2.4          Yes    57.92
## 429    23.5      <NA>    33.6          Yes    68.72
## 430    16.1       Yes     1.4          Yes    55.76
## 431    20.8      <NA>     2.4          Yes    57.74
## 432    22.9       Yes     2.0          Yes    64.22
## 433    15.3        No     1.4          Yes    53.60
## 434    16.0      <NA>     3.0          Yes    58.10
## 435    14.2        No     4.2          Yes    61.88
## 436    16.2      <NA>     5.4          Yes    56.84
## 437    11.8       Yes     2.6          Yes    50.54
## 438    26.6        No     1.8          Yes    59.90
## 439    14.8        No    16.0          Yes    55.94
## 440    13.0       Yes     6.4          Yes    57.02
## 441    17.6      <NA>     1.8          Yes    54.14
## 442    18.2       Yes     3.4          Yes    55.58
## 443    15.6      <NA>     1.4          Yes    58.28
## 444    16.2      <NA>     8.0          Yes    57.56
## 445    14.8        No    20.0          Yes    58.82
## 446    12.5       Yes     7.8          Yes    51.44
## 447    17.6      <NA>    12.0          Yes    55.76
## 448    17.6        No     8.4          Yes    75.20
## 449    21.5        No     9.0          Yes    68.90
## 450    15.6       Yes     7.6          Yes    69.62
## 451    26.2      <NA>     3.6          Yes    73.94
## 452    19.4      <NA>    13.4          Yes    59.36
## 453    20.2       Yes     2.4          Yes    60.80
## 454    26.0        No     2.6          Yes    66.02
## 455    16.0       Yes     2.4          Yes    58.82
## 456      NA        No     4.8          Yes    71.42
## 457    25.4      <NA>     1.4          Yes    62.42
## 458    43.2        No     1.2          Yes    89.24
## 459    25.3        No     1.2          Yes    63.14
## 460    38.8      <NA>     4.6          Yes    85.46
## 461    22.3      <NA>    14.8          Yes    63.50
## 462    23.7        No     9.4          Yes    66.20
## 463    29.3        No     2.2          Yes    75.02
## 464    19.8      <NA>     5.8          Yes    57.92
## 465    18.7      <NA>     4.4          Yes    57.38
## 466    26.3        No     4.4          Yes    63.14
## 467    25.3       Yes     7.8          Yes    64.04
## 468    17.6      <NA>    14.8          Yes    68.18
## 469    17.7       Yes    18.6          Yes    63.32
## 470    18.8       Yes    12.8          Yes    63.50
## 471    18.0      <NA>     8.4          Yes    57.74
## 472    16.6       Yes     6.6          Yes    55.94
## 473    16.8        No    13.4          Yes    67.28
## 474    12.3      <NA>    10.8          Yes    50.36
## 475    16.0        No     1.2          Yes    55.04
## 476    18.8      <NA>    13.2          Yes    55.04
## 477    17.2        No     1.6          Yes    61.34
## 478    19.6        No     4.6          Yes    63.68
## 479    19.7        No     2.0          Yes    63.50
## 480    14.9      <NA>     7.8          Yes    56.84
## 481    16.0       Yes     3.2          Yes    54.68
## 482    16.1       Yes     3.0          Yes    56.48
## 483    17.6       Yes     5.2          Yes    54.50
## 484    16.2        No     5.8          Yes    54.14
## 485    14.8      <NA>     2.4          Yes    51.08
## 486    14.3       Yes     2.2          Yes    51.26
## 487    12.9        No     4.6          Yes    55.76
## 488    13.9       Yes     6.2          Yes    47.66
## 489    10.1      <NA>    11.2          Yes    50.00
## 490     9.1        No     4.6          Yes    49.10
## 491    13.5      <NA>     5.8          Yes    44.60
## 492    12.4        No     2.2          Yes    50.54
## 493    10.9        No     3.0          Yes    48.74
## 494    15.7      <NA>     1.4          Yes    49.46
## 495    16.4        No     6.6          Yes    58.64
## 496    14.7      <NA>    14.2          Yes    39.92
## 497    13.6        No     3.6          Yes    52.70
## 498    12.1      <NA>     8.4          Yes    50.18
## 499    12.6        No     1.2          Yes    53.60
## 500    15.5      <NA>     1.4          Yes    55.04
## 501    12.4        No    10.4          Yes    59.36
## 502    19.0        No     2.0          Yes    61.16
## 503    18.5       Yes     3.0          Yes    57.74
## 504    13.5        No     3.2          Yes    56.84
## 505    13.3        No     1.4          Yes    51.62
## 506    21.4        No    13.2          Yes    68.90
## 507    23.1        No     2.2          Yes    64.58
## 508    23.0        No     1.2          Yes    54.50
## 509    24.7        No     5.4          Yes    57.92
## 510    15.5       Yes     7.4          Yes    53.78
## 511    16.0        No     4.6          Yes    55.76
## 512    20.6        No    25.6          Yes    58.10
## 513    17.0       Yes     3.6          Yes    57.02
## 514    21.8      <NA>     5.2          Yes    58.46
## 515    17.6      <NA>    39.0          Yes    55.04
## 516    24.1      <NA>     2.0          Yes    67.28
## 517    21.6      <NA>    12.0          Yes    60.62
## 518    19.5        No     8.6          Yes    64.94
## 519    16.5      <NA>    19.4          Yes    57.38
## 520    23.9        No     2.0          Yes    66.02
## 521    24.2      <NA>     1.2          Yes    67.82
## 522    22.1        No     7.4          Yes    64.94
## 523    37.4        No     5.4          Yes    86.90
## 524    32.1        No     1.8          Yes    75.92
## 525    26.6        No     4.4          Yes    72.50
## 526    24.3       Yes     9.2          Yes    69.62
## 527    18.6        No     4.2          Yes    80.06
## 528    26.3        No     3.4          Yes    65.84
## 529    17.3       Yes     2.8          Yes    54.14
## 530    27.8        No    10.6          Yes    71.06
## 531    12.4       Yes    25.4          Yes    53.06
## 532    15.5       Yes    15.4          Yes    58.82
## 533    25.2        No     9.4          Yes    71.06
## 534    18.5       Yes     4.6          Yes    62.78
## 535    24.5        No    21.6          Yes    61.88
## 536    17.1       Yes    20.0          Yes    61.52
## 537    10.5       Yes    15.4          Yes    55.76
## 538    19.3        No     2.4          Yes    59.72
## 539    15.1        No     1.4          Yes    57.56
## 540    14.8       Yes     1.8          Yes    51.62
## 541    14.3       Yes     1.6          Yes    51.80
## 542    17.2        No     6.8          Yes    57.02
## 543    11.2       Yes     1.4          Yes    53.24
## 544    14.7       Yes     2.2          Yes    48.74
## 545    12.9       Yes     5.4          Yes    51.62
## 546    16.8        No     6.4          Yes    47.66
## 547    14.0        No     1.8          Yes    43.88
## 548    12.5        No     1.4          Yes    48.38
## 549    13.4        No     1.4          Yes    48.74
## 550    12.7        No     4.4          Yes    51.44
## 551    11.2        No     3.0          Yes    48.20
## 552    13.0        No     2.0          Yes    51.62
## 553    13.8        No     5.0          Yes    51.08
## 554     9.7        No     4.2          Yes    48.92
## 555    11.3        No     7.0          Yes    50.36
## 556    16.4        No     2.4          Yes    51.98
## 557    12.7       Yes     2.0          Yes    54.50
## 558    13.8       Yes     2.8          Yes    43.16
## 559     8.7        No     6.6          Yes    39.74
## 560    11.7        No     4.2          Yes    50.00
## 561    11.0       Yes     2.2          Yes    48.92
## 562    15.8        No     2.8          Yes    54.86
## 563    16.9       Yes     2.0          Yes    53.06
## 564    16.9        No     1.8          Yes    56.12
## 565    14.4       Yes     2.8          Yes    49.10
## 566     9.6       Yes     7.2          Yes    49.28
## 567    10.9       Yes     2.0          Yes    44.96
## 568    12.3        No     1.6          Yes    45.14
## 569    16.6        No     9.2          Yes    55.76
## 570    14.5        No     7.8          Yes    54.32
## 571    12.5        No     4.8          Yes    48.20
## 572    14.7        No     3.2          Yes    54.32
## 573    12.3       Yes     1.2          Yes    50.54
## 574    19.7        No     2.0          Yes    59.36
## 575    11.7       Yes     1.4          Yes    58.82
## 576    14.8        No    21.4          Yes    56.30
## 577    18.4        No     1.6          Yes    58.82
## 578    18.2        No     2.4          Yes    66.38
## 579    23.9        No     2.4          Yes    69.62
## 580    23.7        No    10.0          Yes    63.14
## 581    23.5        No     2.6          Yes    74.84
## 582    17.4        No    11.4          Yes    59.00
## 583    27.4        No     4.4          Yes    66.20
## 584    14.4       Yes     6.0          Yes    54.68
## 585    15.8        No     1.4          Yes    58.46
## 586    15.9       Yes     1.4          Yes    54.86
## 587    14.8        No     3.4          Yes    56.84
## 588    28.6        No     3.6          Yes    81.50
## 589    19.6       Yes     4.2          Yes    66.20
## 590    26.1        No    24.8          Yes    71.24
## 591    32.0        No     3.4          Yes    72.50
## 592    23.5       Yes     1.4          Yes    68.36
## 593    34.1        No     1.8          Yes    84.20
## 594    18.9       Yes    20.6          Yes    71.24
## 595    16.1       Yes    43.8          Yes    59.18
## 596    16.5       Yes     5.4          Yes    55.76
## 597    17.5       Yes     1.8          Yes    60.62
## 598    21.3        No    25.2          Yes    62.42
## 599    36.4        No    20.6          Yes    85.28
## 600    20.0        No     8.4          Yes    67.10
## 601    24.9        No     7.0          Yes    74.84
## 602    15.6       Yes    15.0          Yes    64.58
## 603    25.9        No     3.4          Yes    72.50
## 604    26.9        No    38.8          Yes    85.10
## 605    19.7        No     2.2          Yes    63.32
## 606    20.7        No    13.0          Yes    72.86
## 607    23.3       Yes     5.2          Yes    71.60
## 608    16.5       Yes     1.2          Yes    55.58
## 609    15.8        No    12.2          Yes    56.48
## 610    16.9       Yes     3.0          Yes    57.56
## 611    24.2        No     6.2          Yes    64.94
## 612    13.5       Yes     2.6          Yes    54.32
## 613    17.3        No     8.0          Yes    56.48
## 614    11.1       Yes    18.6          Yes    50.90
## 615    14.1       Yes     8.4          Yes    51.98
## 616    15.6       Yes     4.0          Yes    57.74
## 617    14.1        No     2.0          Yes    54.86
## 618    16.9        No     2.6          Yes    58.82
## 619    15.1        No     2.4          Yes    57.20
## 620    16.7        No     4.6          Yes    58.64
## 621    14.3        No     5.0          Yes    50.18
## 622    13.8        No     1.6          Yes    45.50
## 623    12.9        No     3.0          Yes    54.68
## 624    13.2        No     5.6          Yes    52.88
## 625    13.4       Yes     4.6          Yes    51.08
## 626    13.3       Yes     2.2          Yes    53.78
## 627    12.9       Yes    15.6          Yes    47.12
## 628    12.0       Yes     7.2          Yes    49.28
## 629    14.2        No     1.2          Yes    54.50
## 630    13.6        No     1.2          Yes    52.52
## 631    16.2        No     1.2          Yes    51.26
## 632    16.7        No     4.4          Yes    51.08
## 633    15.5        No     6.2          Yes    51.62
## 634    17.5        No     2.0          Yes    54.14
## 635    15.2        No     1.6          Yes    51.08
## 636    15.9        No     1.6          Yes    60.08
## 637    12.8        No     2.2          Yes    53.42
## 638    19.2        No    10.4          Yes    59.54
## 639    13.7       Yes     4.6          Yes    47.30
## 640    15.1        No     2.2          Yes    51.08
## 641     9.6       Yes     9.2          Yes    51.08
## 642    10.9       Yes     2.0          Yes    44.78
## 643    10.3       Yes     1.2          Yes    48.02
## 644    13.8        No     3.6          Yes    45.86
## 645     9.8        No     1.6          Yes    48.02
## 646    14.1       Yes     2.2          Yes    54.14
## 647    10.6       Yes     3.0          Yes    54.32
## 648    19.1        No     3.4          Yes    60.44
## 649    11.2        No     2.0          Yes    50.36
## 650    19.1        No     3.0          Yes    58.28
## 651    12.6        No     1.2          Yes    55.58
## 652    22.2        No     5.2          Yes    69.80
## 653    21.3       Yes     2.0          Yes    63.86
## 654    26.5        No     5.0          Yes    64.04
## 655    13.9       Yes     5.6          Yes    53.24
## 656    19.4        No     2.8          Yes    58.10
## 657    26.5       Yes     4.4          Yes    63.14
## 658    20.3       Yes    35.8          Yes    65.30
## 659    13.9       Yes     3.0          Yes    56.12
## 660    30.3        No     6.2          Yes    72.14
## 661    27.4        No    24.2          Yes    80.24
## 662    20.8       Yes     6.2          Yes    57.38
## 663    14.0       Yes     6.0          Yes    54.68
## 664    12.9       Yes     7.0          Yes    52.16
## 665    30.6        No    10.4          Yes    63.14
## 666    29.6        No     1.2          Yes    80.06
## 667    32.7        No    16.2          Yes    71.60
## 668    20.0       Yes    16.6          Yes    62.60
## 669    21.3       Yes    41.2          Yes    63.32
## 670    21.5       Yes     3.8          Yes    66.74
## 671    21.3       Yes     2.0          Yes    65.48
## 672    19.6        No     9.8          Yes    64.04
## 673    31.7        No     1.2          Yes    81.50
## 674    19.1        No     1.4          Yes    64.40
## 675    22.1        No     2.0          Yes    80.78
## 676    35.6        No     6.6          Yes    70.34
## 677    33.5        No    11.0          Yes    72.14
## 678    18.7        No     4.8          Yes    62.06
## 679    18.4        No     2.8          Yes    69.26
## 680    21.6        No     1.6          Yes    68.72
## 681    15.9       Yes     2.0          Yes    56.84
## 682    25.5        No     1.8          Yes    68.18
## 683    29.8       Yes     2.0          Yes    72.14
## 684    27.2        No     1.8          Yes    70.70
## 685    14.5       Yes     2.2          Yes    49.10
## 686    22.5        No     1.6          Yes    62.96
## 687    14.6       Yes     1.4          Yes    55.22
## 688    21.0        No     3.0          Yes    57.20
## 689    22.5        No     3.6          Yes    68.36
## 690    16.1        No     2.0          Yes    57.38
## 691    18.6        No     5.2          Yes    51.08
## 692    16.1        No     7.2          Yes    56.12
## 693    13.8       Yes     8.2          Yes    53.24
## 694    19.3        No     1.6          Yes    60.98
## 695    18.5       Yes     6.6          Yes    60.08
## 696    14.5       Yes     8.2          Yes    52.16
## 697    14.9        No     1.2          Yes    49.46
## 698     9.6       Yes     5.8          Yes    48.02
## 699    12.4       Yes     1.4          Yes    47.30
## 700    13.3       Yes     2.4          Yes    53.24
## 701    13.6        No    15.4          Yes    52.34
## 702    10.2       Yes     3.2          Yes    48.74
## 703    17.2        No     3.0          Yes    53.78
## 704    16.1        No     2.6          Yes    60.08
## 705    16.6       Yes     2.2          Yes    52.70
## 706    16.5       Yes     2.6          Yes    55.40
## 707    14.3        No     3.4          Yes    50.72
## 708    11.2        No     1.6          Yes    45.68
## 709    10.1       Yes     3.0          Yes    46.22
## 710    10.8        No     1.2          Yes    46.04
## 711    13.9        No     6.4          Yes    57.38
## 712    17.0        No     5.2          Yes    54.32
## 713    14.5        No     6.4          Yes    51.98
## 714    11.6       Yes     2.4          Yes    50.54
## 715    15.1       Yes     4.4          Yes    53.42
## 716    12.4        No     4.4          Yes    49.64
## 717    13.8       Yes     1.8          Yes    50.00
## 718    13.4        No     1.6          Yes    50.18
## 719    15.2        No     1.6          Yes    50.00
## 720    14.4       Yes     8.0          Yes    51.08
## 721    13.8        No     6.8          Yes    52.88
## 722    13.0        No    10.8          Yes    51.44
## 723    12.7       Yes     2.0          Yes    48.56
## 724     7.9       Yes     4.2          Yes    48.38
## 725    12.4       Yes     6.0          Yes    44.96
## 726    11.5       Yes     8.8          Yes    43.52
## 727    12.2        No     3.8          Yes    53.06
## 728    13.3        No     4.0          Yes    61.52
## 729    16.3        No     1.6          Yes    55.58
## 730    17.0        No     1.2          Yes    52.34
## 731     9.4        No     6.2          Yes    53.60
## 732    19.0        No     2.4          Yes    57.56
## 733    17.9        No     3.4          Yes    54.68
## 734    20.1       Yes     2.0          Yes    52.34
## 735    10.5        No     5.6          Yes    51.80
## 736    11.0       Yes     2.6          Yes    47.66
## 737    18.6        No     1.6          Yes    54.50
## 738    19.8       Yes    13.0          Yes    59.00
## 739    18.5        No     4.6          Yes    58.28
## 740    14.4       Yes     2.0          Yes    52.70
## 741    11.3       Yes     1.4          Yes    51.44
## 742    12.1        No     1.8          Yes    54.86
## 743    15.6        No     2.6          Yes    54.32
## 744    12.9       Yes     5.8          Yes    50.00
## 745    19.4        No     4.4          Yes    57.38
## 746    19.0        No     3.8          Yes    62.24
## 747    14.1       Yes     1.2          Yes    52.34
## 748    16.1       Yes     1.4          Yes    55.58
## 749    33.4        No     4.2          Yes    79.70
## 750    18.0       Yes    12.4          Yes    62.60
## 751    18.6       Yes     1.2          Yes    63.14
## 752    13.4       Yes    10.2          Yes    57.56
## 753    14.5        No     6.8          Yes    56.84
## 754    12.9       Yes     6.4          Yes    54.32
## 755    15.6        No     1.6          Yes    56.84
## 756    21.5        No     2.0          Yes    74.66
## 757    19.3        No     8.0          Yes    60.08
## 758    14.4        No     3.4          Yes    54.68
## 759    40.6        No     2.4          Yes    91.58
## 760    19.2        No     2.2          Yes    77.90
## 761    15.2       Yes     8.2          Yes    55.40
## 762    15.6       Yes     1.2          Yes    55.22
## 763    21.6        No    15.6          Yes    83.12
## 764    35.8        No    19.6          Yes    77.18
## 765    18.8        No    44.0          Yes    70.16
## 766    31.1        No    22.8          Yes    74.30
## 767    20.6       Yes     1.2          Yes    59.90
## 768    19.0        No    14.8          Yes    84.02
## 769    24.2        No     5.4          Yes    75.56
## 770    18.0       Yes     2.8          Yes    66.20
## 771    18.1        No    38.0          Yes    67.46
## 772    18.7       Yes     3.2          Yes    60.08
## 773    17.3       Yes     2.8          Yes    59.72
## 774    20.5        No     3.6          Yes    66.92
## 775    29.8       Yes     4.0          Yes    71.78
## 776    30.6        No     3.0          Yes    61.52
## 777    21.3        No    54.6          Yes    59.90
## 778    19.9       Yes     7.0          Yes    64.22
## 779    19.1        No     5.2          Yes    71.78
## 780    22.4        No    23.0          Yes    54.50
## 781    18.7       Yes    15.8          Yes    60.62
## 782    22.5       Yes    35.2          Yes    58.28
## 783    10.9       Yes     4.4          Yes    57.92
## 784    14.6       Yes     6.2          Yes    56.30
## 785    15.4       Yes     1.4          Yes    55.58
## 786    15.2       Yes     1.2          Yes    57.38
## 787    21.3        No     2.4          Yes    64.04
## 788    15.2       Yes     2.4          Yes    57.56
## 789    17.8        No     3.4          Yes    55.04
## 790    21.2        No    14.0          Yes    60.26
## 791    17.9        No     3.4          Yes    52.34
## 792    13.0       Yes    23.6          Yes    63.50
## 793    11.8       Yes     8.0          Yes    50.90
## 794    12.4       Yes     1.4          Yes    48.20
## 795    13.4       Yes     1.8          Yes    50.54
## 796    12.4        No     7.0          Yes    54.68
## 797    14.4        No     1.4          Yes    53.78
## 798    13.8       Yes     2.8          Yes    50.90
## 799    17.5        No    15.6          Yes    56.48
## 800    15.3       Yes    12.4          Yes    54.50
## 801    13.1       Yes    11.4          Yes    50.18
## 802    12.3        No     3.0          Yes    51.98
## 803    16.8        No     5.0          Yes    55.58
## 804    10.0       Yes    11.6          Yes    49.82
## 805    15.9        No     5.8          Yes    55.58
## 806    17.0        No     1.4          Yes    56.66
## 807    12.6        No     2.2          Yes    49.64
## 808    13.8        No     1.2          Yes    53.60
## 809    16.6        No     1.2          Yes    53.78
## 810     8.1        No     7.8          Yes    46.76
## 811    13.1       Yes     4.6          Yes    48.20
## 812    12.5        No     1.4          Yes    48.20
## 813    10.8        No     6.8          Yes    49.10
## 814    12.9       Yes     3.4          Yes    48.74
## 815    11.9        No     2.2          Yes    51.08
## 816    15.0        No     1.2          Yes    51.44
## 817    10.0       Yes     5.8          Yes    42.98
## 818    12.1        No     6.8          Yes    40.46
## 819    14.6        No     1.2          Yes    53.42
## 820    16.1        No     2.8          Yes    56.30
## 821    14.4        No     1.2          Yes    54.68
## 822    11.4       Yes     3.8          Yes    50.00
## 823    11.3        No     4.4          Yes    50.54
## 824     7.2       Yes    25.6          Yes    44.60
## 825    10.6       Yes     2.8          Yes    46.76
## 826    18.3        No     1.4          Yes    52.34
## 827    18.6        No     1.6          Yes    59.90
## 828    15.0       Yes    11.8          Yes    56.12
## 829    13.3        No     1.6          Yes    54.50
## 830    14.2       Yes     3.2          Yes    51.80
## 831     8.0       Yes     9.4          Yes    47.48
## 832    11.6       Yes     3.0          Yes    50.18
## 833    17.9        No     1.8          Yes    58.10
## 834    28.4        No    12.8          Yes    69.80
## 835    11.7        No     3.2          Yes    51.98
## 836    15.0       Yes     5.4          Yes    52.70
## 837    15.3       Yes     1.2          Yes    59.00
## 838    23.7        No     1.4          Yes    72.32
## 839    16.2       Yes     8.4          Yes    54.14
## 840    17.0        No    32.2          Yes    58.82
## 841    14.7       Yes     6.4          Yes    53.42
## 842    17.4        No     2.8          Yes    71.60
## 843    15.0        No     1.6          Yes    55.76
## 844    23.6        No     4.0          Yes    78.80
## 845    27.6        No    30.2          Yes    69.08
## 846    17.8       Yes     6.0          Yes    62.60
## 847    19.5        No     2.8          Yes    68.00
## 848    25.7        No     1.4          Yes    64.04
## 849    18.0       Yes     2.6          Yes    57.92
## 850    14.6       Yes     6.0          Yes    57.56
## 851    23.2        No     7.6          Yes    68.36
## 852    19.6        No    13.2          Yes    57.38
## 853    17.1       Yes     6.0          Yes    59.90
## 854    31.5        No     3.2          Yes    75.02
## 855    28.7        No    12.6          Yes    73.94
## 856    23.5       Yes     2.6          Yes    64.94
## 857    18.2       Yes    11.2          Yes    61.16
## 858    18.2       Yes     1.2          Yes    62.96
## 859    16.6        No     2.6          Yes    61.52
## 860    26.6        No    10.6          Yes    87.62
## 861    24.8        No     3.6          Yes    68.90
## 862    20.1       Yes    43.2          Yes    66.02
## 863    25.9        No     1.6          Yes    75.38
## 864    23.7       Yes     1.8          Yes    65.48
## 865    31.8        No     4.6          Yes    75.74
## 866    19.0        No     1.4          Yes    59.54
## 867    17.5        No     5.4          Yes    63.32
## 868    19.0        No    17.2          Yes    76.10
## 869    24.0        No     1.2          Yes    62.06
## 870    21.5       Yes     5.6          Yes    66.02
## 871    21.6       Yes    13.8          Yes    66.02
## 872    19.3        No     4.6          Yes    63.50
## 873    20.4        No     3.4          Yes    55.94
## 874    28.9        No     6.2          Yes    68.90
## 875    15.4        No     3.4          Yes    57.38
## 876    14.1       Yes    10.0          Yes    49.64
## 877    11.4        No    10.4          Yes    61.34
## 878    17.3        No     2.6          Yes    59.18
## 879    16.0       Yes     1.2          Yes    55.04
## 880    17.0        No    30.8          Yes    59.00
## 881    16.2        No    15.8          Yes    57.74
## 882    13.1        No     4.2          Yes    57.20
## 883    13.5       Yes     7.4          Yes    52.70
## 884    15.5        No     5.0          Yes    65.12
## 885    16.7        No     2.0          Yes    53.96
## 886    16.5        No     3.0          Yes    54.50
## 887    11.1       Yes     4.0          Yes    48.74
## 888    12.3       Yes    12.0          Yes    49.46
## 889    14.6        No     9.4          Yes    46.22
## 890    15.0        No     1.8          Yes    47.30
## 891    12.4        No     1.6          Yes    48.92
## 892    12.5       Yes     2.2          Yes    48.92
## 893    12.6        No     5.6          Yes    51.80
## 894    14.4        No     6.6          Yes    54.86
## 895    13.8        No     2.2          Yes    51.26
## 896    13.4       Yes     3.0          Yes    50.54
## 897    13.2        No     4.2          Yes    47.66
## 898     8.6        No    10.8          Yes    51.44
## 899    17.1        No    18.0          Yes    55.58
## 900    15.2        No     4.8          Yes    50.36
## 901    16.7        No     2.8          Yes    57.92
## 902    11.7        No    10.4          Yes    52.16
## 903    11.7       Yes     2.2          Yes    51.44
## 904    13.4       Yes     1.2          Yes    53.78
## 905    12.8        No     4.0          Yes    51.08
## 906    17.1        No    38.2          Yes    71.06
## 907    13.2       Yes     9.6          Yes    53.06
## 908    11.7        No     5.6          Yes    54.32
## 909    10.3        No     8.0          Yes    54.32
## 910    18.7        No     3.4          Yes    56.66
## 911    15.2       Yes    21.8          Yes    60.62
## 912    20.5       Yes    11.6          Yes    62.60
## 913    13.6        No     2.2          Yes    55.58
## 914    21.3        No     4.0          Yes    54.32
## 915    23.6        No     2.2          Yes    61.16
## 916    18.3        No    14.8          Yes    57.38
## 917    12.8        No    26.4          Yes    53.96
## 918    26.5        No    14.6          Yes    64.58
## 919    13.5       Yes     2.0          Yes    56.30
## 920    27.5        No     5.0          Yes    62.42
## 921    19.0        No    45.4          Yes    74.84
## 922    25.6        No    15.4          Yes    70.34
## 923    19.2        No    10.0          Yes    57.56
## 924    13.6       Yes    10.0          Yes    53.42
## 925    13.0        No    10.4          Yes    53.60
## 926    12.3       Yes     1.6          Yes    53.96
## 927    11.8       Yes     1.6          Yes    53.42
## 928    30.5        No    11.8          Yes    73.94
## 929    23.3       Yes     8.8          Yes    78.08
## 930    15.6        No     2.0          Yes    59.72
## 931    16.6       Yes     1.8          Yes    59.90
## 932    15.4        No     1.8          Yes    65.30
## 933    23.1        No     1.4          Yes    73.22
## 934    23.5       Yes    24.8          Yes    74.48
## 935    30.4        No     6.0          Yes    74.66
## 936    35.2        No     7.0          Yes    75.20
## 937    30.9       Yes     1.6          Yes    71.24
## 938    21.1       Yes    38.6          Yes    82.22
## 939    22.0        No     3.2          Yes    68.90
## 940    19.2       Yes     1.2          Yes    61.52
## 941    21.8        No     1.6          Yes    60.98
temp_model_2 <- lm_spec %>% 
  fit(Humidity3pm ~ Temp9amF + Humidity9am, data = melbourne) 
temp_model_2 %>%
  tidy()
## # A tibble: 3 × 5
##   term        estimate std.error statistic  p.value
##   <chr>          <dbl>     <dbl>     <dbl>    <dbl>
## 1 (Intercept)  16.6       5.45       3.05  2.38e- 3
## 2 Temp9amF      0.0598    0.0645     0.928 3.54e- 1
## 3 Humidity9am   0.573     0.0366    15.7   2.57e-49
temp_model_2 %>% 
  predict(new_data = data.frame(Temp9amF = 59, Humidity9am = 75))
## # A tibble: 1 × 1
##   .pred
##   <dbl>
## 1  63.1

# ---- Displayed code block 15 ----
library(mice)
data(mammalsleep)
mammalsleep <- mammalsleep %>% 
  filter(brw > 1) %>% 
  mutate(log_brw = log(brw))

lm_spec <- linear_reg() %>% 
  set_mode("regression") %>% 
  set_engine("lm")
mammalsleep_model <- lm_spec %>%
  fit(log_brw ~ gt, data = mammalsleep)

# ---- Displayed code block 16 ----
# PLOTS
ggplot(mammalsleep, aes(x = log_brw)) +
  geom_density()

# ---- Displayed code block 17 ----


mammalsleep %>% 
  ggplot( aes(x = log_brw, y = gt)) +
    geom_point()

# ---- Displayed code block 18 ----

mammalsleep_model %>% 
  augment(new_data = mammalsleep) %>% 
  ggplot(aes(x = .pred, y = .resid)) + 
geom_point() + 
geom_hline(yintercept = 0)
