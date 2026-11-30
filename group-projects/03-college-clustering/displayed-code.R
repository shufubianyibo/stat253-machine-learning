# Code extracted from visible R source blocks in report.html.
# This is not the original Rmd. Hidden chunks and chunk options cannot be recovered.
# It is an archive of displayed code, not a verified standalone script.

# ---- Displayed code block 1 ----
library(tidyverse)
library(fivethirtyeight)
library(factoextra)

# ---- Displayed code block 2 ----
college <- read.csv("https://bcheggeseth.github.io/253_spring_2024/data/Scorecard.csv")
labels <- read.csv("https://bcheggeseth.github.io/253_spring_2024/data/scorecardlabel.csv")

# ---- Displayed code block 3 ----
# Note: You may need to remove variables that don't vary in the subset with select(-var)
my_subset <- college %>%
filter(CONTROL == 2, HIGHDEG == 3, UGDS < 5000, MD_EARN_WNE_P6 > 30000) %>%
distinct(INSTNM,.keep_all = TRUE) %>%
pivot_longer(starts_with('PCIP'),names_to = 'varname',values_to = 'percent') %>%
left_join(labels) %>%
select(-varname) %>%
pivot_wider( names_from = deg_per, values_from=percent) %>%
select(INSTNM,starts_with('deg_per.'),MD_EARN_WNE_P6)  %>%
column_to_rownames("INSTNM") %>%
  select(-deg_per.library, -deg_per.military,-deg_per.science_technology)

# ---- Displayed code block 4 ----
my_subset
##                                                                    deg_per.agriculture
## Birmingham-Southern College                                                     0.0000
## Huntingdon College                                                              0.0000
## Arizona Christian University                                                    0.0000
## Lyon College                                                                    0.0000
## Ouachita Baptist University                                                     0.0000
## Harvey Mudd College                                                             0.0000
## Menlo College                                                                   0.0000
## Occidental College                                                              0.0000
## Pacific Union College                                                           0.0000
## Pitzer College                                                                  0.0000
## Pomona College                                                                  0.0000
## Thomas Aquinas College                                                          0.0000
## Westmont College                                                                0.0000
## Connecticut College                                                             0.0000
## Goodwin College                                                                 0.0000
## Eckerd College                                                                  0.0000
## Florida College                                                                 0.0000
## Ringling College of Art and Design                                              0.0000
## Agnes Scott College                                                             0.0000
## Morehouse College                                                               0.0000
## Oglethorpe University                                                           0.0000
## Spelman College                                                                 0.0000
## Augustana College                                                               0.0000
## Eureka College                                                                  0.0000
## Illinois Wesleyan University                                                    0.0000
## Illinois College                                                                0.0000
## Lakeview College of Nursing                                                     0.0000
## Monmouth College                                                                0.0000
## DePauw University                                                               0.0000
## Hanover College                                                                 0.0000
## Holy Cross College                                                              0.0000
## Mid-America College of Funeral Service                                          0.0000
## Wabash College                                                                  0.0000
## Central College                                                                 0.0000
## Coe College                                                                     0.0000
## Cornell College                                                                 0.0000
## Grinnell College                                                                0.0000
## Iowa Wesleyan University                                                        0.0000
## Luther College                                                                  0.0000
## Mercy College of Health Sciences                                                0.0000
## St Luke's College                                                               0.0000
## Wartburg College                                                                0.0000
## Bethany College                                                                 0.0000
## Bethel College-North Newton                                                     0.0000
## Hesston College                                                                 0.0000
## McPherson College                                                               0.0000
## Sterling College                                                                0.0000
## Centre College                                                                  0.0000
## Transylvania University                                                         0.0000
## Bates College                                                                   0.0000
## Bowdoin College                                                                 0.0000
## Colby College                                                                   0.0000
## Washington College                                                              0.0000
## Amherst College                                                                 0.0000
## Laboure College                                                                 0.0000
## Benjamin Franklin Institute of Technology                                       0.0000
## College of the Holy Cross                                                       0.0000
## Stonehill College                                                               0.0000
## Wellesley College                                                               0.0000
## Wheaton College                                                                 0.0000
## Albion College                                                                  0.0000
## Alma College                                                                    0.0000
## Hope College                                                                    0.0000
## Kalamazoo College                                                               0.0000
## Carleton College                                                                0.0000
## Gustavus Adolphus College                                                       0.0000
## Macalester College                                                              0.0000
## College of Saint Benedict                                                       0.0000
## St Olaf College                                                                 0.0000
## Dunwoody College of Technology                                                  0.0000
## Central Methodist University-College of Liberal Arts and Sciences               0.0000
## Ranken Technical College                                                        0.0000
## Westminster College                                                             0.0000
## Carroll College                                                                 0.0000
## Doane University                                                                0.0000
## Colby-Sawyer College                                                            0.0000
## Saint Anselm College                                                            0.0000
## Barnard College                                                                 0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                           0.0000
## Hamilton College                                                                0.0000
## Hartwick College                                                                0.0000
## Helene Fuld College of Nursing                                                  0.0000
## Maria College of Albany                                                         0.0000
## Marymount Manhattan College                                                     0.0000
## Trocaire College                                                                0.0000
## Union College                                                                   0.0000
## Vassar College                                                                  0.0000
## Belmont Abbey College                                                           0.0000
## Davidson College                                                                0.0000
## Guilford College                                                                0.0000
## North Carolina Wesleyan College                                                 0.0000
## Aultman College of Nursing and Health Sciences                                  0.0000
## Cincinnati College of Mortuary Science                                          0.0000
## Denison University                                                              0.0000
## Good Samaritan College of Nursing and Health Science                            0.0000
## Kenyon College                                                                  0.0000
## Mercy College of Ohio                                                           0.0000
## Ohio Wesleyan University                                                        0.0000
## Wilmington College                                                              0.2708
## The College of Wooster                                                          0.0000
## Linfield College-McMinnville Campus                                             0.0000
## Allegheny College                                                               0.0000
## Dickinson College                                                               0.0000
## Franklin and Marshall College                                                   0.0000
## Gettysburg College                                                              0.0000
## Haverford College                                                               0.0000
## Lafayette College                                                               0.0000
## Lycoming College                                                                0.0000
## Muhlenberg College                                                              0.0000
## Susquehanna University                                                          0.0000
## Swarthmore College                                                              0.0000
## Thiel College                                                                   0.0000
## Ursinus College                                                                 0.0000
## Wofford College                                                                 0.0000
## Presentation College                                                            0.0000
## Baptist Memorial College of Health Sciences                                     0.0000
## Maryville College                                                               0.0000
## McMurry University                                                              0.0000
## Southwestern University                                                         0.0000
## Averett University                                                              0.0180
## Bridgewater College                                                             0.0000
## Hampden-Sydney College                                                          0.0000
## Centra College of Nursing                                                       0.0000
## Sentara College of Health Sciences                                              0.0000
## Randolph-Macon College                                                          0.0000
## Bon Secours Memorial College of Nursing                                         0.0000
## Roanoke College                                                                 0.0000
## Whitman College                                                                 0.0000
## Beloit College                                                                  0.0000
## Ripon College                                                                   0.0000
## Johnson & Wales University-North Miami                                          0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences              0.0000
## Linfield College-School of Nursing                                              0.0000
## Pillar College                                                                  0.0000
## Flagler College-Tallahassee                                                     0.0000
## Johnson & Wales University-Charlotte                                            0.0000
## The King's College                                                              0.0000
## Whitworth University-Adult Degree Programs                                      0.0000
##                                                                    deg_per.resources
## Birmingham-Southern College                                                   0.0248
## Huntingdon College                                                            0.0000
## Arizona Christian University                                                  0.0000
## Lyon College                                                                  0.0000
## Ouachita Baptist University                                                   0.0030
## Harvey Mudd College                                                           0.0000
## Menlo College                                                                 0.0000
## Occidental College                                                            0.0609
## Pacific Union College                                                         0.0000
## Pitzer College                                                                0.0827
## Pomona College                                                                0.0239
## Thomas Aquinas College                                                        0.0000
## Westmont College                                                              0.0000
## Connecticut College                                                           0.0000
## Goodwin College                                                               0.0113
## Eckerd College                                                                0.1152
## Florida College                                                               0.0000
## Ringling College of Art and Design                                            0.0000
## Agnes Scott College                                                           0.0000
## Morehouse College                                                             0.0000
## Oglethorpe University                                                         0.0000
## Spelman College                                                               0.0179
## Augustana College                                                             0.0242
## Eureka College                                                                0.0247
## Illinois Wesleyan University                                                  0.0223
## Illinois College                                                              0.0144
## Lakeview College of Nursing                                                   0.0000
## Monmouth College                                                              0.0149
## DePauw University                                                             0.0167
## Hanover College                                                               0.0218
## Holy Cross College                                                            0.0000
## Mid-America College of Funeral Service                                        0.0000
## Wabash College                                                                0.0000
## Central College                                                               0.0191
## Coe College                                                                   0.0036
## Cornell College                                                               0.0182
## Grinnell College                                                              0.0000
## Iowa Wesleyan University                                                      0.0000
## Luther College                                                                0.0527
## Mercy College of Health Sciences                                              0.0000
## St Luke's College                                                             0.0000
## Wartburg College                                                              0.0137
## Bethany College                                                               0.0000
## Bethel College-North Newton                                                   0.0000
## Hesston College                                                               0.0000
## McPherson College                                                             0.0082
## Sterling College                                                              0.0000
## Centre College                                                                0.0364
## Transylvania University                                                       0.0000
## Bates College                                                                 0.0677
## Bowdoin College                                                               0.0000
## Colby College                                                                 0.0806
## Washington College                                                            0.0690
## Amherst College                                                               0.0237
## Laboure College                                                               0.0000
## Benjamin Franklin Institute of Technology                                     0.0000
## College of the Holy Cross                                                     0.0068
## Stonehill College                                                             0.0239
## Wellesley College                                                             0.0170
## Wheaton College                                                               0.0199
## Albion College                                                                0.0179
## Alma College                                                                  0.0304
## Hope College                                                                  0.0000
## Kalamazoo College                                                             0.0000
## Carleton College                                                              0.0164
## Gustavus Adolphus College                                                     0.0235
## Macalester College                                                            0.0447
## College of Saint Benedict                                                     0.0159
## St Olaf College                                                               0.0191
## Dunwoody College of Technology                                                0.0000
## Central Methodist University-College of Liberal Arts and Sciences             0.0129
## Ranken Technical College                                                      0.0000
## Westminster College                                                           0.0172
## Carroll College                                                               0.0280
## Doane University                                                              0.0176
## Colby-Sawyer College                                                          0.0500
## Saint Anselm College                                                          0.0021
## Barnard College                                                               0.0230
## Phillips School of Nursing at Mount Sinai Beth Israel                         0.0000
## Hamilton College                                                              0.0377
## Hartwick College                                                              0.0000
## Helene Fuld College of Nursing                                                0.0000
## Maria College of Albany                                                       0.0000
## Marymount Manhattan College                                                   0.0024
## Trocaire College                                                              0.0000
## Union College                                                                 0.0220
## Vassar College                                                                0.0171
## Belmont Abbey College                                                         0.0000
## Davidson College                                                              0.0362
## Guilford College                                                              0.0112
## North Carolina Wesleyan College                                               0.0056
## Aultman College of Nursing and Health Sciences                                0.0000
## Cincinnati College of Mortuary Science                                        0.0000
## Denison University                                                            0.0326
## Good Samaritan College of Nursing and Health Science                          0.0000
## Kenyon College                                                                0.0025
## Mercy College of Ohio                                                         0.0000
## Ohio Wesleyan University                                                      0.0118
## Wilmington College                                                            0.0000
## The College of Wooster                                                        0.0000
## Linfield College-McMinnville Campus                                           0.0235
## Allegheny College                                                             0.1211
## Dickinson College                                                             0.0491
## Franklin and Marshall College                                                 0.0288
## Gettysburg College                                                            0.0381
## Haverford College                                                             0.0000
## Lafayette College                                                             0.0095
## Lycoming College                                                              0.0000
## Muhlenberg College                                                            0.0153
## Susquehanna University                                                        0.0064
## Swarthmore College                                                            0.0023
## Thiel College                                                                 0.0325
## Ursinus College                                                               0.0260
## Wofford College                                                               0.0208
## Presentation College                                                          0.0000
## Baptist Memorial College of Health Sciences                                   0.0000
## Maryville College                                                             0.0338
## McMurry University                                                            0.0000
## Southwestern University                                                       0.0307
## Averett University                                                            0.0240
## Bridgewater College                                                           0.0313
## Hampden-Sydney College                                                        0.0000
## Centra College of Nursing                                                     0.0000
## Sentara College of Health Sciences                                            0.0000
## Randolph-Macon College                                                        0.0438
## Bon Secours Memorial College of Nursing                                       0.0000
## Roanoke College                                                               0.0307
## Whitman College                                                               0.0000
## Beloit College                                                                0.0305
## Ripon College                                                                 0.0126
## Johnson & Wales University-North Miami                                        0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences            0.0000
## Linfield College-School of Nursing                                            0.0000
## Pillar College                                                                0.0000
## Flagler College-Tallahassee                                                   0.0000
## Johnson & Wales University-Charlotte                                          0.0000
## The King's College                                                            0.0000
## Whitworth University-Adult Degree Programs                                    0.0000
##                                                                    deg_per.architecture
## Birmingham-Southern College                                                      0.0000
## Huntingdon College                                                               0.0000
## Arizona Christian University                                                     0.0000
## Lyon College                                                                     0.0000
## Ouachita Baptist University                                                      0.0000
## Harvey Mudd College                                                              0.0000
## Menlo College                                                                    0.0000
## Occidental College                                                               0.0000
## Pacific Union College                                                            0.0000
## Pitzer College                                                                   0.0000
## Pomona College                                                                   0.0000
## Thomas Aquinas College                                                           0.0000
## Westmont College                                                                 0.0000
## Connecticut College                                                              0.0142
## Goodwin College                                                                  0.0000
## Eckerd College                                                                   0.0000
## Florida College                                                                  0.0000
## Ringling College of Art and Design                                               0.0000
## Agnes Scott College                                                              0.0000
## Morehouse College                                                                0.0000
## Oglethorpe University                                                            0.0000
## Spelman College                                                                  0.0000
## Augustana College                                                                0.0000
## Eureka College                                                                   0.0000
## Illinois Wesleyan University                                                     0.0000
## Illinois College                                                                 0.0000
## Lakeview College of Nursing                                                      0.0000
## Monmouth College                                                                 0.0000
## DePauw University                                                                0.0000
## Hanover College                                                                  0.0000
## Holy Cross College                                                               0.0000
## Mid-America College of Funeral Service                                           0.0000
## Wabash College                                                                   0.0000
## Central College                                                                  0.0000
## Coe College                                                                      0.0000
## Cornell College                                                                  0.0000
## Grinnell College                                                                 0.0000
## Iowa Wesleyan University                                                         0.0000
## Luther College                                                                   0.0000
## Mercy College of Health Sciences                                                 0.0000
## St Luke's College                                                                0.0000
## Wartburg College                                                                 0.0000
## Bethany College                                                                  0.0000
## Bethel College-North Newton                                                      0.0000
## Hesston College                                                                  0.0000
## McPherson College                                                                0.0000
## Sterling College                                                                 0.0000
## Centre College                                                                   0.0000
## Transylvania University                                                          0.0000
## Bates College                                                                    0.0000
## Bowdoin College                                                                  0.0000
## Colby College                                                                    0.0000
## Washington College                                                               0.0000
## Amherst College                                                                  0.0086
## Laboure College                                                                  0.0000
## Benjamin Franklin Institute of Technology                                        0.0000
## College of the Holy Cross                                                        0.0000
## Stonehill College                                                                0.0000
## Wellesley College                                                                0.0102
## Wheaton College                                                                  0.0000
## Albion College                                                                   0.0000
## Alma College                                                                     0.0000
## Hope College                                                                     0.0000
## Kalamazoo College                                                                0.0000
## Carleton College                                                                 0.0000
## Gustavus Adolphus College                                                        0.0000
## Macalester College                                                               0.0000
## College of Saint Benedict                                                        0.0000
## St Olaf College                                                                  0.0000
## Dunwoody College of Technology                                                   0.0472
## Central Methodist University-College of Liberal Arts and Sciences                0.0000
## Ranken Technical College                                                         0.0072
## Westminster College                                                              0.0000
## Carroll College                                                                  0.0000
## Doane University                                                                 0.0000
## Colby-Sawyer College                                                             0.0000
## Saint Anselm College                                                             0.0000
## Barnard College                                                                  0.0123
## Phillips School of Nursing at Mount Sinai Beth Israel                            0.0000
## Hamilton College                                                                 0.0000
## Hartwick College                                                                 0.0000
## Helene Fuld College of Nursing                                                   0.0000
## Maria College of Albany                                                          0.0000
## Marymount Manhattan College                                                      0.0000
## Trocaire College                                                                 0.0000
## Union College                                                                    0.0000
## Vassar College                                                                   0.0000
## Belmont Abbey College                                                            0.0000
## Davidson College                                                                 0.0000
## Guilford College                                                                 0.0000
## North Carolina Wesleyan College                                                  0.0000
## Aultman College of Nursing and Health Sciences                                   0.0000
## Cincinnati College of Mortuary Science                                           0.0000
## Denison University                                                               0.0000
## Good Samaritan College of Nursing and Health Science                             0.0000
## Kenyon College                                                                   0.0000
## Mercy College of Ohio                                                            0.0000
## Ohio Wesleyan University                                                         0.0000
## Wilmington College                                                               0.0000
## The College of Wooster                                                           0.0000
## Linfield College-McMinnville Campus                                              0.0000
## Allegheny College                                                                0.0000
## Dickinson College                                                                0.0000
## Franklin and Marshall College                                                    0.0000
## Gettysburg College                                                               0.0000
## Haverford College                                                                0.0283
## Lafayette College                                                                0.0000
## Lycoming College                                                                 0.0000
## Muhlenberg College                                                               0.0000
## Susquehanna University                                                           0.0000
## Swarthmore College                                                               0.0000
## Thiel College                                                                    0.0000
## Ursinus College                                                                  0.0000
## Wofford College                                                                  0.0000
## Presentation College                                                             0.0000
## Baptist Memorial College of Health Sciences                                      0.0000
## Maryville College                                                                0.0000
## McMurry University                                                               0.0000
## Southwestern University                                                          0.0000
## Averett University                                                               0.0000
## Bridgewater College                                                              0.0000
## Hampden-Sydney College                                                           0.0000
## Centra College of Nursing                                                        0.0000
## Sentara College of Health Sciences                                               0.0000
## Randolph-Macon College                                                           0.0000
## Bon Secours Memorial College of Nursing                                          0.0000
## Roanoke College                                                                  0.0000
## Whitman College                                                                  0.0000
## Beloit College                                                                   0.0000
## Ripon College                                                                    0.0000
## Johnson & Wales University-North Miami                                           0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences               0.0000
## Linfield College-School of Nursing                                               0.0000
## Pillar College                                                                   0.0000
## Flagler College-Tallahassee                                                      0.0000
## Johnson & Wales University-Charlotte                                             0.0000
## The King's College                                                               0.0000
## Whitworth University-Adult Degree Programs                                       0.0000
##                                                                    deg_per.ethnic_cultural_gender
## Birmingham-Southern College                                                                0.0213
## Huntingdon College                                                                         0.0000
## Arizona Christian University                                                               0.0000
## Lyon College                                                                               0.0000
## Ouachita Baptist University                                                                0.0000
## Harvey Mudd College                                                                        0.0000
## Menlo College                                                                              0.0000
## Occidental College                                                                         0.0079
## Pacific Union College                                                                      0.0000
## Pitzer College                                                                             0.0276
## Pomona College                                                                             0.0263
## Thomas Aquinas College                                                                     0.0000
## Westmont College                                                                           0.0000
## Connecticut College                                                                        0.0519
## Goodwin College                                                                            0.0000
## Eckerd College                                                                             0.0206
## Florida College                                                                            0.0000
## Ringling College of Art and Design                                                         0.0000
## Agnes Scott College                                                                        0.0159
## Morehouse College                                                                          0.0050
## Oglethorpe University                                                                      0.0000
## Spelman College                                                                            0.0471
## Augustana College                                                                          0.0129
## Eureka College                                                                             0.0000
## Illinois Wesleyan University                                                               0.0050
## Illinois College                                                                           0.0144
## Lakeview College of Nursing                                                                0.0000
## Monmouth College                                                                           0.0000
## DePauw University                                                                          0.0146
## Hanover College                                                                            0.0000
## Holy Cross College                                                                         0.0000
## Mid-America College of Funeral Service                                                     0.0000
## Wabash College                                                                             0.0101
## Central College                                                                            0.0000
## Coe College                                                                                0.0182
## Cornell College                                                                            0.0227
## Grinnell College                                                                           0.0156
## Iowa Wesleyan University                                                                   0.0000
## Luther College                                                                             0.0021
## Mercy College of Health Sciences                                                           0.0000
## St Luke's College                                                                          0.0000
## Wartburg College                                                                           0.0000
## Bethany College                                                                            0.0000
## Bethel College-North Newton                                                                0.0000
## Hesston College                                                                            0.0000
## McPherson College                                                                          0.0000
## Sterling College                                                                           0.0000
## Centre College                                                                             0.0000
## Transylvania University                                                                    0.0000
## Bates College                                                                              0.0296
## Bowdoin College                                                                            0.0736
## Colby College                                                                              0.0413
## Washington College                                                                         0.0031
## Amherst College                                                                            0.0817
## Laboure College                                                                            0.0000
## Benjamin Franklin Institute of Technology                                                  0.0000
## College of the Holy Cross                                                                  0.0000
## Stonehill College                                                                          0.0055
## Wellesley College                                                                          0.0560
## Wheaton College                                                                            0.0256
## Albion College                                                                             0.0036
## Alma College                                                                               0.0000
## Hope College                                                                               0.0014
## Kalamazoo College                                                                          0.0160
## Carleton College                                                                           0.0370
## Gustavus Adolphus College                                                                  0.0235
## Macalester College                                                                         0.0078
## College of Saint Benedict                                                                  0.0080
## St Olaf College                                                                            0.0338
## Dunwoody College of Technology                                                             0.0000
## Central Methodist University-College of Liberal Arts and Sciences                          0.0000
## Ranken Technical College                                                                   0.0000
## Westminster College                                                                        0.0000
## Carroll College                                                                            0.0000
## Doane University                                                                           0.0000
## Colby-Sawyer College                                                                       0.0000
## Saint Anselm College                                                                       0.0021
## Barnard College                                                                            0.0722
## Phillips School of Nursing at Mount Sinai Beth Israel                                      0.0000
## Hamilton College                                                                           0.0377
## Hartwick College                                                                           0.0000
## Helene Fuld College of Nursing                                                             0.0000
## Maria College of Albany                                                                    0.0000
## Marymount Manhattan College                                                                0.0000
## Trocaire College                                                                           0.0000
## Union College                                                                              0.0060
## Vassar College                                                                             0.0325
## Belmont Abbey College                                                                      0.0000
## Davidson College                                                                           0.0384
## Guilford College                                                                           0.0112
## North Carolina Wesleyan College                                                            0.0000
## Aultman College of Nursing and Health Sciences                                             0.0000
## Cincinnati College of Mortuary Science                                                     0.0000
## Denison University                                                                         0.0115
## Good Samaritan College of Nursing and Health Science                                       0.0000
## Kenyon College                                                                             0.0025
## Mercy College of Ohio                                                                      0.0000
## Ohio Wesleyan University                                                                   0.0118
## Wilmington College                                                                         0.0000
## The College of Wooster                                                                     0.0234
## Linfield College-McMinnville Campus                                                        0.0029
## Allegheny College                                                                          0.0000
## Dickinson College                                                                          0.0774
## Franklin and Marshall College                                                              0.0054
## Gettysburg College                                                                         0.0298
## Haverford College                                                                          0.0000
## Lafayette College                                                                          0.0142
## Lycoming College                                                                           0.0000
## Muhlenberg College                                                                         0.0136
## Susquehanna University                                                                     0.0000
## Swarthmore College                                                                         0.0114
## Thiel College                                                                              0.0000
## Ursinus College                                                                            0.0078
## Wofford College                                                                            0.0000
## Presentation College                                                                       0.0000
## Baptist Memorial College of Health Sciences                                                0.0000
## Maryville College                                                                          0.0000
## McMurry University                                                                         0.0000
## Southwestern University                                                                    0.0123
## Averett University                                                                         0.0000
## Bridgewater College                                                                        0.0000
## Hampden-Sydney College                                                                     0.0000
## Centra College of Nursing                                                                  0.0000
## Sentara College of Health Sciences                                                         0.0000
## Randolph-Macon College                                                                     0.0125
## Bon Secours Memorial College of Nursing                                                    0.0000
## Roanoke College                                                                            0.0000
## Whitman College                                                                            0.0160
## Beloit College                                                                             0.0076
## Ripon College                                                                              0.0000
## Johnson & Wales University-North Miami                                                     0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                         0.0000
## Linfield College-School of Nursing                                                         0.0000
## Pillar College                                                                             0.0000
## Flagler College-Tallahassee                                                                0.0000
## Johnson & Wales University-Charlotte                                                       0.0000
## The King's College                                                                         0.0000
## Whitworth University-Adult Degree Programs                                                 0.0000
##                                                                    deg_per.communication
## Birmingham-Southern College                                                       0.0284
## Huntingdon College                                                                0.0261
## Arizona Christian University                                                      0.0599
## Lyon College                                                                      0.0000
## Ouachita Baptist University                                                       0.0515
## Harvey Mudd College                                                               0.0000
## Menlo College                                                                     0.0000
## Occidental College                                                                0.0000
## Pacific Union College                                                             0.0632
## Pitzer College                                                                    0.0551
## Pomona College                                                                    0.0382
## Thomas Aquinas College                                                            0.0000
## Westmont College                                                                  0.0814
## Connecticut College                                                               0.0000
## Goodwin College                                                                   0.0000
## Eckerd College                                                                    0.0247
## Florida College                                                                   0.0696
## Ringling College of Art and Design                                                0.0255
## Agnes Scott College                                                               0.0000
## Morehouse College                                                                 0.0000
## Oglethorpe University                                                             0.0000
## Spelman College                                                                   0.0000
## Augustana College                                                                 0.0404
## Eureka College                                                                    0.0556
## Illinois Wesleyan University                                                      0.0000
## Illinois College                                                                  0.0000
## Lakeview College of Nursing                                                       0.0000
## Monmouth College                                                                  0.0896
## DePauw University                                                                 0.1313
## Hanover College                                                                   0.1223
## Holy Cross College                                                                0.0753
## Mid-America College of Funeral Service                                            0.0000
## Wabash College                                                                    0.0000
## Central College                                                                   0.0478
## Coe College                                                                       0.0327
## Cornell College                                                                   0.0000
## Grinnell College                                                                  0.0000
## Iowa Wesleyan University                                                          0.0000
## Luther College                                                                    0.0274
## Mercy College of Health Sciences                                                  0.0000
## St Luke's College                                                                 0.0000
## Wartburg College                                                                  0.0632
## Bethany College                                                                   0.0000
## Bethel College-North Newton                                                       0.0417
## Hesston College                                                                   0.0000
## McPherson College                                                                 0.0656
## Sterling College                                                                  0.0776
## Centre College                                                                    0.0000
## Transylvania University                                                           0.0474
## Bates College                                                                     0.0000
## Bowdoin College                                                                   0.0000
## Colby College                                                                     0.0000
## Washington College                                                                0.0000
## Amherst College                                                                   0.0000
## Laboure College                                                                   0.0000
## Benjamin Franklin Institute of Technology                                         0.0000
## College of the Holy Cross                                                         0.0000
## Stonehill College                                                                 0.0495
## Wellesley College                                                                 0.0000
## Wheaton College                                                                   0.0000
## Albion College                                                                    0.0643
## Alma College                                                                      0.0574
## Hope College                                                                      0.0362
## Kalamazoo College                                                                 0.0000
## Carleton College                                                                  0.0000
## Gustavus Adolphus College                                                         0.0502
## Macalester College                                                                0.0136
## College of Saint Benedict                                                         0.0000
## St Olaf College                                                                   0.0000
## Dunwoody College of Technology                                                    0.0000
## Central Methodist University-College of Liberal Arts and Sciences                 0.0345
## Ranken Technical College                                                          0.0000
## Westminster College                                                               0.0000
## Carroll College                                                                   0.0350
## Doane University                                                                  0.0220
## Colby-Sawyer College                                                              0.0143
## Saint Anselm College                                                              0.0696
## Barnard College                                                                   0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                             0.0000
## Hamilton College                                                                  0.0000
## Hartwick College                                                                  0.0000
## Helene Fuld College of Nursing                                                    0.0000
## Maria College of Albany                                                           0.0000
## Marymount Manhattan College                                                       0.1271
## Trocaire College                                                                  0.0000
## Union College                                                                     0.0000
## Vassar College                                                                    0.0325
## Belmont Abbey College                                                             0.0000
## Davidson College                                                                  0.0000
## Guilford College                                                                  0.0000
## North Carolina Wesleyan College                                                   0.0000
## Aultman College of Nursing and Health Sciences                                    0.0000
## Cincinnati College of Mortuary Science                                            0.0000
## Denison University                                                                0.1111
## Good Samaritan College of Nursing and Health Science                              0.0000
## Kenyon College                                                                    0.0000
## Mercy College of Ohio                                                             0.0000
## Ohio Wesleyan University                                                          0.0088
## Wilmington College                                                                0.0289
## The College of Wooster                                                            0.0467
## Linfield College-McMinnville Campus                                               0.0528
## Allegheny College                                                                 0.0825
## Dickinson College                                                                 0.0000
## Franklin and Marshall College                                                     0.0000
## Gettysburg College                                                                0.0000
## Haverford College                                                                 0.0000
## Lafayette College                                                                 0.0000
## Lycoming College                                                                  0.0228
## Muhlenberg College                                                                0.0765
## Susquehanna University                                                            0.1040
## Swarthmore College                                                                0.0000
## Thiel College                                                                     0.0455
## Ursinus College                                                                   0.0729
## Wofford College                                                                   0.0000
## Presentation College                                                              0.0486
## Baptist Memorial College of Health Sciences                                       0.0000
## Maryville College                                                                 0.0000
## McMurry University                                                                0.0000
## Southwestern University                                                           0.0920
## Averett University                                                                0.0240
## Bridgewater College                                                               0.0418
## Hampden-Sydney College                                                            0.0000
## Centra College of Nursing                                                         0.0000
## Sentara College of Health Sciences                                                0.0000
## Randolph-Macon College                                                            0.0906
## Bon Secours Memorial College of Nursing                                           0.0000
## Roanoke College                                                                   0.0789
## Whitman College                                                                   0.0133
## Beloit College                                                                    0.0000
## Ripon College                                                                     0.0189
## Johnson & Wales University-North Miami                                            0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                0.0000
## Linfield College-School of Nursing                                                0.0000
## Pillar College                                                                    0.0000
## Flagler College-Tallahassee                                                       0.1618
## Johnson & Wales University-Charlotte                                              0.0000
## The King's College                                                                0.0000
## Whitworth University-Adult Degree Programs                                        0.0000
##                                                                    deg_per.communications_technology
## Birmingham-Southern College                                                                   0.0000
## Huntingdon College                                                                            0.0000
## Arizona Christian University                                                                  0.0000
## Lyon College                                                                                  0.0000
## Ouachita Baptist University                                                                   0.0000
## Harvey Mudd College                                                                           0.0000
## Menlo College                                                                                 0.0000
## Occidental College                                                                            0.0000
## Pacific Union College                                                                         0.0000
## Pitzer College                                                                                0.0000
## Pomona College                                                                                0.0000
## Thomas Aquinas College                                                                        0.0000
## Westmont College                                                                              0.0000
## Connecticut College                                                                           0.0000
## Goodwin College                                                                               0.0000
## Eckerd College                                                                                0.0000
## Florida College                                                                               0.0000
## Ringling College of Art and Design                                                            0.2655
## Agnes Scott College                                                                           0.0000
## Morehouse College                                                                             0.0000
## Oglethorpe University                                                                         0.0000
## Spelman College                                                                               0.0000
## Augustana College                                                                             0.0000
## Eureka College                                                                                0.0000
## Illinois Wesleyan University                                                                  0.0000
## Illinois College                                                                              0.0000
## Lakeview College of Nursing                                                                   0.0000
## Monmouth College                                                                              0.0000
## DePauw University                                                                             0.0000
## Hanover College                                                                               0.0000
## Holy Cross College                                                                            0.0000
## Mid-America College of Funeral Service                                                        0.0000
## Wabash College                                                                                0.0000
## Central College                                                                               0.0000
## Coe College                                                                                   0.0000
## Cornell College                                                                               0.0000
## Grinnell College                                                                              0.0000
## Iowa Wesleyan University                                                                      0.0000
## Luther College                                                                                0.0000
## Mercy College of Health Sciences                                                              0.0000
## St Luke's College                                                                             0.0000
## Wartburg College                                                                              0.0000
## Bethany College                                                                               0.0000
## Bethel College-North Newton                                                                   0.0000
## Hesston College                                                                               0.0000
## McPherson College                                                                             0.0000
## Sterling College                                                                              0.0000
## Centre College                                                                                0.0000
## Transylvania University                                                                       0.0000
## Bates College                                                                                 0.0000
## Bowdoin College                                                                               0.0000
## Colby College                                                                                 0.0000
## Washington College                                                                            0.0000
## Amherst College                                                                               0.0000
## Laboure College                                                                               0.0000
## Benjamin Franklin Institute of Technology                                                     0.0000
## College of the Holy Cross                                                                     0.0000
## Stonehill College                                                                             0.0000
## Wellesley College                                                                             0.0000
## Wheaton College                                                                               0.0000
## Albion College                                                                                0.0000
## Alma College                                                                                  0.0000
## Hope College                                                                                  0.0000
## Kalamazoo College                                                                             0.0000
## Carleton College                                                                              0.0000
## Gustavus Adolphus College                                                                     0.0000
## Macalester College                                                                            0.0000
## College of Saint Benedict                                                                     0.0000
## St Olaf College                                                                               0.0000
## Dunwoody College of Technology                                                                0.0067
## Central Methodist University-College of Liberal Arts and Sciences                             0.0000
## Ranken Technical College                                                                      0.0000
## Westminster College                                                                           0.0000
## Carroll College                                                                               0.0000
## Doane University                                                                              0.0000
## Colby-Sawyer College                                                                          0.0000
## Saint Anselm College                                                                          0.0000
## Barnard College                                                                               0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                         0.0000
## Hamilton College                                                                              0.0000
## Hartwick College                                                                              0.0000
## Helene Fuld College of Nursing                                                                0.0000
## Maria College of Albany                                                                       0.0000
## Marymount Manhattan College                                                                   0.0000
## Trocaire College                                                                              0.0000
## Union College                                                                                 0.0000
## Vassar College                                                                                0.0000
## Belmont Abbey College                                                                         0.0000
## Davidson College                                                                              0.0000
## Guilford College                                                                              0.0000
## North Carolina Wesleyan College                                                               0.0000
## Aultman College of Nursing and Health Sciences                                                0.0000
## Cincinnati College of Mortuary Science                                                        0.0000
## Denison University                                                                            0.0000
## Good Samaritan College of Nursing and Health Science                                          0.0000
## Kenyon College                                                                                0.0000
## Mercy College of Ohio                                                                         0.0000
## Ohio Wesleyan University                                                                      0.0000
## Wilmington College                                                                            0.0000
## The College of Wooster                                                                        0.0000
## Linfield College-McMinnville Campus                                                           0.0000
## Allegheny College                                                                             0.0000
## Dickinson College                                                                             0.0000
## Franklin and Marshall College                                                                 0.0000
## Gettysburg College                                                                            0.0000
## Haverford College                                                                             0.0000
## Lafayette College                                                                             0.0000
## Lycoming College                                                                              0.0000
## Muhlenberg College                                                                            0.0000
## Susquehanna University                                                                        0.0000
## Swarthmore College                                                                            0.0000
## Thiel College                                                                                 0.0000
## Ursinus College                                                                               0.0000
## Wofford College                                                                               0.0000
## Presentation College                                                                          0.0000
## Baptist Memorial College of Health Sciences                                                   0.0000
## Maryville College                                                                             0.0000
## McMurry University                                                                            0.0000
## Southwestern University                                                                       0.0000
## Averett University                                                                            0.0000
## Bridgewater College                                                                           0.0000
## Hampden-Sydney College                                                                        0.0000
## Centra College of Nursing                                                                     0.0000
## Sentara College of Health Sciences                                                            0.0000
## Randolph-Macon College                                                                        0.0000
## Bon Secours Memorial College of Nursing                                                       0.0000
## Roanoke College                                                                               0.0000
## Whitman College                                                                               0.0000
## Beloit College                                                                                0.0000
## Ripon College                                                                                 0.0000
## Johnson & Wales University-North Miami                                                        0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                            0.0000
## Linfield College-School of Nursing                                                            0.0000
## Pillar College                                                                                0.0000
## Flagler College-Tallahassee                                                                   0.0000
## Johnson & Wales University-Charlotte                                                          0.0000
## The King's College                                                                            0.0000
## Whitworth University-Adult Degree Programs                                                    0.0000
##                                                                    deg_per.computer
## Birmingham-Southern College                                                  0.0000
## Huntingdon College                                                           0.0000
## Arizona Christian University                                                 0.0000
## Lyon College                                                                 0.0476
## Ouachita Baptist University                                                  0.0121
## Harvey Mudd College                                                          0.2391
## Menlo College                                                                0.0000
## Occidental College                                                           0.0039
## Pacific Union College                                                        0.0000
## Pitzer College                                                               0.0118
## Pomona College                                                               0.1122
## Thomas Aquinas College                                                       0.0000
## Westmont College                                                             0.0262
## Connecticut College                                                          0.0377
## Goodwin College                                                              0.0000
## Eckerd College                                                               0.0206
## Florida College                                                              0.0000
## Ringling College of Art and Design                                           0.0000
## Agnes Scott College                                                          0.0000
## Morehouse College                                                            0.0578
## Oglethorpe University                                                        0.0000
## Spelman College                                                              0.0247
## Augustana College                                                            0.0210
## Eureka College                                                               0.0000
## Illinois Wesleyan University                                                 0.0198
## Illinois College                                                             0.0048
## Lakeview College of Nursing                                                  0.0000
## Monmouth College                                                             0.0112
## DePauw University                                                            0.0646
## Hanover College                                                              0.0393
## Holy Cross College                                                           0.0000
## Mid-America College of Funeral Service                                       0.0000
## Wabash College                                                               0.0000
## Central College                                                              0.0382
## Coe College                                                                  0.0182
## Cornell College                                                              0.0409
## Grinnell College                                                             0.0961
## Iowa Wesleyan University                                                     0.0000
## Luther College                                                               0.0316
## Mercy College of Health Sciences                                             0.0000
## St Luke's College                                                            0.0000
## Wartburg College                                                             0.0192
## Bethany College                                                              0.0000
## Bethel College-North Newton                                                  0.0104
## Hesston College                                                              0.0000
## McPherson College                                                            0.0000
## Sterling College                                                             0.0000
## Centre College                                                               0.0545
## Transylvania University                                                      0.0190
## Bates College                                                                0.0000
## Bowdoin College                                                              0.0593
## Colby College                                                                0.0227
## Washington College                                                           0.0219
## Amherst College                                                              0.0538
## Laboure College                                                              0.0000
## Benjamin Franklin Institute of Technology                                    0.0000
## College of the Holy Cross                                                    0.0176
## Stonehill College                                                            0.0275
## Wellesley College                                                            0.1324
## Wheaton College                                                              0.0256
## Albion College                                                               0.0000
## Alma College                                                                 0.0034
## Hope College                                                                 0.0145
## Kalamazoo College                                                            0.0577
## Carleton College                                                             0.1150
## Gustavus Adolphus College                                                    0.0266
## Macalester College                                                           0.0311
## College of Saint Benedict                                                    0.0159
## St Olaf College                                                              0.0279
## Dunwoody College of Technology                                               0.1618
## Central Methodist University-College of Liberal Arts and Sciences            0.0431
## Ranken Technical College                                                     0.0751
## Westminster College                                                          0.0402
## Carroll College                                                              0.0420
## Doane University                                                             0.0264
## Colby-Sawyer College                                                         0.0000
## Saint Anselm College                                                         0.0232
## Barnard College                                                              0.0292
## Phillips School of Nursing at Mount Sinai Beth Israel                        0.0000
## Hamilton College                                                             0.0252
## Hartwick College                                                             0.0438
## Helene Fuld College of Nursing                                               0.0000
## Maria College of Albany                                                      0.0000
## Marymount Manhattan College                                                  0.0000
## Trocaire College                                                             0.0021
## Union College                                                                0.0321
## Vassar College                                                               0.0427
## Belmont Abbey College                                                        0.0000
## Davidson College                                                             0.0021
## Guilford College                                                             0.0595
## North Carolina Wesleyan College                                              0.0502
## Aultman College of Nursing and Health Sciences                               0.0000
## Cincinnati College of Mortuary Science                                       0.0000
## Denison University                                                           0.0326
## Good Samaritan College of Nursing and Health Science                         0.0000
## Kenyon College                                                               0.0000
## Mercy College of Ohio                                                        0.0000
## Ohio Wesleyan University                                                     0.0088
## Wilmington College                                                           0.0000
## The College of Wooster                                                       0.0234
## Linfield College-McMinnville Campus                                          0.0059
## Allegheny College                                                            0.0232
## Dickinson College                                                            0.0226
## Franklin and Marshall College                                                0.0198
## Gettysburg College                                                           0.0000
## Haverford College                                                            0.0472
## Lafayette College                                                            0.0268
## Lycoming College                                                             0.0000
## Muhlenberg College                                                           0.0051
## Susquehanna University                                                       0.0212
## Swarthmore College                                                           0.1230
## Thiel College                                                                0.0390
## Ursinus College                                                              0.0130
## Wofford College                                                              0.0208
## Presentation College                                                         0.0000
## Baptist Memorial College of Health Sciences                                  0.0000
## Maryville College                                                            0.0097
## McMurry University                                                           0.0397
## Southwestern University                                                      0.0123
## Averett University                                                           0.0359
## Bridgewater College                                                          0.0313
## Hampden-Sydney College                                                       0.0122
## Centra College of Nursing                                                    0.0000
## Sentara College of Health Sciences                                           0.0000
## Randolph-Macon College                                                       0.0313
## Bon Secours Memorial College of Nursing                                      0.0000
## Roanoke College                                                              0.0088
## Whitman College                                                              0.0080
## Beloit College                                                               0.0344
## Ripon College                                                                0.0189
## Johnson & Wales University-North Miami                                       0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences           0.0000
## Linfield College-School of Nursing                                           0.0000
## Pillar College                                                               0.0000
## Flagler College-Tallahassee                                                  0.0000
## Johnson & Wales University-Charlotte                                         0.0000
## The King's College                                                           0.0000
## Whitworth University-Adult Degree Programs                                   0.0000
##                                                                    deg_per.personal_culinary
## Birmingham-Southern College                                                           0.0000
## Huntingdon College                                                                    0.0000
## Arizona Christian University                                                          0.0000
## Lyon College                                                                          0.0000
## Ouachita Baptist University                                                           0.0000
## Harvey Mudd College                                                                   0.0000
## Menlo College                                                                         0.0000
## Occidental College                                                                    0.0000
## Pacific Union College                                                                 0.0000
## Pitzer College                                                                        0.0000
## Pomona College                                                                        0.0000
## Thomas Aquinas College                                                                0.0000
## Westmont College                                                                      0.0000
## Connecticut College                                                                   0.0000
## Goodwin College                                                                       0.0000
## Eckerd College                                                                        0.0000
## Florida College                                                                       0.0000
## Ringling College of Art and Design                                                    0.0000
## Agnes Scott College                                                                   0.0000
## Morehouse College                                                                     0.0000
## Oglethorpe University                                                                 0.0000
## Spelman College                                                                       0.0000
## Augustana College                                                                     0.0000
## Eureka College                                                                        0.0000
## Illinois Wesleyan University                                                          0.0000
## Illinois College                                                                      0.0000
## Lakeview College of Nursing                                                           0.0000
## Monmouth College                                                                      0.0000
## DePauw University                                                                     0.0000
## Hanover College                                                                       0.0000
## Holy Cross College                                                                    0.0000
## Mid-America College of Funeral Service                                                1.0000
## Wabash College                                                                        0.0000
## Central College                                                                       0.0000
## Coe College                                                                           0.0000
## Cornell College                                                                       0.0000
## Grinnell College                                                                      0.0000
## Iowa Wesleyan University                                                              0.0000
## Luther College                                                                        0.0000
## Mercy College of Health Sciences                                                      0.0000
## St Luke's College                                                                     0.0000
## Wartburg College                                                                      0.0000
## Bethany College                                                                       0.0000
## Bethel College-North Newton                                                           0.0000
## Hesston College                                                                       0.0000
## McPherson College                                                                     0.0000
## Sterling College                                                                      0.0000
## Centre College                                                                        0.0000
## Transylvania University                                                               0.0000
## Bates College                                                                         0.0000
## Bowdoin College                                                                       0.0000
## Colby College                                                                         0.0000
## Washington College                                                                    0.0000
## Amherst College                                                                       0.0000
## Laboure College                                                                       0.0000
## Benjamin Franklin Institute of Technology                                             0.0000
## College of the Holy Cross                                                             0.0000
## Stonehill College                                                                     0.0000
## Wellesley College                                                                     0.0000
## Wheaton College                                                                       0.0000
## Albion College                                                                        0.0000
## Alma College                                                                          0.0000
## Hope College                                                                          0.0000
## Kalamazoo College                                                                     0.0000
## Carleton College                                                                      0.0000
## Gustavus Adolphus College                                                             0.0000
## Macalester College                                                                    0.0000
## College of Saint Benedict                                                             0.0000
## St Olaf College                                                                       0.0000
## Dunwoody College of Technology                                                        0.0000
## Central Methodist University-College of Liberal Arts and Sciences                     0.0000
## Ranken Technical College                                                              0.0000
## Westminster College                                                                   0.0000
## Carroll College                                                                       0.0000
## Doane University                                                                      0.0000
## Colby-Sawyer College                                                                  0.0000
## Saint Anselm College                                                                  0.0000
## Barnard College                                                                       0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                 0.0000
## Hamilton College                                                                      0.0000
## Hartwick College                                                                      0.0000
## Helene Fuld College of Nursing                                                        0.0000
## Maria College of Albany                                                               0.0000
## Marymount Manhattan College                                                           0.0000
## Trocaire College                                                                      0.0000
## Union College                                                                         0.0000
## Vassar College                                                                        0.0000
## Belmont Abbey College                                                                 0.0000
## Davidson College                                                                      0.0000
## Guilford College                                                                      0.0000
## North Carolina Wesleyan College                                                       0.0000
## Aultman College of Nursing and Health Sciences                                        0.0000
## Cincinnati College of Mortuary Science                                                1.0000
## Denison University                                                                    0.0000
## Good Samaritan College of Nursing and Health Science                                  0.0000
## Kenyon College                                                                        0.0000
## Mercy College of Ohio                                                                 0.0000
## Ohio Wesleyan University                                                              0.0000
## Wilmington College                                                                    0.0000
## The College of Wooster                                                                0.0000
## Linfield College-McMinnville Campus                                                   0.0000
## Allegheny College                                                                     0.0000
## Dickinson College                                                                     0.0000
## Franklin and Marshall College                                                         0.0000
## Gettysburg College                                                                    0.0000
## Haverford College                                                                     0.0000
## Lafayette College                                                                     0.0000
## Lycoming College                                                                      0.0000
## Muhlenberg College                                                                    0.0000
## Susquehanna University                                                                0.0000
## Swarthmore College                                                                    0.0000
## Thiel College                                                                         0.0000
## Ursinus College                                                                       0.0000
## Wofford College                                                                       0.0000
## Presentation College                                                                  0.0000
## Baptist Memorial College of Health Sciences                                           0.0000
## Maryville College                                                                     0.0000
## McMurry University                                                                    0.0000
## Southwestern University                                                               0.0000
## Averett University                                                                    0.0000
## Bridgewater College                                                                   0.0000
## Hampden-Sydney College                                                                0.0000
## Centra College of Nursing                                                             0.0000
## Sentara College of Health Sciences                                                    0.0000
## Randolph-Macon College                                                                0.0000
## Bon Secours Memorial College of Nursing                                               0.0000
## Roanoke College                                                                       0.0000
## Whitman College                                                                       0.0000
## Beloit College                                                                        0.0000
## Ripon College                                                                         0.0000
## Johnson & Wales University-North Miami                                                0.3832
## Southeast Missouri Hospital College of Nursing and Health Sciences                    0.0000
## Linfield College-School of Nursing                                                    0.0000
## Pillar College                                                                        0.0000
## Flagler College-Tallahassee                                                           0.0000
## Johnson & Wales University-Charlotte                                                  0.4765
## The King's College                                                                    0.0000
## Whitworth University-Adult Degree Programs                                            0.0000
##                                                                    deg_per.education
## Birmingham-Southern College                                                   0.0355
## Huntingdon College                                                            0.0565
## Arizona Christian University                                                  0.1198
## Lyon College                                                                  0.0068
## Ouachita Baptist University                                                   0.0576
## Harvey Mudd College                                                           0.0000
## Menlo College                                                                 0.0000
## Occidental College                                                            0.0000
## Pacific Union College                                                         0.0553
## Pitzer College                                                                0.0000
## Pomona College                                                                0.0000
## Thomas Aquinas College                                                        0.0000
## Westmont College                                                              0.0581
## Connecticut College                                                           0.0000
## Goodwin College                                                               0.0000
## Eckerd College                                                                0.0000
## Florida College                                                               0.0253
## Ringling College of Art and Design                                            0.0000
## Agnes Scott College                                                           0.0000
## Morehouse College                                                             0.0025
## Oglethorpe University                                                         0.0000
## Spelman College                                                               0.0381
## Augustana College                                                             0.0533
## Eureka College                                                                0.1111
## Illinois Wesleyan University                                                  0.0495
## Illinois College                                                              0.0385
## Lakeview College of Nursing                                                   0.0000
## Monmouth College                                                              0.0709
## DePauw University                                                             0.0292
## Hanover College                                                               0.0524
## Holy Cross College                                                            0.0342
## Mid-America College of Funeral Service                                        0.0000
## Wabash College                                                                0.0000
## Central College                                                               0.0987
## Coe College                                                                   0.0400
## Cornell College                                                               0.0636
## Grinnell College                                                              0.0000
## Iowa Wesleyan University                                                      0.1512
## Luther College                                                                0.0359
## Mercy College of Health Sciences                                              0.0000
## St Luke's College                                                             0.0000
## Wartburg College                                                              0.1264
## Bethany College                                                               0.1491
## Bethel College-North Newton                                                   0.0938
## Hesston College                                                               0.0075
## McPherson College                                                             0.0492
## Sterling College                                                              0.1638
## Centre College                                                                0.0000
## Transylvania University                                                       0.0284
## Bates College                                                                 0.0000
## Bowdoin College                                                               0.0041
## Colby College                                                                 0.0124
## Washington College                                                            0.0000
## Amherst College                                                               0.0000
## Laboure College                                                               0.0000
## Benjamin Franklin Institute of Technology                                     0.0000
## College of the Holy Cross                                                     0.0000
## Stonehill College                                                             0.0349
## Wellesley College                                                             0.0000
## Wheaton College                                                               0.0000
## Albion College                                                                0.0464
## Alma College                                                                  0.0845
## Hope College                                                                  0.1114
## Kalamazoo College                                                             0.0000
## Carleton College                                                              0.0000
## Gustavus Adolphus College                                                     0.0674
## Macalester College                                                            0.0000
## College of Saint Benedict                                                     0.0895
## St Olaf College                                                               0.0279
## Dunwoody College of Technology                                                0.0000
## Central Methodist University-College of Liberal Arts and Sciences             0.1509
## Ranken Technical College                                                      0.0000
## Westminster College                                                           0.1264
## Carroll College                                                               0.0385
## Doane University                                                              0.2599
## Colby-Sawyer College                                                          0.0536
## Saint Anselm College                                                          0.0464
## Barnard College                                                               0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                         0.0000
## Hamilton College                                                              0.0000
## Hartwick College                                                              0.0073
## Helene Fuld College of Nursing                                                0.0000
## Maria College of Albany                                                       0.0000
## Marymount Manhattan College                                                   0.0000
## Trocaire College                                                              0.0000
## Union College                                                                 0.0000
## Vassar College                                                                0.0205
## Belmont Abbey College                                                         0.1786
## Davidson College                                                              0.0000
## Guilford College                                                              0.0372
## North Carolina Wesleyan College                                               0.0335
## Aultman College of Nursing and Health Sciences                                0.0000
## Cincinnati College of Mortuary Science                                        0.0000
## Denison University                                                            0.0287
## Good Samaritan College of Nursing and Health Science                          0.0000
## Kenyon College                                                                0.0000
## Mercy College of Ohio                                                         0.0000
## Ohio Wesleyan University                                                      0.0531
## Wilmington College                                                            0.1119
## The College of Wooster                                                        0.0047
## Linfield College-McMinnville Campus                                           0.1026
## Allegheny College                                                             0.0000
## Dickinson College                                                             0.0226
## Franklin and Marshall College                                                 0.0000
## Gettysburg College                                                            0.0099
## Haverford College                                                             0.0000
## Lafayette College                                                             0.0000
## Lycoming College                                                              0.0000
## Muhlenberg College                                                            0.0000
## Susquehanna University                                                        0.0573
## Swarthmore College                                                            0.0364
## Thiel College                                                                 0.0649
## Ursinus College                                                               0.0000
## Wofford College                                                               0.0000
## Presentation College                                                          0.0208
## Baptist Memorial College of Health Sciences                                   0.0000
## Maryville College                                                             0.0918
## McMurry University                                                            0.1589
## Southwestern University                                                       0.0521
## Averett University                                                            0.1018
## Bridgewater College                                                           0.0000
## Hampden-Sydney College                                                        0.0000
## Centra College of Nursing                                                     0.0000
## Sentara College of Health Sciences                                            0.0000
## Randolph-Macon College                                                        0.0000
## Bon Secours Memorial College of Nursing                                       0.0000
## Roanoke College                                                               0.0088
## Whitman College                                                               0.0000
## Beloit College                                                                0.0344
## Ripon College                                                                 0.0000
## Johnson & Wales University-North Miami                                        0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences            0.0000
## Linfield College-School of Nursing                                            0.0000
## Pillar College                                                                0.0000
## Flagler College-Tallahassee                                                   0.2775
## Johnson & Wales University-Charlotte                                          0.0000
## The King's College                                                            0.0000
## Whitworth University-Adult Degree Programs                                    0.4675
##                                                                    deg_per.engineering
## Birmingham-Southern College                                                     0.0248
## Huntingdon College                                                              0.0000
## Arizona Christian University                                                    0.0000
## Lyon College                                                                    0.0000
## Ouachita Baptist University                                                     0.0000
## Harvey Mudd College                                                             0.3478
## Menlo College                                                                   0.0000
## Occidental College                                                              0.0000
## Pacific Union College                                                           0.0026
## Pitzer College                                                                  0.0000
## Pomona College                                                                  0.0024
## Thomas Aquinas College                                                          0.0000
## Westmont College                                                                0.0087
## Connecticut College                                                             0.0000
## Goodwin College                                                                 0.0000
## Eckerd College                                                                  0.0021
## Florida College                                                                 0.0000
## Ringling College of Art and Design                                              0.0000
## Agnes Scott College                                                             0.0000
## Morehouse College                                                               0.0126
## Oglethorpe University                                                           0.0864
## Spelman College                                                                 0.0000
## Augustana College                                                               0.0226
## Eureka College                                                                  0.0000
## Illinois Wesleyan University                                                    0.0000
## Illinois College                                                                0.0000
## Lakeview College of Nursing                                                     0.0000
## Monmouth College                                                                0.0000
## DePauw University                                                               0.0042
## Hanover College                                                                 0.0000
## Holy Cross College                                                              0.0000
## Mid-America College of Funeral Service                                          0.0000
## Wabash College                                                                  0.0000
## Central College                                                                 0.0064
## Coe College                                                                     0.0000
## Cornell College                                                                 0.0136
## Grinnell College                                                                0.0000
## Iowa Wesleyan University                                                        0.0000
## Luther College                                                                  0.0000
## Mercy College of Health Sciences                                                0.0000
## St Luke's College                                                               0.0000
## Wartburg College                                                                0.0769
## Bethany College                                                                 0.0000
## Bethel College-North Newton                                                     0.0000
## Hesston College                                                                 0.0000
## McPherson College                                                               0.0000
## Sterling College                                                                0.0000
## Centre College                                                                  0.0000
## Transylvania University                                                         0.0000
## Bates College                                                                   0.0085
## Bowdoin College                                                                 0.0000
## Colby College                                                                   0.0000
## Washington College                                                              0.0000
## Amherst College                                                                 0.0000
## Laboure College                                                                 0.0000
## Benjamin Franklin Institute of Technology                                       0.0000
## College of the Holy Cross                                                       0.0000
## Stonehill College                                                               0.0000
## Wellesley College                                                               0.0000
## Wheaton College                                                                 0.0000
## Albion College                                                                  0.0000
## Alma College                                                                    0.0000
## Hope College                                                                    0.0767
## Kalamazoo College                                                               0.0000
## Carleton College                                                                0.0000
## Gustavus Adolphus College                                                       0.0000
## Macalester College                                                              0.0000
## College of Saint Benedict                                                       0.0000
## St Olaf College                                                                 0.0000
## Dunwoody College of Technology                                                  0.0517
## Central Methodist University-College of Liberal Arts and Sciences               0.0000
## Ranken Technical College                                                        0.0000
## Westminster College                                                             0.0000
## Carroll College                                                                 0.0490
## Doane University                                                                0.0088
## Colby-Sawyer College                                                            0.0000
## Saint Anselm College                                                            0.0105
## Barnard College                                                                 0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                           0.0000
## Hamilton College                                                                0.0000
## Hartwick College                                                                0.0000
## Helene Fuld College of Nursing                                                  0.0000
## Maria College of Albany                                                         0.0000
## Marymount Manhattan College                                                     0.0000
## Trocaire College                                                                0.0000
## Union College                                                                   0.1543
## Vassar College                                                                  0.0000
## Belmont Abbey College                                                           0.0000
## Davidson College                                                                0.0000
## Guilford College                                                                0.0000
## North Carolina Wesleyan College                                                 0.0000
## Aultman College of Nursing and Health Sciences                                  0.0000
## Cincinnati College of Mortuary Science                                          0.0000
## Denison University                                                              0.0000
## Good Samaritan College of Nursing and Health Science                            0.0000
## Kenyon College                                                                  0.0000
## Mercy College of Ohio                                                           0.0000
## Ohio Wesleyan University                                                        0.0000
## Wilmington College                                                              0.0000
## The College of Wooster                                                          0.0000
## Linfield College-McMinnville Campus                                             0.0147
## Allegheny College                                                               0.0129
## Dickinson College                                                               0.0000
## Franklin and Marshall College                                                   0.0000
## Gettysburg College                                                              0.0000
## Haverford College                                                               0.0000
## Lafayette College                                                               0.2587
## Lycoming College                                                                0.0000
## Muhlenberg College                                                              0.0000
## Susquehanna University                                                          0.0000
## Swarthmore College                                                              0.0911
## Thiel College                                                                   0.0000
## Ursinus College                                                                 0.0026
## Wofford College                                                                 0.0000
## Presentation College                                                            0.0000
## Baptist Memorial College of Health Sciences                                     0.0000
## Maryville College                                                               0.0048
## McMurry University                                                              0.0000
## Southwestern University                                                         0.0000
## Averett University                                                              0.0000
## Bridgewater College                                                             0.0000
## Hampden-Sydney College                                                          0.0000
## Centra College of Nursing                                                       0.0000
## Sentara College of Health Sciences                                              0.0000
## Randolph-Macon College                                                          0.0219
## Bon Secours Memorial College of Nursing                                         0.0000
## Roanoke College                                                                 0.0000
## Whitman College                                                                 0.0160
## Beloit College                                                                  0.0000
## Ripon College                                                                   0.0000
## Johnson & Wales University-North Miami                                          0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences              0.0000
## Linfield College-School of Nursing                                              0.0000
## Pillar College                                                                  0.0000
## Flagler College-Tallahassee                                                     0.0000
## Johnson & Wales University-Charlotte                                            0.0000
## The King's College                                                              0.0000
## Whitworth University-Adult Degree Programs                                      0.0000
##                                                                    deg_per.engineering_technology
## Birmingham-Southern College                                                                0.0000
## Huntingdon College                                                                         0.0000
## Arizona Christian University                                                               0.0000
## Lyon College                                                                               0.0000
## Ouachita Baptist University                                                                0.0000
## Harvey Mudd College                                                                        0.0000
## Menlo College                                                                              0.0000
## Occidental College                                                                         0.0000
## Pacific Union College                                                                      0.0000
## Pitzer College                                                                             0.0000
## Pomona College                                                                             0.0000
## Thomas Aquinas College                                                                     0.0000
## Westmont College                                                                           0.0000
## Connecticut College                                                                        0.0000
## Goodwin College                                                                            0.0746
## Eckerd College                                                                             0.0000
## Florida College                                                                            0.0000
## Ringling College of Art and Design                                                         0.0000
## Agnes Scott College                                                                        0.0000
## Morehouse College                                                                          0.0000
## Oglethorpe University                                                                      0.0000
## Spelman College                                                                            0.0000
## Augustana College                                                                          0.0000
## Eureka College                                                                             0.0000
## Illinois Wesleyan University                                                               0.0000
## Illinois College                                                                           0.0000
## Lakeview College of Nursing                                                                0.0000
## Monmouth College                                                                           0.0000
## DePauw University                                                                          0.0000
## Hanover College                                                                            0.0000
## Holy Cross College                                                                         0.0000
## Mid-America College of Funeral Service                                                     0.0000
## Wabash College                                                                             0.0000
## Central College                                                                            0.0000
## Coe College                                                                                0.0000
## Cornell College                                                                            0.0000
## Grinnell College                                                                           0.0000
## Iowa Wesleyan University                                                                   0.0000
## Luther College                                                                             0.0000
## Mercy College of Health Sciences                                                           0.0000
## St Luke's College                                                                          0.0000
## Wartburg College                                                                           0.0000
## Bethany College                                                                            0.0000
## Bethel College-North Newton                                                                0.0000
## Hesston College                                                                            0.0000
## McPherson College                                                                          0.2541
## Sterling College                                                                           0.0000
## Centre College                                                                             0.0000
## Transylvania University                                                                    0.0000
## Bates College                                                                              0.0000
## Bowdoin College                                                                            0.0000
## Colby College                                                                              0.0000
## Washington College                                                                         0.0000
## Amherst College                                                                            0.0000
## Laboure College                                                                            0.0000
## Benjamin Franklin Institute of Technology                                                  0.2732
## College of the Holy Cross                                                                  0.0000
## Stonehill College                                                                          0.0000
## Wellesley College                                                                          0.0000
## Wheaton College                                                                            0.0000
## Albion College                                                                             0.0000
## Alma College                                                                               0.0000
## Hope College                                                                               0.0000
## Kalamazoo College                                                                          0.0000
## Carleton College                                                                           0.0000
## Gustavus Adolphus College                                                                  0.0000
## Macalester College                                                                         0.0000
## College of Saint Benedict                                                                  0.0000
## St Olaf College                                                                            0.0000
## Dunwoody College of Technology                                                             0.1955
## Central Methodist University-College of Liberal Arts and Sciences                          0.0000
## Ranken Technical College                                                                   0.3425
## Westminster College                                                                        0.0000
## Carroll College                                                                            0.0000
## Doane University                                                                           0.0000
## Colby-Sawyer College                                                                       0.0000
## Saint Anselm College                                                                       0.0000
## Barnard College                                                                            0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                      0.0000
## Hamilton College                                                                           0.0000
## Hartwick College                                                                           0.0000
## Helene Fuld College of Nursing                                                             0.0000
## Maria College of Albany                                                                    0.0000
## Marymount Manhattan College                                                                0.0000
## Trocaire College                                                                           0.0000
## Union College                                                                              0.0000
## Vassar College                                                                             0.0000
## Belmont Abbey College                                                                      0.0000
## Davidson College                                                                           0.0000
## Guilford College                                                                           0.0000
## North Carolina Wesleyan College                                                            0.0000
## Aultman College of Nursing and Health Sciences                                             0.0000
## Cincinnati College of Mortuary Science                                                     0.0000
## Denison University                                                                         0.0000
## Good Samaritan College of Nursing and Health Science                                       0.0000
## Kenyon College                                                                             0.0000
## Mercy College of Ohio                                                                      0.0000
## Ohio Wesleyan University                                                                   0.0000
## Wilmington College                                                                         0.0000
## The College of Wooster                                                                     0.0000
## Linfield College-McMinnville Campus                                                        0.0000
## Allegheny College                                                                          0.0000
## Dickinson College                                                                          0.0000
## Franklin and Marshall College                                                              0.0000
## Gettysburg College                                                                         0.0000
## Haverford College                                                                          0.0000
## Lafayette College                                                                          0.0000
## Lycoming College                                                                           0.0000
## Muhlenberg College                                                                         0.0000
## Susquehanna University                                                                     0.0000
## Swarthmore College                                                                         0.0000
## Thiel College                                                                              0.0000
## Ursinus College                                                                            0.0000
## Wofford College                                                                            0.0000
## Presentation College                                                                       0.0000
## Baptist Memorial College of Health Sciences                                                0.0000
## Maryville College                                                                          0.0000
## McMurry University                                                                         0.0000
## Southwestern University                                                                    0.0000
## Averett University                                                                         0.0000
## Bridgewater College                                                                        0.0000
## Hampden-Sydney College                                                                     0.0000
## Centra College of Nursing                                                                  0.0000
## Sentara College of Health Sciences                                                         0.0000
## Randolph-Macon College                                                                     0.0000
## Bon Secours Memorial College of Nursing                                                    0.0000
## Roanoke College                                                                            0.0000
## Whitman College                                                                            0.0000
## Beloit College                                                                             0.0000
## Ripon College                                                                              0.0000
## Johnson & Wales University-North Miami                                                     0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                         0.0000
## Linfield College-School of Nursing                                                         0.0000
## Pillar College                                                                             0.0000
## Flagler College-Tallahassee                                                                0.0000
## Johnson & Wales University-Charlotte                                                       0.0000
## The King's College                                                                         0.0000
## Whitworth University-Adult Degree Programs                                                 0.0000
##                                                                    deg_per.language
## Birmingham-Southern College                                                  0.0106
## Huntingdon College                                                           0.0000
## Arizona Christian University                                                 0.0000
## Lyon College                                                                 0.0136
## Ouachita Baptist University                                                  0.0000
## Harvey Mudd College                                                          0.0000
## Menlo College                                                                0.0000
## Occidental College                                                           0.0432
## Pacific Union College                                                        0.0184
## Pitzer College                                                               0.0197
## Pomona College                                                               0.0143
## Thomas Aquinas College                                                       0.0000
## Westmont College                                                             0.0087
## Connecticut College                                                          0.0283
## Goodwin College                                                              0.0000
## Eckerd College                                                               0.0000
## Florida College                                                              0.0000
## Ringling College of Art and Design                                           0.0000
## Agnes Scott College                                                          0.0159
## Morehouse College                                                            0.0025
## Oglethorpe University                                                        0.0091
## Spelman College                                                              0.0224
## Augustana College                                                            0.0145
## Eureka College                                                               0.0000
## Illinois Wesleyan University                                                 0.0050
## Illinois College                                                             0.0048
## Lakeview College of Nursing                                                  0.0000
## Monmouth College                                                             0.0336
## DePauw University                                                            0.0292
## Hanover College                                                              0.0175
## Holy Cross College                                                           0.0000
## Mid-America College of Funeral Service                                       0.0000
## Wabash College                                                               0.0754
## Central College                                                              0.0223
## Coe College                                                                  0.0073
## Cornell College                                                              0.0136
## Grinnell College                                                             0.0623
## Iowa Wesleyan University                                                     0.0000
## Luther College                                                               0.0485
## Mercy College of Health Sciences                                             0.0000
## St Luke's College                                                            0.0000
## Wartburg College                                                             0.0192
## Bethany College                                                              0.0000
## Bethel College-North Newton                                                  0.0000
## Hesston College                                                              0.0000
## McPherson College                                                            0.0164
## Sterling College                                                             0.0000
## Centre College                                                               0.0576
## Transylvania University                                                      0.0474
## Bates College                                                                0.0317
## Bowdoin College                                                              0.0204
## Colby College                                                                0.0331
## Washington College                                                           0.0031
## Amherst College                                                              0.0452
## Laboure College                                                              0.0000
## Benjamin Franklin Institute of Technology                                    0.0000
## College of the Holy Cross                                                    0.0541
## Stonehill College                                                            0.0183
## Wellesley College                                                            0.0357
## Wheaton College                                                              0.0114
## Albion College                                                               0.0143
## Alma College                                                                 0.0169
## Hope College                                                                 0.0376
## Kalamazoo College                                                            0.0224
## Carleton College                                                             0.0390
## Gustavus Adolphus College                                                    0.0439
## Macalester College                                                           0.0699
## College of Saint Benedict                                                    0.0239
## St Olaf College                                                              0.0587
## Dunwoody College of Technology                                               0.0000
## Central Methodist University-College of Liberal Arts and Sciences            0.0000
## Ranken Technical College                                                     0.0000
## Westminster College                                                          0.0115
## Carroll College                                                              0.0070
## Doane University                                                             0.0308
## Colby-Sawyer College                                                         0.0000
## Saint Anselm College                                                         0.0021
## Barnard College                                                              0.0230
## Phillips School of Nursing at Mount Sinai Beth Israel                        0.0000
## Hamilton College                                                             0.0881
## Hartwick College                                                             0.0000
## Helene Fuld College of Nursing                                               0.0000
## Maria College of Albany                                                      0.0000
## Marymount Manhattan College                                                  0.0000
## Trocaire College                                                             0.0000
## Union College                                                                0.0160
## Vassar College                                                               0.0410
## Belmont Abbey College                                                        0.0000
## Davidson College                                                             0.0256
## Guilford College                                                             0.0074
## North Carolina Wesleyan College                                              0.0000
## Aultman College of Nursing and Health Sciences                               0.0000
## Cincinnati College of Mortuary Science                                       0.0000
## Denison University                                                           0.0287
## Good Samaritan College of Nursing and Health Science                         0.0000
## Kenyon College                                                               0.0543
## Mercy College of Ohio                                                        0.0000
## Ohio Wesleyan University                                                     0.0531
## Wilmington College                                                           0.0000
## The College of Wooster                                                       0.0234
## Linfield College-McMinnville Campus                                          0.0176
## Allegheny College                                                            0.0155
## Dickinson College                                                            0.0642
## Franklin and Marshall College                                                0.0324
## Gettysburg College                                                           0.0166
## Haverford College                                                            0.0566
## Lafayette College                                                            0.0110
## Lycoming College                                                             0.0266
## Muhlenberg College                                                           0.0034
## Susquehanna University                                                       0.0127
## Swarthmore College                                                           0.0433
## Thiel College                                                                0.0000
## Ursinus College                                                              0.0182
## Wofford College                                                              0.0903
## Presentation College                                                         0.0000
## Baptist Memorial College of Health Sciences                                  0.0000
## Maryville College                                                            0.0290
## McMurry University                                                           0.0066
## Southwestern University                                                      0.0153
## Averett University                                                           0.0060
## Bridgewater College                                                          0.0131
## Hampden-Sydney College                                                       0.0163
## Centra College of Nursing                                                    0.0000
## Sentara College of Health Sciences                                           0.0000
## Randolph-Macon College                                                       0.0344
## Bon Secours Memorial College of Nursing                                      0.0000
## Roanoke College                                                              0.0132
## Whitman College                                                              0.0293
## Beloit College                                                               0.0534
## Ripon College                                                                0.0189
## Johnson & Wales University-North Miami                                       0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences           0.0000
## Linfield College-School of Nursing                                           0.0000
## Pillar College                                                               0.0000
## Flagler College-Tallahassee                                                  0.0000
## Johnson & Wales University-Charlotte                                         0.0000
## The King's College                                                           0.0000
## Whitworth University-Adult Degree Programs                                   0.0000
##                                                                    deg_per.family_consumer_science
## Birmingham-Southern College                                                                 0.0000
## Huntingdon College                                                                          0.0000
## Arizona Christian University                                                                0.0000
## Lyon College                                                                                0.0000
## Ouachita Baptist University                                                                 0.0000
## Harvey Mudd College                                                                         0.0000
## Menlo College                                                                               0.0000
## Occidental College                                                                          0.0000
## Pacific Union College                                                                       0.0000
## Pitzer College                                                                              0.0000
## Pomona College                                                                              0.0000
## Thomas Aquinas College                                                                      0.0000
## Westmont College                                                                            0.0000
## Connecticut College                                                                         0.0307
## Goodwin College                                                                             0.0215
## Eckerd College                                                                              0.0000
## Florida College                                                                             0.0000
## Ringling College of Art and Design                                                          0.0000
## Agnes Scott College                                                                         0.0000
## Morehouse College                                                                           0.0000
## Oglethorpe University                                                                       0.0000
## Spelman College                                                                             0.0000
## Augustana College                                                                           0.0000
## Eureka College                                                                              0.0000
## Illinois Wesleyan University                                                                0.0000
## Illinois College                                                                            0.0000
## Lakeview College of Nursing                                                                 0.0000
## Monmouth College                                                                            0.0000
## DePauw University                                                                           0.0000
## Hanover College                                                                             0.0044
## Holy Cross College                                                                          0.0000
## Mid-America College of Funeral Service                                                      0.0000
## Wabash College                                                                              0.0000
## Central College                                                                             0.0000
## Coe College                                                                                 0.0000
## Cornell College                                                                             0.0000
## Grinnell College                                                                            0.0000
## Iowa Wesleyan University                                                                    0.0000
## Luther College                                                                              0.0000
## Mercy College of Health Sciences                                                            0.0000
## St Luke's College                                                                           0.0000
## Wartburg College                                                                            0.0000
## Bethany College                                                                             0.0000
## Bethel College-North Newton                                                                 0.0000
## Hesston College                                                                             0.0000
## McPherson College                                                                           0.0000
## Sterling College                                                                            0.0000
## Centre College                                                                              0.0000
## Transylvania University                                                                     0.0000
## Bates College                                                                               0.0000
## Bowdoin College                                                                             0.0000
## Colby College                                                                               0.0000
## Washington College                                                                          0.0000
## Amherst College                                                                             0.0000
## Laboure College                                                                             0.0000
## Benjamin Franklin Institute of Technology                                                   0.0000
## College of the Holy Cross                                                                   0.0000
## Stonehill College                                                                           0.0000
## Wellesley College                                                                           0.0000
## Wheaton College                                                                             0.0000
## Albion College                                                                              0.0000
## Alma College                                                                                0.0000
## Hope College                                                                                0.0000
## Kalamazoo College                                                                           0.0000
## Carleton College                                                                            0.0000
## Gustavus Adolphus College                                                                   0.0000
## Macalester College                                                                          0.0000
## College of Saint Benedict                                                                   0.0000
## St Olaf College                                                                             0.0000
## Dunwoody College of Technology                                                              0.0000
## Central Methodist University-College of Liberal Arts and Sciences                           0.0086
## Ranken Technical College                                                                    0.0000
## Westminster College                                                                         0.0000
## Carroll College                                                                             0.0000
## Doane University                                                                            0.0000
## Colby-Sawyer College                                                                        0.0679
## Saint Anselm College                                                                        0.0000
## Barnard College                                                                             0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                       0.0000
## Hamilton College                                                                            0.0000
## Hartwick College                                                                            0.0000
## Helene Fuld College of Nursing                                                              0.0000
## Maria College of Albany                                                                     0.0000
## Marymount Manhattan College                                                                 0.0000
## Trocaire College                                                                            0.0000
## Union College                                                                               0.0000
## Vassar College                                                                              0.0000
## Belmont Abbey College                                                                       0.0000
## Davidson College                                                                            0.0000
## Guilford College                                                                            0.0000
## North Carolina Wesleyan College                                                             0.0000
## Aultman College of Nursing and Health Sciences                                              0.0000
## Cincinnati College of Mortuary Science                                                      0.0000
## Denison University                                                                          0.0000
## Good Samaritan College of Nursing and Health Science                                        0.0000
## Kenyon College                                                                              0.0000
## Mercy College of Ohio                                                                       0.0000
## Ohio Wesleyan University                                                                    0.0000
## Wilmington College                                                                          0.0000
## The College of Wooster                                                                      0.0000
## Linfield College-McMinnville Campus                                                         0.0000
## Allegheny College                                                                           0.0000
## Dickinson College                                                                           0.0000
## Franklin and Marshall College                                                               0.0000
## Gettysburg College                                                                          0.0000
## Haverford College                                                                           0.0000
## Lafayette College                                                                           0.0000
## Lycoming College                                                                            0.0000
## Muhlenberg College                                                                          0.0000
## Susquehanna University                                                                      0.0000
## Swarthmore College                                                                          0.0000
## Thiel College                                                                               0.0000
## Ursinus College                                                                             0.0000
## Wofford College                                                                             0.0000
## Presentation College                                                                        0.0000
## Baptist Memorial College of Health Sciences                                                 0.0000
## Maryville College                                                                           0.0000
## McMurry University                                                                          0.0000
## Southwestern University                                                                     0.0000
## Averett University                                                                          0.0000
## Bridgewater College                                                                         0.0313
## Hampden-Sydney College                                                                      0.0000
## Centra College of Nursing                                                                   0.0000
## Sentara College of Health Sciences                                                          0.0000
## Randolph-Macon College                                                                      0.0000
## Bon Secours Memorial College of Nursing                                                     0.0000
## Roanoke College                                                                             0.0000
## Whitman College                                                                             0.0000
## Beloit College                                                                              0.0000
## Ripon College                                                                               0.0000
## Johnson & Wales University-North Miami                                                      0.2234
## Southeast Missouri Hospital College of Nursing and Health Sciences                          0.0000
## Linfield College-School of Nursing                                                          0.0000
## Pillar College                                                                              0.0000
## Flagler College-Tallahassee                                                                 0.0000
## Johnson & Wales University-Charlotte                                                        0.2204
## The King's College                                                                          0.0000
## Whitworth University-Adult Degree Programs                                                  0.0000
##                                                                    deg_per.legal
## Birmingham-Southern College                                               0.0000
## Huntingdon College                                                        0.0000
## Arizona Christian University                                              0.0000
## Lyon College                                                              0.0000
## Ouachita Baptist University                                               0.0000
## Harvey Mudd College                                                       0.0000
## Menlo College                                                             0.0000
## Occidental College                                                        0.0000
## Pacific Union College                                                     0.0000
## Pitzer College                                                            0.0039
## Pomona College                                                            0.0000
## Thomas Aquinas College                                                    0.0000
## Westmont College                                                          0.0000
## Connecticut College                                                       0.0000
## Goodwin College                                                           0.0000
## Eckerd College                                                            0.0000
## Florida College                                                           0.0000
## Ringling College of Art and Design                                        0.0000
## Agnes Scott College                                                       0.0000
## Morehouse College                                                         0.0000
## Oglethorpe University                                                     0.0000
## Spelman College                                                           0.0000
## Augustana College                                                         0.0000
## Eureka College                                                            0.0000
## Illinois Wesleyan University                                              0.0000
## Illinois College                                                          0.0000
## Lakeview College of Nursing                                               0.0000
## Monmouth College                                                          0.0000
## DePauw University                                                         0.0000
## Hanover College                                                           0.0000
## Holy Cross College                                                        0.0000
## Mid-America College of Funeral Service                                    0.0000
## Wabash College                                                            0.0000
## Central College                                                           0.0000
## Coe College                                                               0.0000
## Cornell College                                                           0.0000
## Grinnell College                                                          0.0000
## Iowa Wesleyan University                                                  0.0000
## Luther College                                                            0.0000
## Mercy College of Health Sciences                                          0.0000
## St Luke's College                                                         0.0000
## Wartburg College                                                          0.0000
## Bethany College                                                           0.0000
## Bethel College-North Newton                                               0.0000
## Hesston College                                                           0.0000
## McPherson College                                                         0.0000
## Sterling College                                                          0.0000
## Centre College                                                            0.0000
## Transylvania University                                                   0.0000
## Bates College                                                             0.0000
## Bowdoin College                                                           0.0000
## Colby College                                                             0.0000
## Washington College                                                        0.0000
## Amherst College                                                           0.0237
## Laboure College                                                           0.0000
## Benjamin Franklin Institute of Technology                                 0.0000
## College of the Holy Cross                                                 0.0000
## Stonehill College                                                         0.0000
## Wellesley College                                                         0.0000
## Wheaton College                                                           0.0000
## Albion College                                                            0.0000
## Alma College                                                              0.0000
## Hope College                                                              0.0000
## Kalamazoo College                                                         0.0000
## Carleton College                                                          0.0000
## Gustavus Adolphus College                                                 0.0000
## Macalester College                                                        0.0000
## College of Saint Benedict                                                 0.0000
## St Olaf College                                                           0.0000
## Dunwoody College of Technology                                            0.0000
## Central Methodist University-College of Liberal Arts and Sciences         0.0000
## Ranken Technical College                                                  0.0000
## Westminster College                                                       0.0000
## Carroll College                                                           0.0000
## Doane University                                                          0.0264
## Colby-Sawyer College                                                      0.0000
## Saint Anselm College                                                      0.0000
## Barnard College                                                           0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                     0.0000
## Hamilton College                                                          0.0000
## Hartwick College                                                          0.0000
## Helene Fuld College of Nursing                                            0.0000
## Maria College of Albany                                                   0.0000
## Marymount Manhattan College                                               0.0000
## Trocaire College                                                          0.0000
## Union College                                                             0.0000
## Vassar College                                                            0.0000
## Belmont Abbey College                                                     0.0000
## Davidson College                                                          0.0000
## Guilford College                                                          0.0000
## North Carolina Wesleyan College                                           0.0000
## Aultman College of Nursing and Health Sciences                            0.0000
## Cincinnati College of Mortuary Science                                    0.0000
## Denison University                                                        0.0000
## Good Samaritan College of Nursing and Health Science                      0.0000
## Kenyon College                                                            0.0000
## Mercy College of Ohio                                                     0.0000
## Ohio Wesleyan University                                                  0.0029
## Wilmington College                                                        0.0000
## The College of Wooster                                                    0.0000
## Linfield College-McMinnville Campus                                       0.0000
## Allegheny College                                                         0.0000
## Dickinson College                                                         0.0189
## Franklin and Marshall College                                             0.0000
## Gettysburg College                                                        0.0000
## Haverford College                                                         0.0000
## Lafayette College                                                         0.0000
## Lycoming College                                                          0.0000
## Muhlenberg College                                                        0.0000
## Susquehanna University                                                    0.0000
## Swarthmore College                                                        0.0000
## Thiel College                                                             0.0000
## Ursinus College                                                           0.0000
## Wofford College                                                           0.0000
## Presentation College                                                      0.0000
## Baptist Memorial College of Health Sciences                               0.0000
## Maryville College                                                         0.0000
## McMurry University                                                        0.0000
## Southwestern University                                                   0.0000
## Averett University                                                        0.0000
## Bridgewater College                                                       0.0000
## Hampden-Sydney College                                                    0.0000
## Centra College of Nursing                                                 0.0000
## Sentara College of Health Sciences                                        0.0000
## Randolph-Macon College                                                    0.0000
## Bon Secours Memorial College of Nursing                                   0.0000
## Roanoke College                                                           0.0000
## Whitman College                                                           0.0000
## Beloit College                                                            0.0000
## Ripon College                                                             0.0000
## Johnson & Wales University-North Miami                                    0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences        0.0000
## Linfield College-School of Nursing                                        0.0000
## Pillar College                                                            0.0000
## Flagler College-Tallahassee                                               0.0000
## Johnson & Wales University-Charlotte                                      0.0000
## The King's College                                                        0.0000
## Whitworth University-Adult Degree Programs                                0.0000
##                                                                    deg_per.english
## Birmingham-Southern College                                                 0.0390
## Huntingdon College                                                          0.0174
## Arizona Christian University                                                0.0000
## Lyon College                                                                0.0612
## Ouachita Baptist University                                                 0.0182
## Harvey Mudd College                                                         0.0000
## Menlo College                                                               0.0000
## Occidental College                                                          0.0354
## Pacific Union College                                                       0.0263
## Pitzer College                                                              0.0197
## Pomona College                                                              0.0310
## Thomas Aquinas College                                                      0.0000
## Westmont College                                                            0.0669
## Connecticut College                                                         0.0684
## Goodwin College                                                             0.0000
## Eckerd College                                                              0.0267
## Florida College                                                             0.0253
## Ringling College of Art and Design                                          0.0000
## Agnes Scott College                                                         0.0794
## Morehouse College                                                           0.0503
## Oglethorpe University                                                       0.1227
## Spelman College                                                             0.0673
## Augustana College                                                           0.0355
## Eureka College                                                              0.0679
## Illinois Wesleyan University                                                0.0396
## Illinois College                                                            0.0913
## Lakeview College of Nursing                                                 0.0000
## Monmouth College                                                            0.0149
## DePauw University                                                           0.0833
## Hanover College                                                             0.0393
## Holy Cross College                                                          0.0137
## Mid-America College of Funeral Service                                      0.0000
## Wabash College                                                              0.1005
## Central College                                                             0.0255
## Coe College                                                                 0.0291
## Cornell College                                                             0.0500
## Grinnell College                                                            0.0545
## Iowa Wesleyan University                                                    0.0116
## Luther College                                                              0.0549
## Mercy College of Health Sciences                                            0.0000
## St Luke's College                                                           0.0000
## Wartburg College                                                            0.0055
## Bethany College                                                             0.0175
## Bethel College-North Newton                                                 0.0208
## Hesston College                                                             0.0000
## McPherson College                                                           0.0082
## Sterling College                                                            0.0172
## Centre College                                                              0.0394
## Transylvania University                                                     0.0569
## Bates College                                                               0.0825
## Bowdoin College                                                             0.0327
## Colby College                                                               0.0455
## Washington College                                                          0.0690
## Amherst College                                                             0.0903
## Laboure College                                                             0.0000
## Benjamin Franklin Institute of Technology                                   0.0000
## College of the Holy Cross                                                   0.0636
## Stonehill College                                                           0.0349
## Wellesley College                                                           0.0560
## Wheaton College                                                             0.0597
## Albion College                                                              0.0393
## Alma College                                                                0.0439
## Hope College                                                                0.0362
## Kalamazoo College                                                           0.0801
## Carleton College                                                            0.0390
## Gustavus Adolphus College                                                   0.0376
## Macalester College                                                          0.0447
## College of Saint Benedict                                                   0.1471
## St Olaf College                                                             0.0499
## Dunwoody College of Technology                                              0.0000
## Central Methodist University-College of Liberal Arts and Sciences           0.0086
## Ranken Technical College                                                    0.0000
## Westminster College                                                         0.0345
## Carroll College                                                             0.0175
## Doane University                                                            0.0308
## Colby-Sawyer College                                                        0.0357
## Saint Anselm College                                                        0.0380
## Barnard College                                                             0.0937
## Phillips School of Nursing at Mount Sinai Beth Israel                       0.0000
## Hamilton College                                                            0.0713
## Hartwick College                                                            0.0182
## Helene Fuld College of Nursing                                              0.0000
## Maria College of Albany                                                     0.0000
## Marymount Manhattan College                                                 0.0329
## Trocaire College                                                            0.0000
## Union College                                                               0.0240
## Vassar College                                                              0.0444
## Belmont Abbey College                                                       0.0227
## Davidson College                                                            0.0853
## Guilford College                                                            0.0446
## North Carolina Wesleyan College                                             0.0093
## Aultman College of Nursing and Health Sciences                              0.0000
## Cincinnati College of Mortuary Science                                      0.0000
## Denison University                                                          0.0747
## Good Samaritan College of Nursing and Health Science                        0.0000
## Kenyon College                                                              0.1605
## Mercy College of Ohio                                                       0.0000
## Ohio Wesleyan University                                                    0.0442
## Wilmington College                                                          0.0108
## The College of Wooster                                                      0.0584
## Linfield College-McMinnville Campus                                         0.0469
## Allegheny College                                                           0.0387
## Dickinson College                                                           0.0509
## Franklin and Marshall College                                               0.0342
## Gettysburg College                                                          0.0596
## Haverford College                                                           0.0597
## Lafayette College                                                           0.0363
## Lycoming College                                                            0.0494
## Muhlenberg College                                                          0.0425
## Susquehanna University                                                      0.0892
## Swarthmore College                                                          0.0364
## Thiel College                                                               0.0519
## Ursinus College                                                             0.0651
## Wofford College                                                             0.0741
## Presentation College                                                        0.0000
## Baptist Memorial College of Health Sciences                                 0.0000
## Maryville College                                                           0.0580
## McMurry University                                                          0.0199
## Southwestern University                                                     0.0337
## Averett University                                                          0.0180
## Bridgewater College                                                         0.0287
## Hampden-Sydney College                                                      0.0528
## Centra College of Nursing                                                   0.0000
## Sentara College of Health Sciences                                          0.0000
## Randolph-Macon College                                                      0.0500
## Bon Secours Memorial College of Nursing                                     0.0000
## Roanoke College                                                             0.0548
## Whitman College                                                             0.0319
## Beloit College                                                              0.0725
## Ripon College                                                               0.0881
## Johnson & Wales University-North Miami                                      0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences          0.0000
## Linfield College-School of Nursing                                          0.0000
## Pillar College                                                              0.0000
## Flagler College-Tallahassee                                                 0.0000
## Johnson & Wales University-Charlotte                                        0.0000
## The King's College                                                          0.0000
## Whitworth University-Adult Degree Programs                                  0.0000
##                                                                    deg_per.humanities
## Birmingham-Southern College                                                    0.0000
## Huntingdon College                                                             0.0000
## Arizona Christian University                                                   0.0000
## Lyon College                                                                   0.0000
## Ouachita Baptist University                                                    0.0424
## Harvey Mudd College                                                            0.0000
## Menlo College                                                                  0.0000
## Occidental College                                                             0.0000
## Pacific Union College                                                          0.0000
## Pitzer College                                                                 0.0039
## Pomona College                                                                 0.0000
## Thomas Aquinas College                                                         1.0000
## Westmont College                                                               0.0727
## Connecticut College                                                            0.0000
## Goodwin College                                                                0.0068
## Eckerd College                                                                 0.0226
## Florida College                                                                0.6962
## Ringling College of Art and Design                                             0.0000
## Agnes Scott College                                                            0.0000
## Morehouse College                                                              0.0000
## Oglethorpe University                                                          0.0227
## Spelman College                                                                0.0000
## Augustana College                                                              0.0000
## Eureka College                                                                 0.0062
## Illinois Wesleyan University                                                   0.0000
## Illinois College                                                               0.0000
## Lakeview College of Nursing                                                    0.0000
## Monmouth College                                                               0.0000
## DePauw University                                                              0.0000
## Hanover College                                                                0.0000
## Holy Cross College                                                             0.4384
## Mid-America College of Funeral Service                                         0.0000
## Wabash College                                                                 0.0050
## Central College                                                                0.0000
## Coe College                                                                    0.0000
## Cornell College                                                                0.0318
## Grinnell College                                                               0.0000
## Iowa Wesleyan University                                                       0.0116
## Luther College                                                                 0.0000
## Mercy College of Health Sciences                                               0.0000
## St Luke's College                                                              0.0000
## Wartburg College                                                               0.0000
## Bethany College                                                                0.0000
## Bethel College-North Newton                                                    0.0000
## Hesston College                                                                0.5038
## McPherson College                                                              0.0000
## Sterling College                                                               0.0000
## Centre College                                                                 0.0091
## Transylvania University                                                        0.0000
## Bates College                                                                  0.0000
## Bowdoin College                                                                0.0000
## Colby College                                                                  0.0000
## Washington College                                                             0.0313
## Amherst College                                                                0.0000
## Laboure College                                                                0.0000
## Benjamin Franklin Institute of Technology                                      0.0000
## College of the Holy Cross                                                      0.0000
## Stonehill College                                                              0.0000
## Wellesley College                                                              0.0000
## Wheaton College                                                                0.0000
## Albion College                                                                 0.0071
## Alma College                                                                   0.0000
## Hope College                                                                   0.0000
## Kalamazoo College                                                              0.0000
## Carleton College                                                               0.0000
## Gustavus Adolphus College                                                      0.0000
## Macalester College                                                             0.0000
## College of Saint Benedict                                                      0.0000
## St Olaf College                                                                0.0132
## Dunwoody College of Technology                                                 0.0000
## Central Methodist University-College of Liberal Arts and Sciences              0.0000
## Ranken Technical College                                                       0.0000
## Westminster College                                                            0.0000
## Carroll College                                                                0.0000
## Doane University                                                               0.0000
## Colby-Sawyer College                                                           0.0357
## Saint Anselm College                                                           0.0021
## Barnard College                                                                0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                          0.0000
## Hamilton College                                                               0.0000
## Hartwick College                                                               0.0182
## Helene Fuld College of Nursing                                                 0.0000
## Maria College of Albany                                                        0.0359
## Marymount Manhattan College                                                    0.0000
## Trocaire College                                                               0.0021
## Union College                                                                  0.0501
## Vassar College                                                                 0.0034
## Belmont Abbey College                                                          0.0390
## Davidson College                                                               0.0000
## Guilford College                                                               0.0000
## North Carolina Wesleyan College                                                0.0019
## Aultman College of Nursing and Health Sciences                                 0.0000
## Cincinnati College of Mortuary Science                                         0.0000
## Denison University                                                             0.0038
## Good Samaritan College of Nursing and Health Science                           0.0000
## Kenyon College                                                                 0.0000
## Mercy College of Ohio                                                          0.0259
## Ohio Wesleyan University                                                       0.0000
## Wilmington College                                                             0.0036
## The College of Wooster                                                         0.0000
## Linfield College-McMinnville Campus                                            0.0000
## Allegheny College                                                              0.0000
## Dickinson College                                                              0.0000
## Franklin and Marshall College                                                  0.0000
## Gettysburg College                                                             0.0000
## Haverford College                                                              0.0000
## Lafayette College                                                              0.0000
## Lycoming College                                                               0.0000
## Muhlenberg College                                                             0.0000
## Susquehanna University                                                         0.0000
## Swarthmore College                                                             0.0000
## Thiel College                                                                  0.0130
## Ursinus College                                                                0.0000
## Wofford College                                                                0.0301
## Presentation College                                                           0.0000
## Baptist Memorial College of Health Sciences                                    0.0000
## Maryville College                                                              0.0000
## McMurry University                                                             0.0000
## Southwestern University                                                        0.0000
## Averett University                                                             0.0240
## Bridgewater College                                                            0.0731
## Hampden-Sydney College                                                         0.0000
## Centra College of Nursing                                                      0.0000
## Sentara College of Health Sciences                                             0.0000
## Randolph-Macon College                                                         0.0000
## Bon Secours Memorial College of Nursing                                        0.0000
## Roanoke College                                                                0.0000
## Whitman College                                                                0.0399
## Beloit College                                                                 0.0000
## Ripon College                                                                  0.0000
## Johnson & Wales University-North Miami                                         0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences             0.0000
## Linfield College-School of Nursing                                             0.0000
## Pillar College                                                                 0.3204
## Flagler College-Tallahassee                                                    0.0000
## Johnson & Wales University-Charlotte                                           0.0016
## The King's College                                                             0.6768
## Whitworth University-Adult Degree Programs                                     0.0909
##                                                                    deg_per.biological
## Birmingham-Southern College                                                    0.1489
## Huntingdon College                                                             0.1304
## Arizona Christian University                                                   0.0539
## Lyon College                                                                   0.2041
## Ouachita Baptist University                                                    0.1455
## Harvey Mudd College                                                            0.0870
## Menlo College                                                                  0.0000
## Occidental College                                                             0.1238
## Pacific Union College                                                          0.0763
## Pitzer College                                                                 0.0709
## Pomona College                                                                 0.1527
## Thomas Aquinas College                                                         0.0000
## Westmont College                                                               0.0843
## Connecticut College                                                            0.1981
## Goodwin College                                                                0.0000
## Eckerd College                                                                 0.2428
## Florida College                                                                0.0000
## Ringling College of Art and Design                                             0.0000
## Agnes Scott College                                                            0.1852
## Morehouse College                                                              0.0930
## Oglethorpe University                                                          0.0864
## Spelman College                                                                0.1659
## Augustana College                                                              0.1971
## Eureka College                                                                 0.0494
## Illinois Wesleyan University                                                   0.1015
## Illinois College                                                               0.2212
## Lakeview College of Nursing                                                    0.0000
## Monmouth College                                                               0.0448
## DePauw University                                                              0.0979
## Hanover College                                                                0.1834
## Holy Cross College                                                             0.0000
## Mid-America College of Funeral Service                                         0.0000
## Wabash College                                                                 0.1206
## Central College                                                                0.2516
## Coe College                                                                    0.1527
## Cornell College                                                                0.1500
## Grinnell College                                                               0.1818
## Iowa Wesleyan University                                                       0.1163
## Luther College                                                                 0.1055
## Mercy College of Health Sciences                                               0.0000
## St Luke's College                                                              0.0000
## Wartburg College                                                               0.1731
## Bethany College                                                                0.1491
## Bethel College-North Newton                                                    0.0625
## Hesston College                                                                0.0000
## McPherson College                                                              0.0656
## Sterling College                                                               0.0948
## Centre College                                                                 0.1030
## Transylvania University                                                        0.1611
## Bates College                                                                  0.1607
## Bowdoin College                                                                0.1677
## Colby College                                                                  0.1281
## Washington College                                                             0.1599
## Amherst College                                                                0.1097
## Laboure College                                                                0.0000
## Benjamin Franklin Institute of Technology                                      0.0000
## College of the Holy Cross                                                      0.0690
## Stonehill College                                                              0.1046
## Wellesley College                                                              0.1545
## Wheaton College                                                                0.1364
## Albion College                                                                 0.1500
## Alma College                                                                   0.0912
## Hope College                                                                   0.0709
## Kalamazoo College                                                              0.1763
## Carleton College                                                               0.1027
## Gustavus Adolphus College                                                      0.0862
## Macalester College                                                             0.1340
## College of Saint Benedict                                                      0.1153
## St Olaf College                                                                0.1278
## Dunwoody College of Technology                                                 0.0000
## Central Methodist University-College of Liberal Arts and Sciences              0.1422
## Ranken Technical College                                                       0.0000
## Westminster College                                                            0.1437
## Carroll College                                                                0.1434
## Doane University                                                               0.1498
## Colby-Sawyer College                                                           0.0964
## Saint Anselm College                                                           0.0527
## Barnard College                                                                0.1290
## Phillips School of Nursing at Mount Sinai Beth Israel                          0.0000
## Hamilton College                                                               0.1153
## Hartwick College                                                               0.1241
## Helene Fuld College of Nursing                                                 0.0000
## Maria College of Albany                                                        0.0000
## Marymount Manhattan College                                                    0.0188
## Trocaire College                                                               0.0000
## Union College                                                                  0.1723
## Vassar College                                                                 0.1350
## Belmont Abbey College                                                          0.0714
## Davidson College                                                               0.1087
## Guilford College                                                               0.0483
## North Carolina Wesleyan College                                                0.0149
## Aultman College of Nursing and Health Sciences                                 0.0000
## Cincinnati College of Mortuary Science                                         0.0000
## Denison University                                                             0.1379
## Good Samaritan College of Nursing and Health Science                           0.0000
## Kenyon College                                                                 0.1309
## Mercy College of Ohio                                                          0.0047
## Ohio Wesleyan University                                                       0.1150
## Wilmington College                                                             0.0505
## The College of Wooster                                                         0.1846
## Linfield College-McMinnville Campus                                            0.1085
## Allegheny College                                                              0.1985
## Dickinson College                                                              0.1075
## Franklin and Marshall College                                                  0.1225
## Gettysburg College                                                             0.1623
## Haverford College                                                              0.0943
## Lafayette College                                                              0.1230
## Lycoming College                                                               0.1179
## Muhlenberg College                                                             0.1463
## Susquehanna University                                                         0.1656
## Swarthmore College                                                             0.1321
## Thiel College                                                                  0.1104
## Ursinus College                                                                0.3490
## Wofford College                                                                0.1759
## Presentation College                                                           0.0347
## Baptist Memorial College of Health Sciences                                    0.0648
## Maryville College                                                              0.1208
## McMurry University                                                             0.0662
## Southwestern University                                                        0.1258
## Averett University                                                             0.0000
## Bridgewater College                                                            0.0783
## Hampden-Sydney College                                                         0.1260
## Centra College of Nursing                                                      0.0000
## Sentara College of Health Sciences                                             0.0000
## Randolph-Macon College                                                         0.1281
## Bon Secours Memorial College of Nursing                                        0.0000
## Roanoke College                                                                0.0877
## Whitman College                                                                0.1782
## Beloit College                                                                 0.0420
## Ripon College                                                                  0.0818
## Johnson & Wales University-North Miami                                         0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences             0.0000
## Linfield College-School of Nursing                                             0.0000
## Pillar College                                                                 0.0000
## Flagler College-Tallahassee                                                    0.0000
## Johnson & Wales University-Charlotte                                           0.0000
## The King's College                                                             0.0000
## Whitworth University-Adult Degree Programs                                     0.0000
##                                                                    deg_per.mathematics
## Birmingham-Southern College                                                     0.0674
## Huntingdon College                                                              0.0087
## Arizona Christian University                                                    0.0000
## Lyon College                                                                    0.0612
## Ouachita Baptist University                                                     0.0061
## Harvey Mudd College                                                             0.0326
## Menlo College                                                                   0.0000
## Occidental College                                                              0.0432
## Pacific Union College                                                           0.0026
## Pitzer College                                                                  0.0512
## Pomona College                                                                  0.0979
## Thomas Aquinas College                                                          0.0000
## Westmont College                                                                0.0174
## Connecticut College                                                             0.0118
## Goodwin College                                                                 0.0000
## Eckerd College                                                                  0.0103
## Florida College                                                                 0.0000
## Ringling College of Art and Design                                              0.0000
## Agnes Scott College                                                             0.0423
## Morehouse College                                                               0.0402
## Oglethorpe University                                                           0.0409
## Spelman College                                                                 0.0404
## Augustana College                                                               0.0129
## Eureka College                                                                  0.0309
## Illinois Wesleyan University                                                    0.0248
## Illinois College                                                                0.0144
## Lakeview College of Nursing                                                     0.0000
## Monmouth College                                                                0.0261
## DePauw University                                                               0.0146
## Hanover College                                                                 0.0175
## Holy Cross College                                                              0.0000
## Mid-America College of Funeral Service                                          0.0000
## Wabash College                                                                  0.1307
## Central College                                                                 0.0191
## Coe College                                                                     0.0218
## Cornell College                                                                 0.0182
## Grinnell College                                                                0.0494
## Iowa Wesleyan University                                                        0.0000
## Luther College                                                                  0.0274
## Mercy College of Health Sciences                                                0.0000
## St Luke's College                                                               0.0000
## Wartburg College                                                                0.0302
## Bethany College                                                                 0.0000
## Bethel College-North Newton                                                     0.0313
## Hesston College                                                                 0.0000
## McPherson College                                                               0.0000
## Sterling College                                                                0.0086
## Centre College                                                                  0.0455
## Transylvania University                                                         0.0237
## Bates College                                                                   0.0444
## Bowdoin College                                                                 0.0593
## Colby College                                                                   0.0579
## Washington College                                                              0.0125
## Amherst College                                                                 0.1097
## Laboure College                                                                 0.0000
## Benjamin Franklin Institute of Technology                                       0.0000
## College of the Holy Cross                                                       0.0582
## Stonehill College                                                               0.0220
## Wellesley College                                                               0.0289
## Wheaton College                                                                 0.0170
## Albion College                                                                  0.0286
## Alma College                                                                    0.0034
## Hope College                                                                    0.0043
## Kalamazoo College                                                               0.0192
## Carleton College                                                                0.0760
## Gustavus Adolphus College                                                       0.0502
## Macalester College                                                              0.0699
## College of Saint Benedict                                                       0.0139
## St Olaf College                                                                 0.0778
## Dunwoody College of Technology                                                  0.0000
## Central Methodist University-College of Liberal Arts and Sciences               0.0129
## Ranken Technical College                                                        0.0000
## Westminster College                                                             0.0115
## Carroll College                                                                 0.0140
## Doane University                                                                0.0264
## Colby-Sawyer College                                                            0.0000
## Saint Anselm College                                                            0.0127
## Barnard College                                                                 0.0399
## Phillips School of Nursing at Mount Sinai Beth Israel                           0.0000
## Hamilton College                                                                0.0461
## Hartwick College                                                                0.0073
## Helene Fuld College of Nursing                                                  0.0000
## Maria College of Albany                                                         0.0000
## Marymount Manhattan College                                                     0.0000
## Trocaire College                                                                0.0000
## Union College                                                                   0.0301
## Vassar College                                                                  0.0376
## Belmont Abbey College                                                           0.0227
## Davidson College                                                                0.0469
## Guilford College                                                                0.0074
## North Carolina Wesleyan College                                                 0.0074
## Aultman College of Nursing and Health Sciences                                  0.0000
## Cincinnati College of Mortuary Science                                          0.0000
## Denison University                                                              0.0153
## Good Samaritan College of Nursing and Health Science                            0.0000
## Kenyon College                                                                  0.0173
## Mercy College of Ohio                                                           0.0000
## Ohio Wesleyan University                                                        0.0147
## Wilmington College                                                              0.0036
## The College of Wooster                                                          0.0514
## Linfield College-McMinnville Campus                                             0.0264
## Allegheny College                                                               0.0309
## Dickinson College                                                               0.0208
## Franklin and Marshall College                                                   0.0360
## Gettysburg College                                                              0.0397
## Haverford College                                                               0.0692
## Lafayette College                                                               0.0252
## Lycoming College                                                                0.0380
## Muhlenberg College                                                              0.0425
## Susquehanna University                                                          0.0064
## Swarthmore College                                                              0.0478
## Thiel College                                                                   0.0000
## Ursinus College                                                                 0.0469
## Wofford College                                                                 0.0255
## Presentation College                                                            0.0000
## Baptist Memorial College of Health Sciences                                     0.0000
## Maryville College                                                               0.0145
## McMurry University                                                              0.0000
## Southwestern University                                                         0.0307
## Averett University                                                              0.0299
## Bridgewater College                                                             0.0104
## Hampden-Sydney College                                                          0.0203
## Centra College of Nursing                                                       0.0000
## Sentara College of Health Sciences                                              0.0000
## Randolph-Macon College                                                          0.0125
## Bon Secours Memorial College of Nursing                                         0.0000
## Roanoke College                                                                 0.0110
## Whitman College                                                                 0.0452
## Beloit College                                                                  0.0153
## Ripon College                                                                   0.0126
## Johnson & Wales University-North Miami                                          0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences              0.0000
## Linfield College-School of Nursing                                              0.0000
## Pillar College                                                                  0.0000
## Flagler College-Tallahassee                                                     0.0000
## Johnson & Wales University-Charlotte                                            0.0000
## The King's College                                                              0.0000
## Whitworth University-Adult Degree Programs                                      0.0000
##                                                                    deg_per.multidiscipline
## Birmingham-Southern College                                                         0.0142
## Huntingdon College                                                                  0.0000
## Arizona Christian University                                                        0.0000
## Lyon College                                                                        0.0000
## Ouachita Baptist University                                                         0.0000
## Harvey Mudd College                                                                 0.1359
## Menlo College                                                                       0.0000
## Occidental College                                                                  0.0511
## Pacific Union College                                                               0.0000
## Pitzer College                                                                      0.1496
## Pomona College                                                                      0.0477
## Thomas Aquinas College                                                              0.0000
## Westmont College                                                                    0.0000
## Connecticut College                                                                 0.0071
## Goodwin College                                                                     0.0000
## Eckerd College                                                                      0.0082
## Florida College                                                                     0.0000
## Ringling College of Art and Design                                                  0.0000
## Agnes Scott College                                                                 0.0317
## Morehouse College                                                                   0.0101
## Oglethorpe University                                                               0.0273
## Spelman College                                                                     0.0628
## Augustana College                                                                   0.0000
## Eureka College                                                                      0.0000
## Illinois Wesleyan University                                                        0.0223
## Illinois College                                                                    0.0481
## Lakeview College of Nursing                                                         0.0000
## Monmouth College                                                                    0.0485
## DePauw University                                                                   0.0208
## Hanover College                                                                     0.0262
## Holy Cross College                                                                  0.0000
## Mid-America College of Funeral Service                                              0.0000
## Wabash College                                                                      0.0000
## Central College                                                                     0.0032
## Coe College                                                                         0.0218
## Cornell College                                                                     0.0364
## Grinnell College                                                                    0.0104
## Iowa Wesleyan University                                                            0.0000
## Luther College                                                                      0.0169
## Mercy College of Health Sciences                                                    0.0000
## St Luke's College                                                                   0.0000
## Wartburg College                                                                    0.0000
## Bethany College                                                                     0.0000
## Bethel College-North Newton                                                         0.0104
## Hesston College                                                                     0.0000
## McPherson College                                                                   0.0000
## Sterling College                                                                    0.0000
## Centre College                                                                      0.1061
## Transylvania University                                                             0.0332
## Bates College                                                                       0.0148
## Bowdoin College                                                                     0.0102
## Colby College                                                                       0.0640
## Washington College                                                                  0.0000
## Amherst College                                                                     0.0065
## Laboure College                                                                     0.0000
## Benjamin Franklin Institute of Technology                                           0.0000
## College of the Holy Cross                                                           0.0528
## Stonehill College                                                                   0.0532
## Wellesley College                                                                   0.0390
## Wheaton College                                                                     0.0085
## Albion College                                                                      0.0000
## Alma College                                                                        0.0034
## Hope College                                                                        0.0391
## Kalamazoo College                                                                   0.0064
## Carleton College                                                                    0.0021
## Gustavus Adolphus College                                                           0.0016
## Macalester College                                                                  0.0718
## College of Saint Benedict                                                           0.1034
## St Olaf College                                                                     0.0044
## Dunwoody College of Technology                                                      0.0000
## Central Methodist University-College of Liberal Arts and Sciences                   0.0560
## Ranken Technical College                                                            0.0000
## Westminster College                                                                 0.0230
## Carroll College                                                                     0.0350
## Doane University                                                                    0.0396
## Colby-Sawyer College                                                                0.0036
## Saint Anselm College                                                                0.0274
## Barnard College                                                                     0.0123
## Phillips School of Nursing at Mount Sinai Beth Israel                               0.0000
## Hamilton College                                                                    0.0210
## Hartwick College                                                                    0.0000
## Helene Fuld College of Nursing                                                      0.0000
## Maria College of Albany                                                             0.0000
## Marymount Manhattan College                                                         0.0188
## Trocaire College                                                                    0.0000
## Union College                                                                       0.0020
## Vassar College                                                                      0.0496
## Belmont Abbey College                                                               0.0000
## Davidson College                                                                    0.0554
## Guilford College                                                                    0.0186
## North Carolina Wesleyan College                                                     0.0000
## Aultman College of Nursing and Health Sciences                                      0.0000
## Cincinnati College of Mortuary Science                                              0.0000
## Denison University                                                                  0.0000
## Good Samaritan College of Nursing and Health Science                                0.0000
## Kenyon College                                                                      0.0914
## Mercy College of Ohio                                                               0.0000
## Ohio Wesleyan University                                                            0.0265
## Wilmington College                                                                  0.0000
## The College of Wooster                                                              0.0210
## Linfield College-McMinnville Campus                                                 0.0000
## Allegheny College                                                                   0.0052
## Dickinson College                                                                   0.0019
## Franklin and Marshall College                                                       0.1532
## Gettysburg College                                                                  0.0447
## Haverford College                                                                   0.0063
## Lafayette College                                                                   0.0000
## Lycoming College                                                                    0.0114
## Muhlenberg College                                                                  0.0068
## Susquehanna University                                                              0.0000
## Swarthmore College                                                                  0.0273
## Thiel College                                                                       0.0000
## Ursinus College                                                                     0.0026
## Wofford College                                                                     0.0023
## Presentation College                                                                0.0278
## Baptist Memorial College of Health Sciences                                         0.0000
## Maryville College                                                                   0.0000
## McMurry University                                                                  0.0728
## Southwestern University                                                             0.0000
## Averett University                                                                  0.0180
## Bridgewater College                                                                 0.0000
## Hampden-Sydney College                                                              0.0000
## Centra College of Nursing                                                           0.0000
## Sentara College of Health Sciences                                                  0.0000
## Randolph-Macon College                                                              0.0094
## Bon Secours Memorial College of Nursing                                             0.0000
## Roanoke College                                                                     0.0154
## Whitman College                                                                     0.0053
## Beloit College                                                                      0.0420
## Ripon College                                                                       0.0252
## Johnson & Wales University-North Miami                                              0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                  0.0000
## Linfield College-School of Nursing                                                  0.0000
## Pillar College                                                                      0.0000
## Flagler College-Tallahassee                                                         0.0000
## Johnson & Wales University-Charlotte                                                0.0000
## The King's College                                                                  0.0000
## Whitworth University-Adult Degree Programs                                          0.0000
##                                                                    deg_per.parks_recreation_fitness
## Birmingham-Southern College                                                                  0.0000
## Huntingdon College                                                                           0.1739
## Arizona Christian University                                                                 0.0000
## Lyon College                                                                                 0.0000
## Ouachita Baptist University                                                                  0.0485
## Harvey Mudd College                                                                          0.0000
## Menlo College                                                                                0.0000
## Occidental College                                                                           0.0334
## Pacific Union College                                                                        0.0158
## Pitzer College                                                                               0.0000
## Pomona College                                                                               0.0000
## Thomas Aquinas College                                                                       0.0000
## Westmont College                                                                             0.1279
## Connecticut College                                                                          0.0000
## Goodwin College                                                                              0.0000
## Eckerd College                                                                               0.0000
## Florida College                                                                              0.0000
## Ringling College of Art and Design                                                           0.0000
## Agnes Scott College                                                                          0.0000
## Morehouse College                                                                            0.0653
## Oglethorpe University                                                                        0.0000
## Spelman College                                                                              0.0000
## Augustana College                                                                            0.0000
## Eureka College                                                                               0.0556
## Illinois Wesleyan University                                                                 0.0025
## Illinois College                                                                             0.0000
## Lakeview College of Nursing                                                                  0.0000
## Monmouth College                                                                             0.1157
## DePauw University                                                                            0.0375
## Hanover College                                                                              0.1004
## Holy Cross College                                                                           0.0000
## Mid-America College of Funeral Service                                                       0.0000
## Wabash College                                                                               0.0000
## Central College                                                                              0.0000
## Coe College                                                                                  0.0436
## Cornell College                                                                              0.0682
## Grinnell College                                                                             0.0000
## Iowa Wesleyan University                                                                     0.0698
## Luther College                                                                               0.0274
## Mercy College of Health Sciences                                                             0.0000
## St Luke's College                                                                            0.0000
## Wartburg College                                                                             0.0385
## Bethany College                                                                              0.1404
## Bethel College-North Newton                                                                  0.1042
## Hesston College                                                                              0.0000
## McPherson College                                                                            0.1639
## Sterling College                                                                             0.1293
## Centre College                                                                               0.0000
## Transylvania University                                                                      0.0616
## Bates College                                                                                0.0000
## Bowdoin College                                                                              0.0000
## Colby College                                                                                0.0000
## Washington College                                                                           0.0000
## Amherst College                                                                              0.0000
## Laboure College                                                                              0.0000
## Benjamin Franklin Institute of Technology                                                    0.0000
## College of the Holy Cross                                                                    0.0000
## Stonehill College                                                                            0.0000
## Wellesley College                                                                            0.0000
## Wheaton College                                                                              0.0000
## Albion College                                                                               0.0750
## Alma College                                                                                 0.0000
## Hope College                                                                                 0.0695
## Kalamazoo College                                                                            0.0000
## Carleton College                                                                             0.0000
## Gustavus Adolphus College                                                                    0.0564
## Macalester College                                                                           0.0000
## College of Saint Benedict                                                                    0.0000
## St Olaf College                                                                              0.0235
## Dunwoody College of Technology                                                               0.0000
## Central Methodist University-College of Liberal Arts and Sciences                            0.0474
## Ranken Technical College                                                                     0.0000
## Westminster College                                                                          0.0862
## Carroll College                                                                              0.0000
## Doane University                                                                             0.0000
## Colby-Sawyer College                                                                         0.1321
## Saint Anselm College                                                                         0.0000
## Barnard College                                                                              0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                        0.0000
## Hamilton College                                                                             0.0000
## Hartwick College                                                                             0.0000
## Helene Fuld College of Nursing                                                               0.0000
## Maria College of Albany                                                                      0.0000
## Marymount Manhattan College                                                                  0.0000
## Trocaire College                                                                             0.0000
## Union College                                                                                0.0000
## Vassar College                                                                               0.0000
## Belmont Abbey College                                                                        0.0974
## Davidson College                                                                             0.0000
## Guilford College                                                                             0.1115
## North Carolina Wesleyan College                                                              0.0372
## Aultman College of Nursing and Health Sciences                                               0.0000
## Cincinnati College of Mortuary Science                                                       0.0000
## Denison University                                                                           0.0192
## Good Samaritan College of Nursing and Health Science                                         0.0000
## Kenyon College                                                                               0.0000
## Mercy College of Ohio                                                                        0.0000
## Ohio Wesleyan University                                                                     0.0944
## Wilmington College                                                                           0.0830
## The College of Wooster                                                                       0.0000
## Linfield College-McMinnville Campus                                                          0.0968
## Allegheny College                                                                            0.0000
## Dickinson College                                                                            0.0000
## Franklin and Marshall College                                                                0.0000
## Gettysburg College                                                                           0.0000
## Haverford College                                                                            0.0000
## Lafayette College                                                                            0.0000
## Lycoming College                                                                             0.0000
## Muhlenberg College                                                                           0.0000
## Susquehanna University                                                                       0.0000
## Swarthmore College                                                                           0.0000
## Thiel College                                                                                0.0000
## Ursinus College                                                                              0.0000
## Wofford College                                                                              0.0000
## Presentation College                                                                         0.0903
## Baptist Memorial College of Health Sciences                                                  0.0000
## Maryville College                                                                            0.1208
## McMurry University                                                                           0.0596
## Southwestern University                                                                      0.0859
## Averett University                                                                           0.1497
## Bridgewater College                                                                          0.0940
## Hampden-Sydney College                                                                       0.0000
## Centra College of Nursing                                                                    0.0000
## Sentara College of Health Sciences                                                           0.0000
## Randolph-Macon College                                                                       0.0000
## Bon Secours Memorial College of Nursing                                                      0.0000
## Roanoke College                                                                              0.1118
## Whitman College                                                                              0.0000
## Beloit College                                                                               0.0000
## Ripon College                                                                                0.1132
## Johnson & Wales University-North Miami                                                       0.0711
## Southeast Missouri Hospital College of Nursing and Health Sciences                           0.0000
## Linfield College-School of Nursing                                                           0.0000
## Pillar College                                                                               0.0000
## Flagler College-Tallahassee                                                                  0.0000
## Johnson & Wales University-Charlotte                                                         0.0616
## The King's College                                                                           0.0000
## Whitworth University-Adult Degree Programs                                                   0.0000
##                                                                    deg_per.philosophy_religious
## Birmingham-Southern College                                                              0.0213
## Huntingdon College                                                                       0.0043
## Arizona Christian University                                                             0.0000
## Lyon College                                                                             0.0068
## Ouachita Baptist University                                                              0.0485
## Harvey Mudd College                                                                      0.0000
## Menlo College                                                                            0.0000
## Occidental College                                                                       0.0138
## Pacific Union College                                                                    0.0000
## Pitzer College                                                                           0.0118
## Pomona College                                                                           0.0048
## Thomas Aquinas College                                                                   0.0000
## Westmont College                                                                         0.0378
## Connecticut College                                                                      0.0142
## Goodwin College                                                                          0.0000
## Eckerd College                                                                           0.0041
## Florida College                                                                          0.0000
## Ringling College of Art and Design                                                       0.0000
## Agnes Scott College                                                                      0.0106
## Morehouse College                                                                        0.0201
## Oglethorpe University                                                                    0.0136
## Spelman College                                                                          0.0045
## Augustana College                                                                        0.0226
## Eureka College                                                                           0.0062
## Illinois Wesleyan University                                                             0.0099
## Illinois College                                                                         0.0048
## Lakeview College of Nursing                                                              0.0000
## Monmouth College                                                                         0.0187
## DePauw University                                                                        0.0292
## Hanover College                                                                          0.0044
## Holy Cross College                                                                       0.0000
## Mid-America College of Funeral Service                                                   0.0000
## Wabash College                                                                           0.0754
## Central College                                                                          0.0032
## Coe College                                                                              0.0000
## Cornell College                                                                          0.0273
## Grinnell College                                                                         0.0208
## Iowa Wesleyan University                                                                 0.0000
## Luther College                                                                           0.0127
## Mercy College of Health Sciences                                                         0.0000
## St Luke's College                                                                        0.0000
## Wartburg College                                                                         0.0137
## Bethany College                                                                          0.0088
## Bethel College-North Newton                                                              0.0104
## Hesston College                                                                          0.0000
## McPherson College                                                                        0.0082
## Sterling College                                                                         0.0690
## Centre College                                                                           0.0333
## Transylvania University                                                                  0.0237
## Bates College                                                                            0.0381
## Bowdoin College                                                                          0.0102
## Colby College                                                                            0.0269
## Washington College                                                                       0.0094
## Amherst College                                                                          0.0237
## Laboure College                                                                          0.0000
## Benjamin Franklin Institute of Technology                                                0.0000
## College of the Holy Cross                                                                0.0149
## Stonehill College                                                                        0.0165
## Wellesley College                                                                        0.0187
## Wheaton College                                                                          0.0142
## Albion College                                                                           0.0071
## Alma College                                                                             0.0000
## Hope College                                                                             0.0101
## Kalamazoo College                                                                        0.0513
## Carleton College                                                                         0.0411
## Gustavus Adolphus College                                                                0.0235
## Macalester College                                                                       0.0272
## College of Saint Benedict                                                                0.0020
## St Olaf College                                                                          0.0308
## Dunwoody College of Technology                                                           0.0000
## Central Methodist University-College of Liberal Arts and Sciences                        0.0000
## Ranken Technical College                                                                 0.0000
## Westminster College                                                                      0.0287
## Carroll College                                                                          0.0000
## Doane University                                                                         0.0000
## Colby-Sawyer College                                                                     0.0000
## Saint Anselm College                                                                     0.0000
## Barnard College                                                                          0.0154
## Phillips School of Nursing at Mount Sinai Beth Israel                                    0.0000
## Hamilton College                                                                         0.0189
## Hartwick College                                                                         0.0146
## Helene Fuld College of Nursing                                                           0.0000
## Maria College of Albany                                                                  0.0000
## Marymount Manhattan College                                                              0.0000
## Trocaire College                                                                         0.0000
## Union College                                                                            0.0120
## Vassar College                                                                           0.0171
## Belmont Abbey College                                                                    0.0065
## Davidson College                                                                         0.0277
## Guilford College                                                                         0.0595
## North Carolina Wesleyan College                                                          0.0130
## Aultman College of Nursing and Health Sciences                                           0.0000
## Cincinnati College of Mortuary Science                                                   0.0000
## Denison University                                                                       0.0153
## Good Samaritan College of Nursing and Health Science                                     0.0000
## Kenyon College                                                                           0.0296
## Mercy College of Ohio                                                                    0.0000
## Ohio Wesleyan University                                                                 0.0059
## Wilmington College                                                                       0.0000
## The College of Wooster                                                                   0.0327
## Linfield College-McMinnville Campus                                                      0.0088
## Allegheny College                                                                        0.0077
## Dickinson College                                                                        0.0132
## Franklin and Marshall College                                                            0.0162
## Gettysburg College                                                                       0.0215
## Haverford College                                                                        0.0503
## Lafayette College                                                                        0.0126
## Lycoming College                                                                         0.0114
## Muhlenberg College                                                                       0.0153
## Susquehanna University                                                                   0.0127
## Swarthmore College                                                                       0.0159
## Thiel College                                                                            0.0519
## Ursinus College                                                                          0.0130
## Wofford College                                                                          0.0139
## Presentation College                                                                     0.0069
## Baptist Memorial College of Health Sciences                                              0.0000
## Maryville College                                                                        0.0048
## McMurry University                                                                       0.0265
## Southwestern University                                                                  0.0153
## Averett University                                                                       0.0060
## Bridgewater College                                                                      0.0000
## Hampden-Sydney College                                                                   0.0163
## Centra College of Nursing                                                                0.0000
## Sentara College of Health Sciences                                                       0.0000
## Randolph-Macon College                                                                   0.0156
## Bon Secours Memorial College of Nursing                                                  0.0000
## Roanoke College                                                                          0.0197
## Whitman College                                                                          0.0346
## Beloit College                                                                           0.0191
## Ripon College                                                                            0.0126
## Johnson & Wales University-North Miami                                                   0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                       0.0000
## Linfield College-School of Nursing                                                       0.0000
## Pillar College                                                                           0.0000
## Flagler College-Tallahassee                                                              0.0000
## Johnson & Wales University-Charlotte                                                     0.0000
## The King's College                                                                       0.0404
## Whitworth University-Adult Degree Programs                                               0.0000
##                                                                    deg_per.theology_religious_vocation
## Birmingham-Southern College                                                                     0.0000
## Huntingdon College                                                                              0.0000
## Arizona Christian University                                                                    0.1557
## Lyon College                                                                                    0.0000
## Ouachita Baptist University                                                                     0.0606
## Harvey Mudd College                                                                             0.0000
## Menlo College                                                                                   0.0000
## Occidental College                                                                              0.0000
## Pacific Union College                                                                           0.0184
## Pitzer College                                                                                  0.0000
## Pomona College                                                                                  0.0000
## Thomas Aquinas College                                                                          0.0000
## Westmont College                                                                                0.0000
## Connecticut College                                                                             0.0000
## Goodwin College                                                                                 0.0000
## Eckerd College                                                                                  0.0000
## Florida College                                                                                 0.0000
## Ringling College of Art and Design                                                              0.0000
## Agnes Scott College                                                                             0.0000
## Morehouse College                                                                               0.0000
## Oglethorpe University                                                                           0.0000
## Spelman College                                                                                 0.0000
## Augustana College                                                                               0.0000
## Eureka College                                                                                  0.0000
## Illinois Wesleyan University                                                                    0.0000
## Illinois College                                                                                0.0000
## Lakeview College of Nursing                                                                     0.0000
## Monmouth College                                                                                0.0037
## DePauw University                                                                               0.0000
## Hanover College                                                                                 0.0000
## Holy Cross College                                                                              0.0274
## Mid-America College of Funeral Service                                                          0.0000
## Wabash College                                                                                  0.0000
## Central College                                                                                 0.0000
## Coe College                                                                                     0.0000
## Cornell College                                                                                 0.0000
## Grinnell College                                                                                0.0000
## Iowa Wesleyan University                                                                        0.0000
## Luther College                                                                                  0.0000
## Mercy College of Health Sciences                                                                0.0000
## St Luke's College                                                                               0.0000
## Wartburg College                                                                                0.0000
## Bethany College                                                                                 0.0000
## Bethel College-North Newton                                                                     0.0000
## Hesston College                                                                                 0.0000
## McPherson College                                                                               0.0000
## Sterling College                                                                                0.0000
## Centre College                                                                                  0.0000
## Transylvania University                                                                         0.0000
## Bates College                                                                                   0.0000
## Bowdoin College                                                                                 0.0000
## Colby College                                                                                   0.0000
## Washington College                                                                              0.0000
## Amherst College                                                                                 0.0000
## Laboure College                                                                                 0.0000
## Benjamin Franklin Institute of Technology                                                       0.0000
## College of the Holy Cross                                                                       0.0000
## Stonehill College                                                                               0.0000
## Wellesley College                                                                               0.0000
## Wheaton College                                                                                 0.0000
## Albion College                                                                                  0.0000
## Alma College                                                                                    0.0000
## Hope College                                                                                    0.0000
## Kalamazoo College                                                                               0.0000
## Carleton College                                                                                0.0000
## Gustavus Adolphus College                                                                       0.0000
## Macalester College                                                                              0.0000
## College of Saint Benedict                                                                       0.0040
## St Olaf College                                                                                 0.0015
## Dunwoody College of Technology                                                                  0.0000
## Central Methodist University-College of Liberal Arts and Sciences                               0.0172
## Ranken Technical College                                                                        0.0000
## Westminster College                                                                             0.0000
## Carroll College                                                                                 0.0070
## Doane University                                                                                0.0000
## Colby-Sawyer College                                                                            0.0000
## Saint Anselm College                                                                            0.0000
## Barnard College                                                                                 0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                           0.0000
## Hamilton College                                                                                0.0000
## Hartwick College                                                                                0.0000
## Helene Fuld College of Nursing                                                                  0.0000
## Maria College of Albany                                                                         0.0000
## Marymount Manhattan College                                                                     0.0000
## Trocaire College                                                                                0.0000
## Union College                                                                                   0.0000
## Vassar College                                                                                  0.0000
## Belmont Abbey College                                                                           0.0195
## Davidson College                                                                                0.0000
## Guilford College                                                                                0.0000
## North Carolina Wesleyan College                                                                 0.0000
## Aultman College of Nursing and Health Sciences                                                  0.0000
## Cincinnati College of Mortuary Science                                                          0.0000
## Denison University                                                                              0.0000
## Good Samaritan College of Nursing and Health Science                                            0.0000
## Kenyon College                                                                                  0.0000
## Mercy College of Ohio                                                                           0.0000
## Ohio Wesleyan University                                                                        0.0000
## Wilmington College                                                                              0.0000
## The College of Wooster                                                                          0.0000
## Linfield College-McMinnville Campus                                                             0.0000
## Allegheny College                                                                               0.0000
## Dickinson College                                                                               0.0000
## Franklin and Marshall College                                                                   0.0000
## Gettysburg College                                                                              0.0000
## Haverford College                                                                               0.0000
## Lafayette College                                                                               0.0000
## Lycoming College                                                                                0.0000
## Muhlenberg College                                                                              0.0000
## Susquehanna University                                                                          0.0000
## Swarthmore College                                                                              0.0000
## Thiel College                                                                                   0.0000
## Ursinus College                                                                                 0.0000
## Wofford College                                                                                 0.0000
## Presentation College                                                                            0.0000
## Baptist Memorial College of Health Sciences                                                     0.0000
## Maryville College                                                                               0.0000
## McMurry University                                                                              0.0000
## Southwestern University                                                                         0.0000
## Averett University                                                                              0.0000
## Bridgewater College                                                                             0.0000
## Hampden-Sydney College                                                                          0.0000
## Centra College of Nursing                                                                       0.0000
## Sentara College of Health Sciences                                                              0.0000
## Randolph-Macon College                                                                          0.0000
## Bon Secours Memorial College of Nursing                                                         0.0000
## Roanoke College                                                                                 0.0000
## Whitman College                                                                                 0.0000
## Beloit College                                                                                  0.0000
## Ripon College                                                                                   0.0000
## Johnson & Wales University-North Miami                                                          0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                              0.0000
## Linfield College-School of Nursing                                                              0.0000
## Pillar College                                                                                  0.1553
## Flagler College-Tallahassee                                                                     0.0000
## Johnson & Wales University-Charlotte                                                            0.0000
## The King's College                                                                              0.0000
## Whitworth University-Adult Degree Programs                                                      0.0000
##                                                                    deg_per.physical_science
## Birmingham-Southern College                                                          0.0532
## Huntingdon College                                                                   0.0087
## Arizona Christian University                                                         0.0000
## Lyon College                                                                         0.0340
## Ouachita Baptist University                                                          0.0061
## Harvey Mudd College                                                                  0.1576
## Menlo College                                                                        0.0000
## Occidental College                                                                   0.0668
## Pacific Union College                                                                0.0132
## Pitzer College                                                                       0.0236
## Pomona College                                                                       0.1026
## Thomas Aquinas College                                                               0.0000
## Westmont College                                                                     0.0233
## Connecticut College                                                                  0.0189
## Goodwin College                                                                      0.0000
## Eckerd College                                                                       0.0226
## Florida College                                                                      0.0000
## Ringling College of Art and Design                                                   0.0000
## Agnes Scott College                                                                  0.0476
## Morehouse College                                                                    0.0427
## Oglethorpe University                                                                0.0045
## Spelman College                                                                      0.0359
## Augustana College                                                                    0.0258
## Eureka College                                                                       0.0185
## Illinois Wesleyan University                                                         0.0495
## Illinois College                                                                     0.0625
## Lakeview College of Nursing                                                          0.0000
## Monmouth College                                                                     0.0261
## DePauw University                                                                    0.0208
## Hanover College                                                                      0.0524
## Holy Cross College                                                                   0.0000
## Mid-America College of Funeral Service                                               0.0000
## Wabash College                                                                       0.0804
## Central College                                                                      0.0287
## Coe College                                                                          0.0836
## Cornell College                                                                      0.0409
## Grinnell College                                                                     0.0935
## Iowa Wesleyan University                                                             0.0000
## Luther College                                                                       0.0274
## Mercy College of Health Sciences                                                     0.0000
## St Luke's College                                                                    0.0000
## Wartburg College                                                                     0.0055
## Bethany College                                                                      0.0175
## Bethel College-North Newton                                                          0.0208
## Hesston College                                                                      0.0000
## McPherson College                                                                    0.0000
## Sterling College                                                                     0.0086
## Centre College                                                                       0.0636
## Transylvania University                                                              0.0190
## Bates College                                                                        0.0571
## Bowdoin College                                                                      0.0736
## Colby College                                                                        0.0558
## Washington College                                                                   0.0282
## Amherst College                                                                      0.0559
## Laboure College                                                                      0.0000
## Benjamin Franklin Institute of Technology                                            0.0000
## College of the Holy Cross                                                            0.0798
## Stonehill College                                                                    0.0220
## Wellesley College                                                                    0.0526
## Wheaton College                                                                      0.0199
## Albion College                                                                       0.0571
## Alma College                                                                         0.0541
## Hope College                                                                         0.0449
## Kalamazoo College                                                                    0.1122
## Carleton College                                                                     0.1561
## Gustavus Adolphus College                                                            0.0627
## Macalester College                                                                   0.0447
## College of Saint Benedict                                                            0.0298
## St Olaf College                                                                      0.0837
## Dunwoody College of Technology                                                       0.0000
## Central Methodist University-College of Liberal Arts and Sciences                    0.0000
## Ranken Technical College                                                             0.0000
## Westminster College                                                                  0.0345
## Carroll College                                                                      0.0315
## Doane University                                                                     0.0044
## Colby-Sawyer College                                                                 0.0000
## Saint Anselm College                                                                 0.0316
## Barnard College                                                                      0.0215
## Phillips School of Nursing at Mount Sinai Beth Israel                                0.0000
## Hamilton College                                                                     0.0503
## Hartwick College                                                                     0.0547
## Helene Fuld College of Nursing                                                       0.0000
## Maria College of Albany                                                              0.0000
## Marymount Manhattan College                                                          0.0000
## Trocaire College                                                                     0.0000
## Union College                                                                        0.0601
## Vassar College                                                                       0.0479
## Belmont Abbey College                                                                0.0000
## Davidson College                                                                     0.0768
## Guilford College                                                                     0.0260
## North Carolina Wesleyan College                                                      0.0019
## Aultman College of Nursing and Health Sciences                                       0.0000
## Cincinnati College of Mortuary Science                                               0.0000
## Denison University                                                                   0.0517
## Good Samaritan College of Nursing and Health Science                                 0.0000
## Kenyon College                                                                       0.0247
## Mercy College of Ohio                                                                0.0000
## Ohio Wesleyan University                                                             0.0295
## Wilmington College                                                                   0.0253
## The College of Wooster                                                               0.0794
## Linfield College-McMinnville Campus                                                  0.0117
## Allegheny College                                                                    0.0541
## Dickinson College                                                                    0.0321
## Franklin and Marshall College                                                        0.0685
## Gettysburg College                                                                   0.0364
## Haverford College                                                                    0.1352
## Lafayette College                                                                    0.0237
## Lycoming College                                                                     0.0722
## Muhlenberg College                                                                   0.0255
## Susquehanna University                                                               0.0467
## Swarthmore College                                                                   0.0638
## Thiel College                                                                        0.0130
## Ursinus College                                                                      0.0365
## Wofford College                                                                      0.0532
## Presentation College                                                                 0.0208
## Baptist Memorial College of Health Sciences                                          0.0000
## Maryville College                                                                    0.0145
## McMurry University                                                                   0.0066
## Southwestern University                                                              0.0491
## Averett University                                                                   0.0060
## Bridgewater College                                                                  0.0392
## Hampden-Sydney College                                                               0.0447
## Centra College of Nursing                                                            0.0000
## Sentara College of Health Sciences                                                   0.0000
## Randolph-Macon College                                                               0.0500
## Bon Secours Memorial College of Nursing                                              0.0000
## Roanoke College                                                                      0.0263
## Whitman College                                                                      0.1090
## Beloit College                                                                       0.1221
## Ripon College                                                                        0.1069
## Johnson & Wales University-North Miami                                               0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                   0.0000
## Linfield College-School of Nursing                                                   0.0000
## Pillar College                                                                       0.0000
## Flagler College-Tallahassee                                                          0.0000
## Johnson & Wales University-Charlotte                                                 0.0000
## The King's College                                                                   0.0000
## Whitworth University-Adult Degree Programs                                           0.0000
##                                                                    deg_per.psychology
## Birmingham-Southern College                                                    0.1028
## Huntingdon College                                                             0.0174
## Arizona Christian University                                                   0.1856
## Lyon College                                                                   0.1837
## Ouachita Baptist University                                                    0.0455
## Harvey Mudd College                                                            0.0000
## Menlo College                                                                  0.1122
## Occidental College                                                             0.0452
## Pacific Union College                                                          0.0211
## Pitzer College                                                                 0.0630
## Pomona College                                                                 0.0573
## Thomas Aquinas College                                                         0.0000
## Westmont College                                                               0.0785
## Connecticut College                                                            0.0778
## Goodwin College                                                                0.0000
## Eckerd College                                                                 0.1831
## Florida College                                                                0.0000
## Ringling College of Art and Design                                             0.0000
## Agnes Scott College                                                            0.1429
## Morehouse College                                                              0.0603
## Oglethorpe University                                                          0.0955
## Spelman College                                                                0.1726
## Augustana College                                                              0.0711
## Eureka College                                                                 0.1111
## Illinois Wesleyan University                                                   0.1089
## Illinois College                                                               0.0817
## Lakeview College of Nursing                                                    0.0000
## Monmouth College                                                               0.0933
## DePauw University                                                              0.0458
## Hanover College                                                                0.0873
## Holy Cross College                                                             0.1164
## Mid-America College of Funeral Service                                         0.0000
## Wabash College                                                                 0.0553
## Central College                                                                0.0573
## Coe College                                                                    0.0982
## Cornell College                                                                0.0727
## Grinnell College                                                               0.0597
## Iowa Wesleyan University                                                       0.0698
## Luther College                                                                 0.0464
## Mercy College of Health Sciences                                               0.0000
## St Luke's College                                                              0.0000
## Wartburg College                                                               0.0495
## Bethany College                                                                0.0439
## Bethel College-North Newton                                                    0.0417
## Hesston College                                                                0.0000
## McPherson College                                                              0.0164
## Sterling College                                                               0.0172
## Centre College                                                                 0.1182
## Transylvania University                                                        0.0806
## Bates College                                                                  0.0803
## Bowdoin College                                                                0.0450
## Colby College                                                                  0.0764
## Washington College                                                             0.1034
## Amherst College                                                                0.0452
## Laboure College                                                                0.0000
## Benjamin Franklin Institute of Technology                                      0.0000
## College of the Holy Cross                                                      0.1394
## Stonehill College                                                              0.0881
## Wellesley College                                                              0.0628
## Wheaton College                                                                0.1278
## Albion College                                                                 0.0786
## Alma College                                                                   0.0709
## Hope College                                                                   0.0695
## Kalamazoo College                                                              0.0994
## Carleton College                                                               0.0657
## Gustavus Adolphus College                                                      0.0846
## Macalester College                                                             0.0816
## College of Saint Benedict                                                      0.1153
## St Olaf College                                                                0.0734
## Dunwoody College of Technology                                                 0.0000
## Central Methodist University-College of Liberal Arts and Sciences              0.0517
## Ranken Technical College                                                       0.0000
## Westminster College                                                            0.0517
## Carroll College                                                                0.0664
## Doane University                                                               0.0837
## Colby-Sawyer College                                                           0.0679
## Saint Anselm College                                                           0.0527
## Barnard College                                                                0.1045
## Phillips School of Nursing at Mount Sinai Beth Israel                          0.0000
## Hamilton College                                                               0.0440
## Hartwick College                                                               0.0511
## Helene Fuld College of Nursing                                                 0.0000
## Maria College of Albany                                                        0.0448
## Marymount Manhattan College                                                    0.0565
## Trocaire College                                                               0.0000
## Union College                                                                  0.0581
## Vassar College                                                                 0.0581
## Belmont Abbey College                                                          0.0325
## Davidson College                                                               0.0810
## Guilford College                                                               0.1078
## North Carolina Wesleyan College                                                0.1097
## Aultman College of Nursing and Health Sciences                                 0.0000
## Cincinnati College of Mortuary Science                                         0.0000
## Denison University                                                             0.0843
## Good Samaritan College of Nursing and Health Science                           0.0000
## Kenyon College                                                                 0.0642
## Mercy College of Ohio                                                          0.0000
## Ohio Wesleyan University                                                       0.0914
## Wilmington College                                                             0.0289
## The College of Wooster                                                         0.0794
## Linfield College-McMinnville Campus                                            0.0938
## Allegheny College                                                              0.1160
## Dickinson College                                                              0.0566
## Franklin and Marshall College                                                  0.0468
## Gettysburg College                                                             0.0745
## Haverford College                                                              0.1069
## Lafayette College                                                              0.0647
## Lycoming College                                                               0.1255
## Muhlenberg College                                                             0.0731
## Susquehanna University                                                         0.0870
## Swarthmore College                                                             0.0296
## Thiel College                                                                  0.0844
## Ursinus College                                                                0.0807
## Wofford College                                                                0.0926
## Presentation College                                                           0.0486
## Baptist Memorial College of Health Sciences                                    0.0000
## Maryville College                                                              0.0628
## McMurry University                                                             0.0861
## Southwestern University                                                        0.1012
## Averett University                                                             0.0539
## Bridgewater College                                                            0.0496
## Hampden-Sydney College                                                         0.0366
## Centra College of Nursing                                                      0.0000
## Sentara College of Health Sciences                                             0.0000
## Randolph-Macon College                                                         0.0875
## Bon Secours Memorial College of Nursing                                        0.0000
## Roanoke College                                                                0.0833
## Whitman College                                                                0.0771
## Beloit College                                                                 0.1145
## Ripon College                                                                  0.1132
## Johnson & Wales University-North Miami                                         0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences             0.0000
## Linfield College-School of Nursing                                             0.0000
## Pillar College                                                                 0.3883
## Flagler College-Tallahassee                                                    0.0000
## Johnson & Wales University-Charlotte                                           0.0000
## The King's College                                                             0.0000
## Whitworth University-Adult Degree Programs                                     0.0000
##                                                                    deg_per.security_law_enforcement
## Birmingham-Southern College                                                                  0.0000
## Huntingdon College                                                                           0.0522
## Arizona Christian University                                                                 0.0000
## Lyon College                                                                                 0.0000
## Ouachita Baptist University                                                                  0.0000
## Harvey Mudd College                                                                          0.0000
## Menlo College                                                                                0.0000
## Occidental College                                                                           0.0000
## Pacific Union College                                                                        0.0000
## Pitzer College                                                                               0.0000
## Pomona College                                                                               0.0000
## Thomas Aquinas College                                                                       0.0000
## Westmont College                                                                             0.0000
## Connecticut College                                                                          0.0000
## Goodwin College                                                                              0.0203
## Eckerd College                                                                               0.0000
## Florida College                                                                              0.0000
## Ringling College of Art and Design                                                           0.0000
## Agnes Scott College                                                                          0.0000
## Morehouse College                                                                            0.0000
## Oglethorpe University                                                                        0.0000
## Spelman College                                                                              0.0000
## Augustana College                                                                            0.0000
## Eureka College                                                                               0.0926
## Illinois Wesleyan University                                                                 0.0000
## Illinois College                                                                             0.0000
## Lakeview College of Nursing                                                                  0.0000
## Monmouth College                                                                             0.0000
## DePauw University                                                                            0.0000
## Hanover College                                                                              0.0000
## Holy Cross College                                                                           0.0000
## Mid-America College of Funeral Service                                                       0.0000
## Wabash College                                                                               0.0000
## Central College                                                                              0.0000
## Coe College                                                                                  0.0000
## Cornell College                                                                              0.0000
## Grinnell College                                                                             0.0000
## Iowa Wesleyan University                                                                     0.0698
## Luther College                                                                               0.0000
## Mercy College of Health Sciences                                                             0.0000
## St Luke's College                                                                            0.0000
## Wartburg College                                                                             0.0000
## Bethany College                                                                              0.0000
## Bethel College-North Newton                                                                  0.0000
## Hesston College                                                                              0.0000
## McPherson College                                                                            0.0000
## Sterling College                                                                             0.0517
## Centre College                                                                               0.0000
## Transylvania University                                                                      0.0000
## Bates College                                                                                0.0000
## Bowdoin College                                                                              0.0000
## Colby College                                                                                0.0000
## Washington College                                                                           0.0000
## Amherst College                                                                              0.0000
## Laboure College                                                                              0.0000
## Benjamin Franklin Institute of Technology                                                    0.0000
## College of the Holy Cross                                                                    0.0000
## Stonehill College                                                                            0.0000
## Wellesley College                                                                            0.0000
## Wheaton College                                                                              0.0000
## Albion College                                                                               0.0000
## Alma College                                                                                 0.0000
## Hope College                                                                                 0.0000
## Kalamazoo College                                                                            0.0000
## Carleton College                                                                             0.0000
## Gustavus Adolphus College                                                                    0.0000
## Macalester College                                                                           0.0000
## College of Saint Benedict                                                                    0.0000
## St Olaf College                                                                              0.0000
## Dunwoody College of Technology                                                               0.0000
## Central Methodist University-College of Liberal Arts and Sciences                            0.0733
## Ranken Technical College                                                                     0.0000
## Westminster College                                                                          0.0000
## Carroll College                                                                              0.0000
## Doane University                                                                             0.0000
## Colby-Sawyer College                                                                         0.0000
## Saint Anselm College                                                                         0.0000
## Barnard College                                                                              0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                        0.0000
## Hamilton College                                                                             0.0000
## Hartwick College                                                                             0.0036
## Helene Fuld College of Nursing                                                               0.0000
## Maria College of Albany                                                                      0.0000
## Marymount Manhattan College                                                                  0.0000
## Trocaire College                                                                             0.0000
## Union College                                                                                0.0000
## Vassar College                                                                               0.0000
## Belmont Abbey College                                                                        0.0552
## Davidson College                                                                             0.0000
## Guilford College                                                                             0.0632
## North Carolina Wesleyan College                                                              0.1413
## Aultman College of Nursing and Health Sciences                                               0.0000
## Cincinnati College of Mortuary Science                                                       0.0000
## Denison University                                                                           0.0000
## Good Samaritan College of Nursing and Health Science                                         0.0000
## Kenyon College                                                                               0.0000
## Mercy College of Ohio                                                                        0.0000
## Ohio Wesleyan University                                                                     0.0000
## Wilmington College                                                                           0.0397
## The College of Wooster                                                                       0.0000
## Linfield College-McMinnville Campus                                                          0.0000
## Allegheny College                                                                            0.0000
## Dickinson College                                                                            0.0000
## Franklin and Marshall College                                                                0.0000
## Gettysburg College                                                                           0.0000
## Haverford College                                                                            0.0000
## Lafayette College                                                                            0.0000
## Lycoming College                                                                             0.0000
## Muhlenberg College                                                                           0.0000
## Susquehanna University                                                                       0.0000
## Swarthmore College                                                                           0.0000
## Thiel College                                                                                0.0584
## Ursinus College                                                                              0.0000
## Wofford College                                                                              0.0000
## Presentation College                                                                         0.0417
## Baptist Memorial College of Health Sciences                                                  0.0000
## Maryville College                                                                            0.0000
## McMurry University                                                                           0.0000
## Southwestern University                                                                      0.0000
## Averett University                                                                           0.0719
## Bridgewater College                                                                          0.0000
## Hampden-Sydney College                                                                       0.0000
## Centra College of Nursing                                                                    0.0000
## Sentara College of Health Sciences                                                           0.0000
## Randolph-Macon College                                                                       0.0000
## Bon Secours Memorial College of Nursing                                                      0.0000
## Roanoke College                                                                              0.0241
## Whitman College                                                                              0.0000
## Beloit College                                                                               0.0000
## Ripon College                                                                                0.0000
## Johnson & Wales University-North Miami                                                       0.0533
## Southeast Missouri Hospital College of Nursing and Health Sciences                           0.0000
## Linfield College-School of Nursing                                                           0.0000
## Pillar College                                                                               0.0000
## Flagler College-Tallahassee                                                                  0.0000
## Johnson & Wales University-Charlotte                                                         0.0000
## The King's College                                                                           0.0000
## Whitworth University-Adult Degree Programs                                                   0.0000
##                                                                    deg_per.public_administration_social_service
## Birmingham-Southern College                                                                              0.0000
## Huntingdon College                                                                                       0.0000
## Arizona Christian University                                                                             0.0000
## Lyon College                                                                                             0.0000
## Ouachita Baptist University                                                                              0.0000
## Harvey Mudd College                                                                                      0.0000
## Menlo College                                                                                            0.0000
## Occidental College                                                                                       0.0000
## Pacific Union College                                                                                    0.0289
## Pitzer College                                                                                           0.0079
## Pomona College                                                                                           0.0430
## Thomas Aquinas College                                                                                   0.0000
## Westmont College                                                                                         0.0000
## Connecticut College                                                                                      0.0000
## Goodwin College                                                                                          0.0599
## Eckerd College                                                                                           0.0000
## Florida College                                                                                          0.0000
## Ringling College of Art and Design                                                                       0.0000
## Agnes Scott College                                                                                      0.0000
## Morehouse College                                                                                        0.0000
## Oglethorpe University                                                                                    0.0000
## Spelman College                                                                                          0.0022
## Augustana College                                                                                        0.0000
## Eureka College                                                                                           0.0000
## Illinois Wesleyan University                                                                             0.0000
## Illinois College                                                                                         0.0000
## Lakeview College of Nursing                                                                              0.0000
## Monmouth College                                                                                         0.0000
## DePauw University                                                                                        0.0000
## Hanover College                                                                                          0.0000
## Holy Cross College                                                                                       0.0000
## Mid-America College of Funeral Service                                                                   0.0000
## Wabash College                                                                                           0.0000
## Central College                                                                                          0.0000
## Coe College                                                                                              0.0000
## Cornell College                                                                                          0.0000
## Grinnell College                                                                                         0.0000
## Iowa Wesleyan University                                                                                 0.0233
## Luther College                                                                                           0.0274
## Mercy College of Health Sciences                                                                         0.0000
## St Luke's College                                                                                        0.0000
## Wartburg College                                                                                         0.0302
## Bethany College                                                                                          0.0000
## Bethel College-North Newton                                                                              0.0729
## Hesston College                                                                                          0.0000
## McPherson College                                                                                        0.0656
## Sterling College                                                                                         0.0000
## Centre College                                                                                           0.0000
## Transylvania University                                                                                  0.0000
## Bates College                                                                                            0.0000
## Bowdoin College                                                                                          0.0000
## Colby College                                                                                            0.0000
## Washington College                                                                                       0.0000
## Amherst College                                                                                          0.0000
## Laboure College                                                                                          0.0000
## Benjamin Franklin Institute of Technology                                                                0.0000
## College of the Holy Cross                                                                                0.0000
## Stonehill College                                                                                        0.0000
## Wellesley College                                                                                        0.0000
## Wheaton College                                                                                          0.0000
## Albion College                                                                                           0.0071
## Alma College                                                                                             0.0000
## Hope College                                                                                             0.0434
## Kalamazoo College                                                                                        0.0000
## Carleton College                                                                                         0.0000
## Gustavus Adolphus College                                                                                0.0000
## Macalester College                                                                                       0.0000
## College of Saint Benedict                                                                                0.0000
## St Olaf College                                                                                          0.0176
## Dunwoody College of Technology                                                                           0.0000
## Central Methodist University-College of Liberal Arts and Sciences                                        0.0000
## Ranken Technical College                                                                                 0.0000
## Westminster College                                                                                      0.0000
## Carroll College                                                                                          0.0000
## Doane University                                                                                         0.0000
## Colby-Sawyer College                                                                                     0.0000
## Saint Anselm College                                                                                     0.0084
## Barnard College                                                                                          0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                                    0.0000
## Hamilton College                                                                                         0.0189
## Hartwick College                                                                                         0.0000
## Helene Fuld College of Nursing                                                                           0.0000
## Maria College of Albany                                                                                  0.0000
## Marymount Manhattan College                                                                              0.0000
## Trocaire College                                                                                         0.0000
## Union College                                                                                            0.0000
## Vassar College                                                                                           0.0000
## Belmont Abbey College                                                                                    0.0000
## Davidson College                                                                                         0.0000
## Guilford College                                                                                         0.0223
## North Carolina Wesleyan College                                                                          0.0000
## Aultman College of Nursing and Health Sciences                                                           0.0000
## Cincinnati College of Mortuary Science                                                                   0.0000
## Denison University                                                                                       0.0000
## Good Samaritan College of Nursing and Health Science                                                     0.0000
## Kenyon College                                                                                           0.0000
## Mercy College of Ohio                                                                                    0.0000
## Ohio Wesleyan University                                                                                 0.0029
## Wilmington College                                                                                       0.0072
## The College of Wooster                                                                                   0.0000
## Linfield College-McMinnville Campus                                                                      0.0000
## Allegheny College                                                                                        0.0077
## Dickinson College                                                                                        0.0340
## Franklin and Marshall College                                                                            0.0000
## Gettysburg College                                                                                       0.0000
## Haverford College                                                                                        0.0000
## Lafayette College                                                                                        0.0000
## Lycoming College                                                                                         0.0000
## Muhlenberg College                                                                                       0.0000
## Susquehanna University                                                                                   0.0000
## Swarthmore College                                                                                       0.0000
## Thiel College                                                                                            0.0000
## Ursinus College                                                                                          0.0000
## Wofford College                                                                                          0.0000
## Presentation College                                                                                     0.0208
## Baptist Memorial College of Health Sciences                                                              0.0000
## Maryville College                                                                                        0.0000
## McMurry University                                                                                       0.0000
## Southwestern University                                                                                  0.0000
## Averett University                                                                                       0.0000
## Bridgewater College                                                                                      0.0000
## Hampden-Sydney College                                                                                   0.0000
## Centra College of Nursing                                                                                0.0000
## Sentara College of Health Sciences                                                                       0.0000
## Randolph-Macon College                                                                                   0.0000
## Bon Secours Memorial College of Nursing                                                                  0.0000
## Roanoke College                                                                                          0.0000
## Whitman College                                                                                          0.0000
## Beloit College                                                                                           0.0000
## Ripon College                                                                                            0.0000
## Johnson & Wales University-North Miami                                                                   0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                                       0.0000
## Linfield College-School of Nursing                                                                       0.0000
## Pillar College                                                                                           0.0000
## Flagler College-Tallahassee                                                                              0.0000
## Johnson & Wales University-Charlotte                                                                     0.0000
## The King's College                                                                                       0.0000
## Whitworth University-Adult Degree Programs                                                               0.0000
##                                                                    deg_per.social_science
## Birmingham-Southern College                                                        0.0674
## Huntingdon College                                                                 0.0130
## Arizona Christian University                                                       0.0898
## Lyon College                                                                       0.1156
## Ouachita Baptist University                                                        0.0273
## Harvey Mudd College                                                                0.0000
## Menlo College                                                                      0.0000
## Occidental College                                                                 0.3320
## Pacific Union College                                                              0.0105
## Pitzer College                                                                     0.2441
## Pomona College                                                                     0.2100
## Thomas Aquinas College                                                             0.0000
## Westmont College                                                                   0.0698
## Connecticut College                                                                0.2925
## Goodwin College                                                                    0.0000
## Eckerd College                                                                     0.0782
## Florida College                                                                    0.0000
## Ringling College of Art and Design                                                 0.0000
## Agnes Scott College                                                                0.1429
## Morehouse College                                                                  0.1683
## Oglethorpe University                                                              0.1273
## Spelman College                                                                    0.2309
## Augustana College                                                                  0.0695
## Eureka College                                                                     0.0247
## Illinois Wesleyan University                                                       0.0594
## Illinois College                                                                   0.1106
## Lakeview College of Nursing                                                        0.0000
## Monmouth College                                                                   0.0933
## DePauw University                                                                  0.2188
## Hanover College                                                                    0.1572
## Holy Cross College                                                                 0.0000
## Mid-America College of Funeral Service                                             0.0000
## Wabash College                                                                     0.2261
## Central College                                                                    0.1115
## Coe College                                                                        0.0764
## Cornell College                                                                    0.0955
## Grinnell College                                                                   0.2727
## Iowa Wesleyan University                                                           0.0000
## Luther College                                                                     0.0717
## Mercy College of Health Sciences                                                   0.0000
## St Luke's College                                                                  0.0000
## Wartburg College                                                                   0.0742
## Bethany College                                                                    0.1228
## Bethel College-North Newton                                                        0.0000
## Hesston College                                                                    0.0000
## McPherson College                                                                  0.0328
## Sterling College                                                                   0.0000
## Centre College                                                                     0.2394
## Transylvania University                                                            0.1232
## Bates College                                                                      0.2918
## Bowdoin College                                                                    0.3476
## Colby College                                                                      0.2810
## Washington College                                                                 0.1944
## Amherst College                                                                    0.2086
## Laboure College                                                                    0.0000
## Benjamin Franklin Institute of Technology                                          0.0000
## College of the Holy Cross                                                          0.3180
## Stonehill College                                                                  0.1358
## Wellesley College                                                                  0.2615
## Wheaton College                                                                    0.1619
## Albion College                                                                     0.1571
## Alma College                                                                       0.0845
## Hope College                                                                       0.0564
## Kalamazoo College                                                                  0.1346
## Carleton College                                                                   0.1869
## Gustavus Adolphus College                                                          0.1348
## Macalester College                                                                 0.2951
## College of Saint Benedict                                                          0.0696
## St Olaf College                                                                    0.1689
## Dunwoody College of Technology                                                     0.0000
## Central Methodist University-College of Liberal Arts and Sciences                  0.0086
## Ranken Technical College                                                           0.0000
## Westminster College                                                                0.1034
## Carroll College                                                                    0.0385
## Doane University                                                                   0.0661
## Colby-Sawyer College                                                               0.0179
## Saint Anselm College                                                               0.1519
## Barnard College                                                                    0.2857
## Phillips School of Nursing at Mount Sinai Beth Israel                              0.0000
## Hamilton College                                                                   0.3249
## Hartwick College                                                                   0.2482
## Helene Fuld College of Nursing                                                     0.0000
## Maria College of Albany                                                            0.0000
## Marymount Manhattan College                                                        0.0588
## Trocaire College                                                                   0.0000
## Union College                                                                      0.2645
## Vassar College                                                                     0.2667
## Belmont Abbey College                                                              0.0292
## Davidson College                                                                   0.3284
## Guilford College                                                                   0.0483
## North Carolina Wesleyan College                                                    0.0149
## Aultman College of Nursing and Health Sciences                                     0.0000
## Cincinnati College of Mortuary Science                                             0.0000
## Denison University                                                                 0.2682
## Good Samaritan College of Nursing and Health Science                               0.0000
## Kenyon College                                                                     0.2420
## Mercy College of Ohio                                                              0.0000
## Ohio Wesleyan University                                                           0.1150
## Wilmington College                                                                 0.0072
## The College of Wooster                                                             0.2290
## Linfield College-McMinnville Campus                                                0.1056
## Allegheny College                                                                  0.1701
## Dickinson College                                                                  0.2623
## Franklin and Marshall College                                                      0.2360
## Gettysburg College                                                                 0.2666
## Haverford College                                                                  0.2893
## Lafayette College                                                                  0.3344
## Lycoming College                                                                   0.1977
## Muhlenberg College                                                                 0.0901
## Susquehanna University                                                             0.0531
## Swarthmore College                                                                 0.2756
## Thiel College                                                                      0.0325
## Ursinus College                                                                    0.1797
## Wofford College                                                                    0.1227
## Presentation College                                                               0.0000
## Baptist Memorial College of Health Sciences                                        0.0000
## Maryville College                                                                  0.1304
## McMurry University                                                                 0.1060
## Southwestern University                                                            0.1135
## Averett University                                                                 0.0240
## Bridgewater College                                                                0.1149
## Hampden-Sydney College                                                             0.2805
## Centra College of Nursing                                                          0.0000
## Sentara College of Health Sciences                                                 0.0000
## Randolph-Macon College                                                             0.1594
## Bon Secours Memorial College of Nursing                                            0.0000
## Roanoke College                                                                    0.1294
## Whitman College                                                                    0.2473
## Beloit College                                                                     0.2595
## Ripon College                                                                      0.1258
## Johnson & Wales University-North Miami                                             0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                 0.0000
## Linfield College-School of Nursing                                                 0.0000
## Pillar College                                                                     0.0000
## Flagler College-Tallahassee                                                        0.0000
## Johnson & Wales University-Charlotte                                               0.0000
## The King's College                                                                 0.0000
## Whitworth University-Adult Degree Programs                                         0.0000
##                                                                    deg_per.construction
## Birmingham-Southern College                                                      0.0000
## Huntingdon College                                                               0.0000
## Arizona Christian University                                                     0.0000
## Lyon College                                                                     0.0000
## Ouachita Baptist University                                                      0.0000
## Harvey Mudd College                                                              0.0000
## Menlo College                                                                    0.0000
## Occidental College                                                               0.0000
## Pacific Union College                                                            0.0000
## Pitzer College                                                                   0.0000
## Pomona College                                                                   0.0000
## Thomas Aquinas College                                                           0.0000
## Westmont College                                                                 0.0000
## Connecticut College                                                              0.0000
## Goodwin College                                                                  0.0000
## Eckerd College                                                                   0.0000
## Florida College                                                                  0.0000
## Ringling College of Art and Design                                               0.0000
## Agnes Scott College                                                              0.0000
## Morehouse College                                                                0.0000
## Oglethorpe University                                                            0.0000
## Spelman College                                                                  0.0000
## Augustana College                                                                0.0000
## Eureka College                                                                   0.0000
## Illinois Wesleyan University                                                     0.0000
## Illinois College                                                                 0.0000
## Lakeview College of Nursing                                                      0.0000
## Monmouth College                                                                 0.0000
## DePauw University                                                                0.0000
## Hanover College                                                                  0.0000
## Holy Cross College                                                               0.0000
## Mid-America College of Funeral Service                                           0.0000
## Wabash College                                                                   0.0000
## Central College                                                                  0.0000
## Coe College                                                                      0.0000
## Cornell College                                                                  0.0000
## Grinnell College                                                                 0.0000
## Iowa Wesleyan University                                                         0.0000
## Luther College                                                                   0.0000
## Mercy College of Health Sciences                                                 0.0000
## St Luke's College                                                                0.0000
## Wartburg College                                                                 0.0000
## Bethany College                                                                  0.0000
## Bethel College-North Newton                                                      0.0000
## Hesston College                                                                  0.0000
## McPherson College                                                                0.0000
## Sterling College                                                                 0.0000
## Centre College                                                                   0.0000
## Transylvania University                                                          0.0000
## Bates College                                                                    0.0000
## Bowdoin College                                                                  0.0000
## Colby College                                                                    0.0000
## Washington College                                                               0.0000
## Amherst College                                                                  0.0000
## Laboure College                                                                  0.0000
## Benjamin Franklin Institute of Technology                                        0.1202
## College of the Holy Cross                                                        0.0000
## Stonehill College                                                                0.0000
## Wellesley College                                                                0.0000
## Wheaton College                                                                  0.0000
## Albion College                                                                   0.0000
## Alma College                                                                     0.0000
## Hope College                                                                     0.0000
## Kalamazoo College                                                                0.0000
## Carleton College                                                                 0.0000
## Gustavus Adolphus College                                                        0.0000
## Macalester College                                                               0.0000
## College of Saint Benedict                                                        0.0000
## St Olaf College                                                                  0.0000
## Dunwoody College of Technology                                                   0.1438
## Central Methodist University-College of Liberal Arts and Sciences                0.0000
## Ranken Technical College                                                         0.0607
## Westminster College                                                              0.0000
## Carroll College                                                                  0.0000
## Doane University                                                                 0.0000
## Colby-Sawyer College                                                             0.0000
## Saint Anselm College                                                             0.0000
## Barnard College                                                                  0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                            0.0000
## Hamilton College                                                                 0.0000
## Hartwick College                                                                 0.0000
## Helene Fuld College of Nursing                                                   0.0000
## Maria College of Albany                                                          0.0000
## Marymount Manhattan College                                                      0.0000
## Trocaire College                                                                 0.0000
## Union College                                                                    0.0000
## Vassar College                                                                   0.0000
## Belmont Abbey College                                                            0.0000
## Davidson College                                                                 0.0000
## Guilford College                                                                 0.0000
## North Carolina Wesleyan College                                                  0.0000
## Aultman College of Nursing and Health Sciences                                   0.0000
## Cincinnati College of Mortuary Science                                           0.0000
## Denison University                                                               0.0000
## Good Samaritan College of Nursing and Health Science                             0.0000
## Kenyon College                                                                   0.0000
## Mercy College of Ohio                                                            0.0000
## Ohio Wesleyan University                                                         0.0000
## Wilmington College                                                               0.0000
## The College of Wooster                                                           0.0000
## Linfield College-McMinnville Campus                                              0.0000
## Allegheny College                                                                0.0000
## Dickinson College                                                                0.0000
## Franklin and Marshall College                                                    0.0000
## Gettysburg College                                                               0.0000
## Haverford College                                                                0.0000
## Lafayette College                                                                0.0000
## Lycoming College                                                                 0.0000
## Muhlenberg College                                                               0.0000
## Susquehanna University                                                           0.0000
## Swarthmore College                                                               0.0000
## Thiel College                                                                    0.0000
## Ursinus College                                                                  0.0000
## Wofford College                                                                  0.0000
## Presentation College                                                             0.0000
## Baptist Memorial College of Health Sciences                                      0.0000
## Maryville College                                                                0.0000
## McMurry University                                                               0.0000
## Southwestern University                                                          0.0000
## Averett University                                                               0.0000
## Bridgewater College                                                              0.0000
## Hampden-Sydney College                                                           0.0000
## Centra College of Nursing                                                        0.0000
## Sentara College of Health Sciences                                               0.0000
## Randolph-Macon College                                                           0.0000
## Bon Secours Memorial College of Nursing                                          0.0000
## Roanoke College                                                                  0.0000
## Whitman College                                                                  0.0000
## Beloit College                                                                   0.0000
## Ripon College                                                                    0.0000
## Johnson & Wales University-North Miami                                           0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences               0.0000
## Linfield College-School of Nursing                                               0.0000
## Pillar College                                                                   0.0000
## Flagler College-Tallahassee                                                      0.0000
## Johnson & Wales University-Charlotte                                             0.0000
## The King's College                                                               0.0000
## Whitworth University-Adult Degree Programs                                       0.0000
##                                                                    deg_per.mechanic_repair_technology
## Birmingham-Southern College                                                                    0.0000
## Huntingdon College                                                                             0.0000
## Arizona Christian University                                                                   0.0000
## Lyon College                                                                                   0.0000
## Ouachita Baptist University                                                                    0.0000
## Harvey Mudd College                                                                            0.0000
## Menlo College                                                                                  0.0000
## Occidental College                                                                             0.0000
## Pacific Union College                                                                          0.0000
## Pitzer College                                                                                 0.0000
## Pomona College                                                                                 0.0000
## Thomas Aquinas College                                                                         0.0000
## Westmont College                                                                               0.0000
## Connecticut College                                                                            0.0000
## Goodwin College                                                                                0.0000
## Eckerd College                                                                                 0.0000
## Florida College                                                                                0.0000
## Ringling College of Art and Design                                                             0.0000
## Agnes Scott College                                                                            0.0000
## Morehouse College                                                                              0.0000
## Oglethorpe University                                                                          0.0000
## Spelman College                                                                                0.0000
## Augustana College                                                                              0.0000
## Eureka College                                                                                 0.0000
## Illinois Wesleyan University                                                                   0.0000
## Illinois College                                                                               0.0000
## Lakeview College of Nursing                                                                    0.0000
## Monmouth College                                                                               0.0000
## DePauw University                                                                              0.0000
## Hanover College                                                                                0.0000
## Holy Cross College                                                                             0.0000
## Mid-America College of Funeral Service                                                         0.0000
## Wabash College                                                                                 0.0000
## Central College                                                                                0.0000
## Coe College                                                                                    0.0000
## Cornell College                                                                                0.0000
## Grinnell College                                                                               0.0000
## Iowa Wesleyan University                                                                       0.0000
## Luther College                                                                                 0.0000
## Mercy College of Health Sciences                                                               0.0000
## St Luke's College                                                                              0.0000
## Wartburg College                                                                               0.0000
## Bethany College                                                                                0.0000
## Bethel College-North Newton                                                                    0.0000
## Hesston College                                                                                0.0000
## McPherson College                                                                              0.0000
## Sterling College                                                                               0.0000
## Centre College                                                                                 0.0000
## Transylvania University                                                                        0.0000
## Bates College                                                                                  0.0000
## Bowdoin College                                                                                0.0000
## Colby College                                                                                  0.0000
## Washington College                                                                             0.0000
## Amherst College                                                                                0.0000
## Laboure College                                                                                0.0000
## Benjamin Franklin Institute of Technology                                                      0.3989
## College of the Holy Cross                                                                      0.0000
## Stonehill College                                                                              0.0000
## Wellesley College                                                                              0.0000
## Wheaton College                                                                                0.0000
## Albion College                                                                                 0.0000
## Alma College                                                                                   0.0000
## Hope College                                                                                   0.0000
## Kalamazoo College                                                                              0.0000
## Carleton College                                                                               0.0000
## Gustavus Adolphus College                                                                      0.0000
## Macalester College                                                                             0.0000
## College of Saint Benedict                                                                      0.0000
## St Olaf College                                                                                0.0000
## Dunwoody College of Technology                                                                 0.1236
## Central Methodist University-College of Liberal Arts and Sciences                              0.0000
## Ranken Technical College                                                                       0.3714
## Westminster College                                                                            0.0000
## Carroll College                                                                                0.0000
## Doane University                                                                               0.0000
## Colby-Sawyer College                                                                           0.0000
## Saint Anselm College                                                                           0.0000
## Barnard College                                                                                0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                          0.0000
## Hamilton College                                                                               0.0000
## Hartwick College                                                                               0.0000
## Helene Fuld College of Nursing                                                                 0.0000
## Maria College of Albany                                                                        0.0000
## Marymount Manhattan College                                                                    0.0000
## Trocaire College                                                                               0.0000
## Union College                                                                                  0.0000
## Vassar College                                                                                 0.0000
## Belmont Abbey College                                                                          0.0000
## Davidson College                                                                               0.0000
## Guilford College                                                                               0.0000
## North Carolina Wesleyan College                                                                0.0000
## Aultman College of Nursing and Health Sciences                                                 0.0000
## Cincinnati College of Mortuary Science                                                         0.0000
## Denison University                                                                             0.0000
## Good Samaritan College of Nursing and Health Science                                           0.0000
## Kenyon College                                                                                 0.0000
## Mercy College of Ohio                                                                          0.0000
## Ohio Wesleyan University                                                                       0.0000
## Wilmington College                                                                             0.0000
## The College of Wooster                                                                         0.0000
## Linfield College-McMinnville Campus                                                            0.0000
## Allegheny College                                                                              0.0000
## Dickinson College                                                                              0.0000
## Franklin and Marshall College                                                                  0.0000
## Gettysburg College                                                                             0.0000
## Haverford College                                                                              0.0000
## Lafayette College                                                                              0.0000
## Lycoming College                                                                               0.0000
## Muhlenberg College                                                                             0.0000
## Susquehanna University                                                                         0.0000
## Swarthmore College                                                                             0.0000
## Thiel College                                                                                  0.0000
## Ursinus College                                                                                0.0000
## Wofford College                                                                                0.0000
## Presentation College                                                                           0.0000
## Baptist Memorial College of Health Sciences                                                    0.0000
## Maryville College                                                                              0.0000
## McMurry University                                                                             0.0000
## Southwestern University                                                                        0.0000
## Averett University                                                                             0.0000
## Bridgewater College                                                                            0.0000
## Hampden-Sydney College                                                                         0.0000
## Centra College of Nursing                                                                      0.0000
## Sentara College of Health Sciences                                                             0.0000
## Randolph-Macon College                                                                         0.0000
## Bon Secours Memorial College of Nursing                                                        0.0000
## Roanoke College                                                                                0.0000
## Whitman College                                                                                0.0000
## Beloit College                                                                                 0.0000
## Ripon College                                                                                  0.0000
## Johnson & Wales University-North Miami                                                         0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                             0.0000
## Linfield College-School of Nursing                                                             0.0000
## Pillar College                                                                                 0.0000
## Flagler College-Tallahassee                                                                    0.0000
## Johnson & Wales University-Charlotte                                                           0.0000
## The King's College                                                                             0.0000
## Whitworth University-Adult Degree Programs                                                     0.0000
##                                                                    deg_per.precision_production
## Birmingham-Southern College                                                              0.0000
## Huntingdon College                                                                       0.0000
## Arizona Christian University                                                             0.0000
## Lyon College                                                                             0.0000
## Ouachita Baptist University                                                              0.0000
## Harvey Mudd College                                                                      0.0000
## Menlo College                                                                            0.0000
## Occidental College                                                                       0.0000
## Pacific Union College                                                                    0.0000
## Pitzer College                                                                           0.0000
## Pomona College                                                                           0.0000
## Thomas Aquinas College                                                                   0.0000
## Westmont College                                                                         0.0000
## Connecticut College                                                                      0.0000
## Goodwin College                                                                          0.0000
## Eckerd College                                                                           0.0000
## Florida College                                                                          0.0000
## Ringling College of Art and Design                                                       0.0000
## Agnes Scott College                                                                      0.0000
## Morehouse College                                                                        0.0000
## Oglethorpe University                                                                    0.0000
## Spelman College                                                                          0.0000
## Augustana College                                                                        0.0000
## Eureka College                                                                           0.0000
## Illinois Wesleyan University                                                             0.0000
## Illinois College                                                                         0.0000
## Lakeview College of Nursing                                                              0.0000
## Monmouth College                                                                         0.0000
## DePauw University                                                                        0.0000
## Hanover College                                                                          0.0000
## Holy Cross College                                                                       0.0000
## Mid-America College of Funeral Service                                                   0.0000
## Wabash College                                                                           0.0000
## Central College                                                                          0.0000
## Coe College                                                                              0.0000
## Cornell College                                                                          0.0000
## Grinnell College                                                                         0.0000
## Iowa Wesleyan University                                                                 0.0000
## Luther College                                                                           0.0000
## Mercy College of Health Sciences                                                         0.0000
## St Luke's College                                                                        0.0000
## Wartburg College                                                                         0.0000
## Bethany College                                                                          0.0000
## Bethel College-North Newton                                                              0.0000
## Hesston College                                                                          0.0000
## McPherson College                                                                        0.0000
## Sterling College                                                                         0.0000
## Centre College                                                                           0.0000
## Transylvania University                                                                  0.0000
## Bates College                                                                            0.0000
## Bowdoin College                                                                          0.0000
## Colby College                                                                            0.0000
## Washington College                                                                       0.0000
## Amherst College                                                                          0.0000
## Laboure College                                                                          0.0000
## Benjamin Franklin Institute of Technology                                                0.0000
## College of the Holy Cross                                                                0.0000
## Stonehill College                                                                        0.0000
## Wellesley College                                                                        0.0000
## Wheaton College                                                                          0.0000
## Albion College                                                                           0.0000
## Alma College                                                                             0.0000
## Hope College                                                                             0.0000
## Kalamazoo College                                                                        0.0000
## Carleton College                                                                         0.0000
## Gustavus Adolphus College                                                                0.0000
## Macalester College                                                                       0.0000
## College of Saint Benedict                                                                0.0000
## St Olaf College                                                                          0.0000
## Dunwoody College of Technology                                                           0.1258
## Central Methodist University-College of Liberal Arts and Sciences                        0.0000
## Ranken Technical College                                                                 0.1069
## Westminster College                                                                      0.0000
## Carroll College                                                                          0.0000
## Doane University                                                                         0.0000
## Colby-Sawyer College                                                                     0.0000
## Saint Anselm College                                                                     0.0000
## Barnard College                                                                          0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                    0.0000
## Hamilton College                                                                         0.0000
## Hartwick College                                                                         0.0000
## Helene Fuld College of Nursing                                                           0.0000
## Maria College of Albany                                                                  0.0000
## Marymount Manhattan College                                                              0.0000
## Trocaire College                                                                         0.0000
## Union College                                                                            0.0000
## Vassar College                                                                           0.0000
## Belmont Abbey College                                                                    0.0000
## Davidson College                                                                         0.0000
## Guilford College                                                                         0.0000
## North Carolina Wesleyan College                                                          0.0000
## Aultman College of Nursing and Health Sciences                                           0.0000
## Cincinnati College of Mortuary Science                                                   0.0000
## Denison University                                                                       0.0000
## Good Samaritan College of Nursing and Health Science                                     0.0000
## Kenyon College                                                                           0.0000
## Mercy College of Ohio                                                                    0.0000
## Ohio Wesleyan University                                                                 0.0000
## Wilmington College                                                                       0.0000
## The College of Wooster                                                                   0.0000
## Linfield College-McMinnville Campus                                                      0.0000
## Allegheny College                                                                        0.0000
## Dickinson College                                                                        0.0000
## Franklin and Marshall College                                                            0.0000
## Gettysburg College                                                                       0.0000
## Haverford College                                                                        0.0000
## Lafayette College                                                                        0.0000
## Lycoming College                                                                         0.0000
## Muhlenberg College                                                                       0.0000
## Susquehanna University                                                                   0.0000
## Swarthmore College                                                                       0.0000
## Thiel College                                                                            0.0000
## Ursinus College                                                                          0.0000
## Wofford College                                                                          0.0000
## Presentation College                                                                     0.0000
## Baptist Memorial College of Health Sciences                                              0.0000
## Maryville College                                                                        0.0000
## McMurry University                                                                       0.0000
## Southwestern University                                                                  0.0000
## Averett University                                                                       0.0000
## Bridgewater College                                                                      0.0000
## Hampden-Sydney College                                                                   0.0000
## Centra College of Nursing                                                                0.0000
## Sentara College of Health Sciences                                                       0.0000
## Randolph-Macon College                                                                   0.0000
## Bon Secours Memorial College of Nursing                                                  0.0000
## Roanoke College                                                                          0.0000
## Whitman College                                                                          0.0000
## Beloit College                                                                           0.0000
## Ripon College                                                                            0.0000
## Johnson & Wales University-North Miami                                                   0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                       0.0000
## Linfield College-School of Nursing                                                       0.0000
## Pillar College                                                                           0.0000
## Flagler College-Tallahassee                                                              0.0000
## Johnson & Wales University-Charlotte                                                     0.0000
## The King's College                                                                       0.0000
## Whitworth University-Adult Degree Programs                                               0.0000
##                                                                    deg_per.transportation
## Birmingham-Southern College                                                        0.0000
## Huntingdon College                                                                 0.0000
## Arizona Christian University                                                       0.0000
## Lyon College                                                                       0.0000
## Ouachita Baptist University                                                        0.0000
## Harvey Mudd College                                                                0.0000
## Menlo College                                                                      0.0000
## Occidental College                                                                 0.0000
## Pacific Union College                                                              0.0026
## Pitzer College                                                                     0.0000
## Pomona College                                                                     0.0000
## Thomas Aquinas College                                                             0.0000
## Westmont College                                                                   0.0000
## Connecticut College                                                                0.0000
## Goodwin College                                                                    0.0000
## Eckerd College                                                                     0.0000
## Florida College                                                                    0.0000
## Ringling College of Art and Design                                                 0.0000
## Agnes Scott College                                                                0.0000
## Morehouse College                                                                  0.0000
## Oglethorpe University                                                              0.0000
## Spelman College                                                                    0.0000
## Augustana College                                                                  0.0000
## Eureka College                                                                     0.0000
## Illinois Wesleyan University                                                       0.0000
## Illinois College                                                                   0.0000
## Lakeview College of Nursing                                                        0.0000
## Monmouth College                                                                   0.0000
## DePauw University                                                                  0.0000
## Hanover College                                                                    0.0000
## Holy Cross College                                                                 0.0000
## Mid-America College of Funeral Service                                             0.0000
## Wabash College                                                                     0.0000
## Central College                                                                    0.0000
## Coe College                                                                        0.0000
## Cornell College                                                                    0.0000
## Grinnell College                                                                   0.0000
## Iowa Wesleyan University                                                           0.0000
## Luther College                                                                     0.0000
## Mercy College of Health Sciences                                                   0.0000
## St Luke's College                                                                  0.0000
## Wartburg College                                                                   0.0000
## Bethany College                                                                    0.0000
## Bethel College-North Newton                                                        0.0000
## Hesston College                                                                    0.0902
## McPherson College                                                                  0.0000
## Sterling College                                                                   0.0000
## Centre College                                                                     0.0000
## Transylvania University                                                            0.0000
## Bates College                                                                      0.0000
## Bowdoin College                                                                    0.0000
## Colby College                                                                      0.0000
## Washington College                                                                 0.0000
## Amherst College                                                                    0.0000
## Laboure College                                                                    0.0000
## Benjamin Franklin Institute of Technology                                          0.0000
## College of the Holy Cross                                                          0.0000
## Stonehill College                                                                  0.0000
## Wellesley College                                                                  0.0000
## Wheaton College                                                                    0.0000
## Albion College                                                                     0.0000
## Alma College                                                                       0.0000
## Hope College                                                                       0.0000
## Kalamazoo College                                                                  0.0000
## Carleton College                                                                   0.0000
## Gustavus Adolphus College                                                          0.0000
## Macalester College                                                                 0.0000
## College of Saint Benedict                                                          0.0000
## St Olaf College                                                                    0.0000
## Dunwoody College of Technology                                                     0.0000
## Central Methodist University-College of Liberal Arts and Sciences                  0.0000
## Ranken Technical College                                                           0.0000
## Westminster College                                                                0.0000
## Carroll College                                                                    0.0000
## Doane University                                                                   0.0000
## Colby-Sawyer College                                                               0.0000
## Saint Anselm College                                                               0.0000
## Barnard College                                                                    0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                              0.0000
## Hamilton College                                                                   0.0000
## Hartwick College                                                                   0.0000
## Helene Fuld College of Nursing                                                     0.0000
## Maria College of Albany                                                            0.0000
## Marymount Manhattan College                                                        0.0000
## Trocaire College                                                                   0.0000
## Union College                                                                      0.0000
## Vassar College                                                                     0.0000
## Belmont Abbey College                                                              0.0000
## Davidson College                                                                   0.0000
## Guilford College                                                                   0.0000
## North Carolina Wesleyan College                                                    0.0000
## Aultman College of Nursing and Health Sciences                                     0.0000
## Cincinnati College of Mortuary Science                                             0.0000
## Denison University                                                                 0.0000
## Good Samaritan College of Nursing and Health Science                               0.0000
## Kenyon College                                                                     0.0000
## Mercy College of Ohio                                                              0.0000
## Ohio Wesleyan University                                                           0.0000
## Wilmington College                                                                 0.0000
## The College of Wooster                                                             0.0000
## Linfield College-McMinnville Campus                                                0.0000
## Allegheny College                                                                  0.0000
## Dickinson College                                                                  0.0000
## Franklin and Marshall College                                                      0.0000
## Gettysburg College                                                                 0.0000
## Haverford College                                                                  0.0000
## Lafayette College                                                                  0.0000
## Lycoming College                                                                   0.0000
## Muhlenberg College                                                                 0.0000
## Susquehanna University                                                             0.0000
## Swarthmore College                                                                 0.0000
## Thiel College                                                                      0.0000
## Ursinus College                                                                    0.0000
## Wofford College                                                                    0.0000
## Presentation College                                                               0.0000
## Baptist Memorial College of Health Sciences                                        0.0000
## Maryville College                                                                  0.0000
## McMurry University                                                                 0.0000
## Southwestern University                                                            0.0000
## Averett University                                                                 0.0359
## Bridgewater College                                                                0.0000
## Hampden-Sydney College                                                             0.0000
## Centra College of Nursing                                                          0.0000
## Sentara College of Health Sciences                                                 0.0000
## Randolph-Macon College                                                             0.0000
## Bon Secours Memorial College of Nursing                                            0.0000
## Roanoke College                                                                    0.0000
## Whitman College                                                                    0.0000
## Beloit College                                                                     0.0000
## Ripon College                                                                      0.0000
## Johnson & Wales University-North Miami                                             0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                 0.0000
## Linfield College-School of Nursing                                                 0.0000
## Pillar College                                                                     0.0000
## Flagler College-Tallahassee                                                        0.0000
## Johnson & Wales University-Charlotte                                               0.0000
## The King's College                                                                 0.0000
## Whitworth University-Adult Degree Programs                                         0.0000
##                                                                    deg_per.visual_performing
## Birmingham-Southern College                                                           0.1099
## Huntingdon College                                                                    0.0043
## Arizona Christian University                                                          0.0000
## Lyon College                                                                          0.0476
## Ouachita Baptist University                                                           0.0879
## Harvey Mudd College                                                                   0.0000
## Menlo College                                                                         0.0000
## Occidental College                                                                    0.0982
## Pacific Union College                                                                 0.0526
## Pitzer College                                                                        0.0630
## Pomona College                                                                        0.0239
## Thomas Aquinas College                                                                0.0000
## Westmont College                                                                      0.0610
## Connecticut College                                                                   0.1061
## Goodwin College                                                                       0.0000
## Eckerd College                                                                        0.0288
## Florida College                                                                       0.0063
## Ringling College of Art and Design                                                    0.7091
## Agnes Scott College                                                                   0.0635
## Morehouse College                                                                     0.0779
## Oglethorpe University                                                                 0.0864
## Spelman College                                                                       0.0426
## Augustana College                                                                     0.0420
## Eureka College                                                                        0.0617
## Illinois Wesleyan University                                                          0.0941
## Illinois College                                                                      0.0529
## Lakeview College of Nursing                                                           0.0000
## Monmouth College                                                                      0.0485
## DePauw University                                                                     0.0896
## Hanover College                                                                       0.0306
## Holy Cross College                                                                    0.0137
## Mid-America College of Funeral Service                                                0.0000
## Wabash College                                                                        0.0503
## Central College                                                                       0.0478
## Coe College                                                                           0.0691
## Cornell College                                                                       0.0955
## Grinnell College                                                                      0.0364
## Iowa Wesleyan University                                                              0.0233
## Luther College                                                                        0.1266
## Mercy College of Health Sciences                                                      0.0000
## St Luke's College                                                                     0.0000
## Wartburg College                                                                      0.0412
## Bethany College                                                                       0.1053
## Bethel College-North Newton                                                           0.0417
## Hesston College                                                                       0.0000
## McPherson College                                                                     0.0328
## Sterling College                                                                      0.0948
## Centre College                                                                        0.0424
## Transylvania University                                                               0.0521
## Bates College                                                                         0.0507
## Bowdoin College                                                                       0.0593
## Colby College                                                                         0.0372
## Washington College                                                                    0.0533
## Amherst College                                                                       0.0559
## Laboure College                                                                       0.0000
## Benjamin Franklin Institute of Technology                                             0.0000
## College of the Holy Cross                                                             0.0271
## Stonehill College                                                                     0.0275
## Wellesley College                                                                     0.0560
## Wheaton College                                                                       0.1591
## Albion College                                                                        0.0607
## Alma College                                                                          0.0338
## Hope College                                                                          0.0232
## Kalamazoo College                                                                     0.0641
## Carleton College                                                                      0.0739
## Gustavus Adolphus College                                                             0.0486
## Macalester College                                                                    0.0427
## College of Saint Benedict                                                             0.0239
## St Olaf College                                                                       0.1145
## Dunwoody College of Technology                                                        0.0494
## Central Methodist University-College of Liberal Arts and Sciences                     0.0172
## Ranken Technical College                                                              0.0000
## Westminster College                                                                   0.0000
## Carroll College                                                                       0.0035
## Doane University                                                                      0.0705
## Colby-Sawyer College                                                                  0.0214
## Saint Anselm College                                                                  0.0105
## Barnard College                                                                       0.0845
## Phillips School of Nursing at Mount Sinai Beth Israel                                 0.0000
## Hamilton College                                                                      0.0692
## Hartwick College                                                                      0.0401
## Helene Fuld College of Nursing                                                        0.0000
## Maria College of Albany                                                               0.0000
## Marymount Manhattan College                                                           0.5812
## Trocaire College                                                                      0.0000
## Union College                                                                         0.0180
## Vassar College                                                                        0.1299
## Belmont Abbey College                                                                 0.0000
## Davidson College                                                                      0.0384
## Guilford College                                                                      0.0669
## North Carolina Wesleyan College                                                       0.0019
## Aultman College of Nursing and Health Sciences                                        0.0000
## Cincinnati College of Mortuary Science                                                0.0000
## Denison University                                                                    0.0421
## Good Samaritan College of Nursing and Health Science                                  0.0000
## Kenyon College                                                                        0.1333
## Mercy College of Ohio                                                                 0.0000
## Ohio Wesleyan University                                                              0.0678
## Wilmington College                                                                    0.0108
## The College of Wooster                                                                0.0514
## Linfield College-McMinnville Campus                                                   0.0469
## Allegheny College                                                                     0.0464
## Dickinson College                                                                     0.0358
## Franklin and Marshall College                                                         0.0288
## Gettysburg College                                                                    0.0530
## Haverford College                                                                     0.0157
## Lafayette College                                                                     0.0315
## Lycoming College                                                                      0.0875
## Muhlenberg College                                                                    0.1684
## Susquehanna University                                                                0.0679
## Swarthmore College                                                                    0.0387
## Thiel College                                                                         0.0065
## Ursinus College                                                                       0.0547
## Wofford College                                                                       0.0231
## Presentation College                                                                  0.0000
## Baptist Memorial College of Health Sciences                                           0.0000
## Maryville College                                                                     0.0821
## McMurry University                                                                    0.0861
## Southwestern University                                                               0.0491
## Averett University                                                                    0.0240
## Bridgewater College                                                                   0.0496
## Hampden-Sydney College                                                                0.0122
## Centra College of Nursing                                                             0.0000
## Sentara College of Health Sciences                                                    0.0000
## Randolph-Macon College                                                                0.0438
## Bon Secours Memorial College of Nursing                                               0.0000
## Roanoke College                                                                       0.0395
## Whitman College                                                                       0.1117
## Beloit College                                                                        0.0420
## Ripon College                                                                         0.0503
## Johnson & Wales University-North Miami                                                0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences                    0.0000
## Linfield College-School of Nursing                                                    0.0000
## Pillar College                                                                        0.0000
## Flagler College-Tallahassee                                                           0.0000
## Johnson & Wales University-Charlotte                                                  0.0000
## The King's College                                                                    0.0000
## Whitworth University-Adult Degree Programs                                            0.0000
##                                                                    deg_per.health
## Birmingham-Southern College                                                0.0000
## Huntingdon College                                                         0.0174
## Arizona Christian University                                               0.0000
## Lyon College                                                               0.0000
## Ouachita Baptist University                                                0.0576
## Harvey Mudd College                                                        0.0000
## Menlo College                                                              0.0000
## Occidental College                                                         0.0000
## Pacific Union College                                                      0.4842
## Pitzer College                                                             0.0039
## Pomona College                                                             0.0000
## Thomas Aquinas College                                                     0.0000
## Westmont College                                                           0.0000
## Connecticut College                                                        0.0000
## Goodwin College                                                            0.7537
## Eckerd College                                                             0.0000
## Florida College                                                            0.0000
## Ringling College of Art and Design                                         0.0000
## Agnes Scott College                                                        0.0688
## Morehouse College                                                          0.0000
## Oglethorpe University                                                      0.0000
## Spelman College                                                            0.0045
## Augustana College                                                          0.1099
## Eureka College                                                             0.0000
## Illinois Wesleyan University                                               0.1040
## Illinois College                                                           0.0288
## Lakeview College of Nursing                                                1.0000
## Monmouth College                                                           0.0000
## DePauw University                                                          0.0083
## Hanover College                                                            0.0000
## Holy Cross College                                                         0.0000
## Mid-America College of Funeral Service                                     0.0000
## Wabash College                                                             0.0000
## Central College                                                            0.0510
## Coe College                                                                0.0945
## Cornell College                                                            0.0000
## Grinnell College                                                           0.0000
## Iowa Wesleyan University                                                   0.1512
## Luther College                                                             0.1224
## Mercy College of Health Sciences                                           1.0000
## St Luke's College                                                          1.0000
## Wartburg College                                                           0.0220
## Bethany College                                                            0.0175
## Bethel College-North Newton                                                0.2188
## Hesston College                                                            0.3985
## McPherson College                                                          0.0164
## Sterling College                                                           0.1121
## Centre College                                                             0.0000
## Transylvania University                                                    0.0000
## Bates College                                                              0.0000
## Bowdoin College                                                            0.0000
## Colby College                                                              0.0000
## Washington College                                                         0.0000
## Amherst College                                                            0.0000
## Laboure College                                                            1.0000
## Benjamin Franklin Institute of Technology                                  0.1202
## College of the Holy Cross                                                  0.0000
## Stonehill College                                                          0.0385
## Wellesley College                                                          0.0000
## Wheaton College                                                            0.0000
## Albion College                                                             0.0143
## Alma College                                                               0.2196
## Hope College                                                               0.0579
## Kalamazoo College                                                          0.0000
## Carleton College                                                           0.0000
## Gustavus Adolphus College                                                  0.0486
## Macalester College                                                         0.0000
## College of Saint Benedict                                                  0.0895
## St Olaf College                                                            0.0264
## Dunwoody College of Technology                                             0.0382
## Central Methodist University-College of Liberal Arts and Sciences          0.1724
## Ranken Technical College                                                   0.0000
## Westminster College                                                        0.0115
## Carroll College                                                            0.3112
## Doane University                                                           0.0044
## Colby-Sawyer College                                                       0.2357
## Saint Anselm College                                                       0.2194
## Barnard College                                                            0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                      1.0000
## Hamilton College                                                           0.0000
## Hartwick College                                                           0.1788
## Helene Fuld College of Nursing                                             1.0000
## Maria College of Albany                                                    0.9193
## Marymount Manhattan College                                                0.0212
## Trocaire College                                                           0.9682
## Union College                                                              0.0000
## Vassar College                                                             0.0000
## Belmont Abbey College                                                      0.0000
## Davidson College                                                           0.0000
## Guilford College                                                           0.0112
## North Carolina Wesleyan College                                            0.0037
## Aultman College of Nursing and Health Sciences                             1.0000
## Cincinnati College of Mortuary Science                                     0.0000
## Denison University                                                         0.0000
## Good Samaritan College of Nursing and Health Science                       1.0000
## Kenyon College                                                             0.0000
## Mercy College of Ohio                                                      0.9694
## Ohio Wesleyan University                                                   0.0206
## Wilmington College                                                         0.0325
## The College of Wooster                                                     0.0257
## Linfield College-McMinnville Campus                                        0.0264
## Allegheny College                                                          0.0412
## Dickinson College                                                          0.0000
## Franklin and Marshall College                                              0.0432
## Gettysburg College                                                         0.0000
## Haverford College                                                          0.0000
## Lafayette College                                                          0.0000
## Lycoming College                                                           0.0000
## Muhlenberg College                                                         0.0187
## Susquehanna University                                                     0.0000
## Swarthmore College                                                         0.0000
## Thiel College                                                              0.0195
## Ursinus College                                                            0.0000
## Wofford College                                                            0.0000
## Presentation College                                                       0.5556
## Baptist Memorial College of Health Sciences                                0.9352
## Maryville College                                                          0.0000
## McMurry University                                                         0.0596
## Southwestern University                                                    0.0000
## Averett University                                                         0.1856
## Bridgewater College                                                        0.0209
## Hampden-Sydney College                                                     0.0000
## Centra College of Nursing                                                  1.0000
## Sentara College of Health Sciences                                         1.0000
## Randolph-Macon College                                                     0.0000
## Bon Secours Memorial College of Nursing                                    1.0000
## Roanoke College                                                            0.0219
## Whitman College                                                            0.0000
## Beloit College                                                             0.0000
## Ripon College                                                              0.0063
## Johnson & Wales University-North Miami                                     0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences         1.0000
## Linfield College-School of Nursing                                         1.0000
## Pillar College                                                             0.0000
## Flagler College-Tallahassee                                                0.0000
## Johnson & Wales University-Charlotte                                       0.0000
## The King's College                                                         0.0000
## Whitworth University-Adult Degree Programs                                 0.0000
##                                                                    deg_per.business_marketing
## Birmingham-Southern College                                                            0.1986
## Huntingdon College                                                                     0.4522
## Arizona Christian University                                                           0.3353
## Lyon College                                                                           0.1701
## Ouachita Baptist University                                                            0.2394
## Harvey Mudd College                                                                    0.0000
## Menlo College                                                                          0.8878
## Occidental College                                                                     0.0000
## Pacific Union College                                                                  0.0947
## Pitzer College                                                                         0.0866
## Pomona College                                                                         0.0000
## Thomas Aquinas College                                                                 0.0000
## Westmont College                                                                       0.1395
## Connecticut College                                                                    0.0000
## Goodwin College                                                                        0.0520
## Eckerd College                                                                         0.1770
## Florida College                                                                        0.1646
## Ringling College of Art and Design                                                     0.0000
## Agnes Scott College                                                                    0.0899
## Morehouse College                                                                      0.2789
## Oglethorpe University                                                                  0.2545
## Spelman College                                                                        0.0000
## Augustana College                                                                      0.2052
## Eureka College                                                                         0.2407
## Illinois Wesleyan University                                                           0.2698
## Illinois College                                                                       0.1779
## Lakeview College of Nursing                                                            0.0000
## Monmouth College                                                                       0.2313
## DePauw University                                                                      0.0021
## Hanover College                                                                        0.0000
## Holy Cross College                                                                     0.2534
## Mid-America College of Funeral Service                                                 0.0000
## Wabash College                                                                         0.0000
## Central College                                                                        0.1465
## Coe College                                                                            0.1491
## Cornell College                                                                        0.0818
## Grinnell College                                                                       0.0000
## Iowa Wesleyan University                                                               0.3023
## Luther College                                                                         0.1013
## Mercy College of Health Sciences                                                       0.0000
## St Luke's College                                                                      0.0000
## Wartburg College                                                                       0.1841
## Bethany College                                                                        0.2105
## Bethel College-North Newton                                                            0.2083
## Hesston College                                                                        0.0000
## McPherson College                                                                      0.1885
## Sterling College                                                                       0.1552
## Centre College                                                                         0.0000
## Transylvania University                                                                0.2085
## Bates College                                                                          0.0000
## Bowdoin College                                                                        0.0000
## Colby College                                                                          0.0000
## Washington College                                                                     0.2006
## Amherst College                                                                        0.0000
## Laboure College                                                                        0.0000
## Benjamin Franklin Institute of Technology                                              0.0874
## College of the Holy Cross                                                              0.0365
## Stonehill College                                                                      0.2771
## Wellesley College                                                                      0.0000
## Wheaton College                                                                        0.1563
## Albion College                                                                         0.1536
## Alma College                                                                           0.1824
## Hope College                                                                           0.1867
## Kalamazoo College                                                                      0.1346
## Carleton College                                                                       0.0000
## Gustavus Adolphus College                                                              0.1066
## Macalester College                                                                     0.0000
## College of Saint Benedict                                                              0.1252
## St Olaf College                                                                        0.0000
## Dunwoody College of Technology                                                         0.0562
## Central Methodist University-College of Liberal Arts and Sciences                      0.1336
## Ranken Technical College                                                               0.0361
## Westminster College                                                                    0.2644
## Carroll College                                                                        0.1119
## Doane University                                                                       0.1013
## Colby-Sawyer College                                                                   0.1286
## Saint Anselm College                                                                   0.2194
## Barnard College                                                                        0.0000
## Phillips School of Nursing at Mount Sinai Beth Israel                                  0.0000
## Hamilton College                                                                       0.0000
## Hartwick College                                                                       0.1679
## Helene Fuld College of Nursing                                                         0.0000
## Maria College of Albany                                                                0.0000
## Marymount Manhattan College                                                            0.0824
## Trocaire College                                                                       0.0275
## Union College                                                                          0.0421
## Vassar College                                                                         0.0000
## Belmont Abbey College                                                                  0.4156
## Davidson College                                                                       0.0000
## Guilford College                                                                       0.2082
## North Carolina Wesleyan College                                                        0.5428
## Aultman College of Nursing and Health Sciences                                         0.0000
## Cincinnati College of Mortuary Science                                                 0.0000
## Denison University                                                                     0.0000
## Good Samaritan College of Nursing and Health Science                                   0.0000
## Kenyon College                                                                         0.0000
## Mercy College of Ohio                                                                  0.0000
## Ohio Wesleyan University                                                               0.2035
## Wilmington College                                                                     0.2780
## The College of Wooster                                                                 0.0000
## Linfield College-McMinnville Campus                                                    0.1994
## Allegheny College                                                                      0.0000
## Dickinson College                                                                      0.1000
## Franklin and Marshall College                                                          0.1045
## Gettysburg College                                                                     0.1010
## Haverford College                                                                      0.0000
## Lafayette College                                                                      0.0000
## Lycoming College                                                                       0.1863
## Muhlenberg College                                                                     0.2330
## Susquehanna University                                                                 0.2484
## Swarthmore College                                                                     0.0000
## Thiel College                                                                          0.3506
## Ursinus College                                                                        0.0000
## Wofford College                                                                        0.2361
## Presentation College                                                                   0.0833
## Baptist Memorial College of Health Sciences                                            0.0000
## Maryville College                                                                      0.1981
## McMurry University                                                                     0.1921
## Southwestern University                                                                0.1687
## Averett University                                                                     0.1377
## Bridgewater College                                                                    0.2454
## Hampden-Sydney College                                                                 0.3008
## Centra College of Nursing                                                              0.0000
## Sentara College of Health Sciences                                                     0.0000
## Randolph-Macon College                                                                 0.1906
## Bon Secours Memorial College of Nursing                                                0.0000
## Roanoke College                                                                        0.1754
## Whitman College                                                                        0.0000
## Beloit College                                                                         0.0725
## Ripon College                                                                          0.1447
## Johnson & Wales University-North Miami                                                 0.2690
## Southeast Missouri Hospital College of Nursing and Health Sciences                     0.0000
## Linfield College-School of Nursing                                                     0.0000
## Pillar College                                                                         0.1359
## Flagler College-Tallahassee                                                            0.5607
## Johnson & Wales University-Charlotte                                                   0.2399
## The King's College                                                                     0.2828
## Whitworth University-Adult Degree Programs                                             0.4416
##                                                                    deg_per.history
## Birmingham-Southern College                                                 0.0319
## Huntingdon College                                                          0.0174
## Arizona Christian University                                                0.0000
## Lyon College                                                                0.0476
## Ouachita Baptist University                                                 0.0424
## Harvey Mudd College                                                         0.0000
## Menlo College                                                               0.0000
## Occidental College                                                          0.0413
## Pacific Union College                                                       0.0132
## Pitzer College                                                              0.0000
## Pomona College                                                              0.0119
## Thomas Aquinas College                                                      0.0000
## Westmont College                                                            0.0378
## Connecticut College                                                         0.0425
## Goodwin College                                                             0.0000
## Eckerd College                                                              0.0123
## Florida College                                                             0.0127
## Ringling College of Art and Design                                          0.0000
## Agnes Scott College                                                         0.0635
## Morehouse College                                                           0.0126
## Oglethorpe University                                                       0.0227
## Spelman College                                                             0.0202
## Augustana College                                                           0.0194
## Eureka College                                                              0.0432
## Illinois Wesleyan University                                                0.0124
## Illinois College                                                            0.0288
## Lakeview College of Nursing                                                 0.0000
## Monmouth College                                                            0.0149
## DePauw University                                                           0.0417
## Hanover College                                                             0.0437
## Holy Cross College                                                          0.0274
## Mid-America College of Funeral Service                                      0.0000
## Wabash College                                                              0.0704
## Central College                                                             0.0223
## Coe College                                                                 0.0400
## Cornell College                                                             0.0591
## Grinnell College                                                            0.0468
## Iowa Wesleyan University                                                    0.0000
## Luther College                                                              0.0338
## Mercy College of Health Sciences                                            0.0000
## St Luke's College                                                           0.0000
## Wartburg College                                                            0.0137
## Bethany College                                                             0.0175
## Bethel College-North Newton                                                 0.0104
## Hesston College                                                             0.0000
## McPherson College                                                           0.0082
## Sterling College                                                            0.0000
## Centre College                                                              0.0515
## Transylvania University                                                     0.0142
## Bates College                                                               0.0423
## Bowdoin College                                                             0.0368
## Colby College                                                               0.0372
## Washington College                                                          0.0408
## Amherst College                                                             0.0581
## Laboure College                                                             0.0000
## Benjamin Franklin Institute of Technology                                   0.0000
## College of the Holy Cross                                                   0.0622
## Stonehill College                                                           0.0202
## Wellesley College                                                           0.0187
## Wheaton College                                                             0.0568
## Albion College                                                              0.0179
## Alma College                                                                0.0203
## Hope College                                                                0.0101
## Kalamazoo College                                                           0.0256
## Carleton College                                                            0.0493
## Gustavus Adolphus College                                                   0.0235
## Macalester College                                                          0.0214
## College of Saint Benedict                                                   0.0080
## St Olaf College                                                             0.0191
## Dunwoody College of Technology                                              0.0000
## Central Methodist University-College of Liberal Arts and Sciences           0.0086
## Ranken Technical College                                                    0.0000
## Westminster College                                                         0.0115
## Carroll College                                                             0.0210
## Doane University                                                            0.0308
## Colby-Sawyer College                                                        0.0393
## Saint Anselm College                                                        0.0169
## Barnard College                                                             0.0538
## Phillips School of Nursing at Mount Sinai Beth Israel                       0.0000
## Hamilton College                                                            0.0314
## Hartwick College                                                            0.0219
## Helene Fuld College of Nursing                                              0.0000
## Maria College of Albany                                                     0.0000
## Marymount Manhattan College                                                 0.0000
## Trocaire College                                                            0.0000
## Union College                                                               0.0361
## Vassar College                                                              0.0239
## Belmont Abbey College                                                       0.0097
## Davidson College                                                            0.0490
## Guilford College                                                            0.0297
## North Carolina Wesleyan College                                             0.0112
## Aultman College of Nursing and Health Sciences                              0.0000
## Cincinnati College of Mortuary Science                                      0.0000
## Denison University                                                          0.0421
## Good Samaritan College of Nursing and Health Science                        0.0000
## Kenyon College                                                              0.0469
## Mercy College of Ohio                                                       0.0000
## Ohio Wesleyan University                                                    0.0177
## Wilmington College                                                          0.0072
## The College of Wooster                                                      0.0654
## Linfield College-McMinnville Campus                                         0.0088
## Allegheny College                                                           0.0284
## Dickinson College                                                           0.0302
## Franklin and Marshall College                                               0.0234
## Gettysburg College                                                          0.0464
## Haverford College                                                           0.0409
## Lafayette College                                                           0.0284
## Lycoming College                                                            0.0532
## Muhlenberg College                                                          0.0238
## Susquehanna University                                                      0.0212
## Swarthmore College                                                          0.0251
## Thiel College                                                               0.0260
## Ursinus College                                                             0.0313
## Wofford College                                                             0.0185
## Presentation College                                                        0.0000
## Baptist Memorial College of Health Sciences                                 0.0000
## Maryville College                                                           0.0242
## McMurry University                                                          0.0132
## Southwestern University                                                     0.0123
## Averett University                                                          0.0060
## Bridgewater College                                                         0.0470
## Hampden-Sydney College                                                      0.0813
## Centra College of Nursing                                                   0.0000
## Sentara College of Health Sciences                                          0.0000
## Randolph-Macon College                                                      0.0188
## Bon Secours Memorial College of Nursing                                     0.0000
## Roanoke College                                                             0.0592
## Whitman College                                                             0.0372
## Beloit College                                                              0.0382
## Ripon College                                                               0.0503
## Johnson & Wales University-North Miami                                      0.0000
## Southeast Missouri Hospital College of Nursing and Health Sciences          0.0000
## Linfield College-School of Nursing                                          0.0000
## Pillar College                                                              0.0000
## Flagler College-Tallahassee                                                 0.0000
## Johnson & Wales University-Charlotte                                        0.0000
## The King's College                                                          0.0000
## Whitworth University-Adult Degree Programs                                  0.0000
##                                                                    MD_EARN_WNE_P6
## Birmingham-Southern College                                                 33400
## Huntingdon College                                                          32600
## Arizona Christian University                                                32200
## Lyon College                                                                30400
## Ouachita Baptist University                                                 30600
## Harvey Mudd College                                                         72500
## Menlo College                                                               33200
## Occidental College                                                          39200
## Pacific Union College                                                       39300
## Pitzer College                                                              33900
## Pomona College                                                              41100
## Thomas Aquinas College                                                      32000
## Westmont College                                                            35600
## Connecticut College                                                         41400
## Goodwin College                                                             32600
## Eckerd College                                                              30800
## Florida College                                                             30300
## Ringling College of Art and Design                                          31200
## Agnes Scott College                                                         30800
## Morehouse College                                                           30300
## Oglethorpe University                                                       32100
## Spelman College                                                             31500
## Augustana College                                                           39700
## Eureka College                                                              31400
## Illinois Wesleyan University                                                41600
## Illinois College                                                            32800
## Lakeview College of Nursing                                                 58800
## Monmouth College                                                            33600
## DePauw University                                                           40400
## Hanover College                                                             32600
## Holy Cross College                                                          31400
## Mid-America College of Funeral Service                                      30200
## Wabash College                                                              38700
## Central College                                                             36600
## Coe College                                                                 37600
## Cornell College                                                             32600
## Grinnell College                                                            32800
## Iowa Wesleyan University                                                    31900
## Luther College                                                              36800
## Mercy College of Health Sciences                                            44300
## St Luke's College                                                           45300
## Wartburg College                                                            39800
## Bethany College                                                             30400
## Bethel College-North Newton                                                 33200
## Hesston College                                                             34300
## McPherson College                                                           36000
## Sterling College                                                            30500
## Centre College                                                              35100
## Transylvania University                                                     34100
## Bates College                                                               43100
## Bowdoin College                                                             44600
## Colby College                                                               42700
## Washington College                                                          38900
## Amherst College                                                             44100
## Laboure College                                                             52000
## Benjamin Franklin Institute of Technology                                   32700
## College of the Holy Cross                                                   49100
## Stonehill College                                                           47700
## Wellesley College                                                           44900
## Wheaton College                                                             36300
## Albion College                                                              34900
## Alma College                                                                34000
## Hope College                                                                36500
## Kalamazoo College                                                           34500
## Carleton College                                                            39500
## Gustavus Adolphus College                                                   41700
## Macalester College                                                          32200
## College of Saint Benedict                                                   41200
## St Olaf College                                                             37700
## Dunwoody College of Technology                                              40400
## Central Methodist University-College of Liberal Arts and Sciences           30900
## Ranken Technical College                                                    39100
## Westminster College                                                         33200
## Carroll College                                                             37400
## Doane University                                                            36100
## Colby-Sawyer College                                                        33600
## Saint Anselm College                                                        49000
## Barnard College                                                             47900
## Phillips School of Nursing at Mount Sinai Beth Israel                       70200
## Hamilton College                                                            47800
## Hartwick College                                                            33600
## Helene Fuld College of Nursing                                              75200
## Maria College of Albany                                                     36900
## Marymount Manhattan College                                                 31200
## Trocaire College                                                            35400
## Union College                                                               49900
## Vassar College                                                              36100
## Belmont Abbey College                                                       32800
## Davidson College                                                            45500
## Guilford College                                                            30500
## North Carolina Wesleyan College                                             30800
## Aultman College of Nursing and Health Sciences                              54700
## Cincinnati College of Mortuary Science                                      37000
## Denison University                                                          38900
## Good Samaritan College of Nursing and Health Science                        48200
## Kenyon College                                                              36500
## Mercy College of Ohio                                                       49000
## Ohio Wesleyan University                                                    31700
## Wilmington College                                                          31400
## The College of Wooster                                                      33300
## Linfield College-McMinnville Campus                                         47300
## Allegheny College                                                           34700
## Dickinson College                                                           44300
## Franklin and Marshall College                                               46000
## Gettysburg College                                                          43900
## Haverford College                                                           38000
## Lafayette College                                                           56400
## Lycoming College                                                            34100
## Muhlenberg College                                                          45200
## Susquehanna University                                                      39000
## Swarthmore College                                                          38300
## Thiel College                                                               31900
## Ursinus College                                                             39900
## Wofford College                                                             39800
## Presentation College                                                        35600
## Baptist Memorial College of Health Sciences                                 50100
## Maryville College                                                           31000
## McMurry University                                                          33600
## Southwestern University                                                     38700
## Averett University                                                          35800
## Bridgewater College                                                         33600
## Hampden-Sydney College                                                      39200
## Centra College of Nursing                                                   42200
## Sentara College of Health Sciences                                          50800
## Randolph-Macon College                                                      36200
## Bon Secours Memorial College of Nursing                                     52000
## Roanoke College                                                             36000
## Whitman College                                                             34000
## Beloit College                                                              32100
## Ripon College                                                               32900
## Johnson & Wales University-North Miami                                      31900
## Southeast Missouri Hospital College of Nursing and Health Sciences          44500
## Linfield College-School of Nursing                                          47300
## Pillar College                                                              35900
## Flagler College-Tallahassee                                                 33900
## Johnson & Wales University-Charlotte                                        31900
## The King's College                                                          35500
## Whitworth University-Adult Degree Programs                                  35000

# ---- Displayed code block 5 ----
my_subset <- data.frame(model.matrix(~ . - 1, my_subset))
pca_results <- prcomp(my_subset, scale = TRUE, center = TRUE)

# ---- Displayed code block 6 ----
pca_results %>% 
  pluck("rotation")
##                                                        PC1          PC2
## deg_per.agriculture                           0.0390105271  0.048282549
## deg_per.resources                            -0.1744753340  0.028471711
## deg_per.architecture                         -0.0062089423 -0.332511991
## deg_per.ethnic_cultural_gender               -0.2332492815 -0.092705807
## deg_per.communication                        -0.0004375086  0.147419265
## deg_per.communications_technology             0.0317481306  0.001751891
## deg_per.computer                             -0.1298512289 -0.263851657
## deg_per.personal_culinary                     0.0826480767  0.020742682
## deg_per.education                             0.0749930521  0.175379044
## deg_per.engineering                          -0.0347741375 -0.118724228
## deg_per.engineering_technology                0.1169872076 -0.358479198
## deg_per.language                             -0.2883818589 -0.053171469
## deg_per.family_consumer_science               0.0720491774  0.044706145
## deg_per.legal                                -0.0690167423 -0.024074459
## deg_per.english                              -0.2958969054  0.024473103
## deg_per.humanities                            0.0902565759  0.051778629
## deg_per.biological                           -0.2856859676  0.045786034
## deg_per.mathematics                          -0.3049153897 -0.061875300
## deg_per.multidiscipline                      -0.1613788508 -0.038579340
## deg_per.parks_recreation_fitness              0.0579518204  0.168502661
## deg_per.philosophy_religious                 -0.2195470303  0.021995433
## deg_per.theology_religious_vocation           0.0466764509  0.079726272
## deg_per.physical_science                     -0.2937788086 -0.075921959
## deg_per.psychology                           -0.1868110516  0.120954938
## deg_per.security_law_enforcement              0.0854995974  0.134905620
## deg_per.public_administration_social_service  0.0274478993  0.019961996
## deg_per.social_science                       -0.3377051007 -0.064154524
## deg_per.construction                          0.1011084617 -0.408267860
## deg_per.mechanic_repair_technology            0.1025133073 -0.355351064
## deg_per.precision_production                  0.0850357355 -0.393240333
## deg_per.transportation                        0.0572824004  0.021274740
## deg_per.visual_performing                    -0.0729124265  0.027985790
## deg_per.health                                0.2127717499 -0.023550586
## deg_per.business_marketing                    0.0942222329  0.210355126
## deg_per.history                              -0.3016462683  0.014922195
## MD_EARN_WNE_P6                                0.0130153452 -0.155750419
##                                                       PC3          PC4
## deg_per.agriculture                          -0.069625622  0.093747075
## deg_per.resources                            -0.036871906 -0.017847520
## deg_per.architecture                         -0.124906137 -0.006437707
## deg_per.ethnic_cultural_gender                0.083119417 -0.051631457
## deg_per.communication                        -0.210325091 -0.086436753
## deg_per.communications_technology             0.001990714 -0.549258801
## deg_per.computer                             -0.029834012  0.244258024
## deg_per.personal_culinary                     0.051474841 -0.016662631
## deg_per.education                            -0.248636664  0.171945429
## deg_per.engineering                           0.120288676  0.279072408
## deg_per.engineering_technology               -0.230937561 -0.023044657
## deg_per.language                              0.015788225 -0.012878810
## deg_per.family_consumer_science              -0.020520948  0.038097297
## deg_per.legal                                 0.016760761 -0.004524084
## deg_per.english                              -0.085939563 -0.060337125
## deg_per.humanities                            0.021175373 -0.072393883
## deg_per.biological                           -0.109567061  0.040630003
## deg_per.mathematics                           0.025223849  0.041577185
## deg_per.multidiscipline                       0.060370791  0.134342897
## deg_per.parks_recreation_fitness             -0.283527997  0.156224167
## deg_per.philosophy_religious                 -0.114690643  0.019660728
## deg_per.theology_religious_vocation          -0.092117869 -0.020192397
## deg_per.physical_science                      0.040416434  0.127726388
## deg_per.psychology                           -0.194294156 -0.008531367
## deg_per.security_law_enforcement             -0.212444619  0.201282396
## deg_per.public_administration_social_service -0.056890211  0.100108320
## deg_per.social_science                        0.040901580 -0.020911895
## deg_per.construction                         -0.220528720 -0.033941188
## deg_per.mechanic_repair_technology           -0.203813818 -0.050236122
## deg_per.precision_production                 -0.204434071 -0.009893885
## deg_per.transportation                        0.042828615 -0.003249393
## deg_per.visual_performing                    -0.071111597 -0.576449746
## deg_per.health                                0.385179212  0.016745933
## deg_per.business_marketing                   -0.336156242  0.153462446
## deg_per.history                              -0.080830202 -0.038541002
## MD_EARN_WNE_P6                                0.413038210  0.158775094
##                                                       PC5         PC6
## deg_per.agriculture                          -0.112637888  0.03004456
## deg_per.resources                             0.031356327  0.04785185
## deg_per.architecture                          0.034051492  0.01414098
## deg_per.ethnic_cultural_gender                0.033795697  0.19375541
## deg_per.communication                        -0.122339365 -0.19820086
## deg_per.communications_technology            -0.299549575 -0.17306120
## deg_per.computer                             -0.203153615 -0.24506350
## deg_per.personal_culinary                    -0.007503672  0.35076251
## deg_per.education                            -0.151715607 -0.10737715
## deg_per.engineering                          -0.241676793 -0.39467830
## deg_per.engineering_technology                0.002387275  0.07888885
## deg_per.language                             -0.004927496  0.15027829
## deg_per.family_consumer_science              -0.058069914  0.37064193
## deg_per.legal                                -0.018733222  0.17854489
## deg_per.english                               0.056351075  0.07322249
## deg_per.humanities                            0.341848239 -0.08190490
## deg_per.biological                           -0.024831574 -0.05899673
## deg_per.mathematics                          -0.032610287  0.08728818
## deg_per.multidiscipline                      -0.121922352 -0.18152204
## deg_per.parks_recreation_fitness             -0.265316153  0.13076057
## deg_per.philosophy_religious                 -0.016610378  0.09596081
## deg_per.theology_religious_vocation           0.435094446 -0.30972485
## deg_per.physical_science                     -0.088661600 -0.09086276
## deg_per.psychology                            0.368356614 -0.23579697
## deg_per.security_law_enforcement             -0.151915866  0.09678468
## deg_per.public_administration_social_service -0.246407218  0.11088322
## deg_per.social_science                        0.041297839  0.05747114
## deg_per.construction                          0.057669648  0.01042059
## deg_per.mechanic_repair_technology            0.082395114  0.06005094
## deg_per.precision_production                  0.029287800 -0.02506225
## deg_per.transportation                        0.114582512  0.02515456
## deg_per.visual_performing                    -0.297819527 -0.16647720
## deg_per.health                                0.011870187  0.04342971
## deg_per.business_marketing                    0.016624243 -0.07712686
## deg_per.history                               0.083662895  0.10866422
## MD_EARN_WNE_P6                               -0.083699579 -0.14788489
##                                                       PC7          PC8
## deg_per.agriculture                          -0.020915996  0.144191189
## deg_per.resources                            -0.181342425 -0.242741963
## deg_per.architecture                          0.098967352  0.105961273
## deg_per.ethnic_cultural_gender               -0.114369844 -0.001919682
## deg_per.communication                        -0.189411507 -0.096203909
## deg_per.communications_technology             0.131881383  0.038126084
## deg_per.computer                              0.221620260  0.078613141
## deg_per.personal_culinary                     0.437891648 -0.268921928
## deg_per.education                            -0.192116044  0.018518477
## deg_per.engineering                           0.233546507 -0.046454402
## deg_per.engineering_technology               -0.163885316 -0.059260488
## deg_per.language                             -0.092520742  0.055287370
## deg_per.family_consumer_science               0.421385328 -0.252558067
## deg_per.legal                                -0.268208044 -0.037186012
## deg_per.english                              -0.025930533  0.019104263
## deg_per.humanities                            0.120268691  0.435900826
## deg_per.biological                           -0.065125761 -0.122687697
## deg_per.mathematics                          -0.011662502  0.107224644
## deg_per.multidiscipline                       0.064411470 -0.118874519
## deg_per.parks_recreation_fitness             -0.029756171  0.093917130
## deg_per.philosophy_religious                  0.068577799  0.290200323
## deg_per.theology_religious_vocation           0.055288635 -0.194341223
## deg_per.physical_science                      0.144976739  0.083818667
## deg_per.psychology                            0.034400231 -0.197167598
## deg_per.security_law_enforcement              0.107679471  0.178702302
## deg_per.public_administration_social_service -0.330058891 -0.027059506
## deg_per.social_science                        0.004758716 -0.024005549
## deg_per.construction                         -0.022079180 -0.019726147
## deg_per.mechanic_repair_technology           -0.100294747 -0.067625788
## deg_per.precision_production                  0.021885806  0.008256536
## deg_per.transportation                        0.049881570  0.532778563
## deg_per.visual_performing                     0.071238692  0.014318810
## deg_per.health                               -0.247111975  0.011488693
## deg_per.business_marketing                    0.051577497 -0.059969002
## deg_per.history                               0.018916970  0.068873437
## MD_EARN_WNE_P6                               -0.124734918 -0.083927919
##                                                      PC9          PC10
## deg_per.agriculture                          -0.05540064 -0.1798220059
## deg_per.resources                            -0.02808851  0.3375683762
## deg_per.architecture                         -0.14320402 -0.2746007212
## deg_per.ethnic_cultural_gender               -0.34192346 -0.0879157615
## deg_per.communication                         0.12909202  0.2151167871
## deg_per.communications_technology            -0.13146375 -0.0633247069
## deg_per.computer                             -0.15735542  0.0005339085
## deg_per.personal_culinary                    -0.10285176  0.1418390387
## deg_per.education                            -0.26455128 -0.0950177345
## deg_per.engineering                          -0.09714434  0.1306757402
## deg_per.engineering_technology                0.10238275  0.1733499070
## deg_per.language                             -0.02547722  0.0527640390
## deg_per.family_consumer_science              -0.08262701  0.0927398138
## deg_per.legal                                -0.64915463 -0.0906188720
## deg_per.english                               0.13204187 -0.0710060293
## deg_per.humanities                           -0.15100707  0.3265955896
## deg_per.biological                            0.08954138  0.0308626680
## deg_per.mathematics                          -0.07210535 -0.0202168926
## deg_per.multidiscipline                      -0.07678580  0.2892076832
## deg_per.parks_recreation_fitness              0.12593862  0.0477733249
## deg_per.philosophy_religious                  0.19774257 -0.1686757672
## deg_per.theology_religious_vocation          -0.19559758 -0.1037640938
## deg_per.physical_science                      0.11107391  0.0280310448
## deg_per.psychology                           -0.04009783 -0.0714150823
## deg_per.security_law_enforcement             -0.03942447 -0.2318076720
## deg_per.public_administration_social_service -0.09100424  0.2875661291
## deg_per.social_science                        0.03219295  0.0279758528
## deg_per.construction                          0.03283117 -0.0077058442
## deg_per.mechanic_repair_technology            0.12108339  0.1200225366
## deg_per.precision_production                 -0.02255823 -0.0663949731
## deg_per.transportation                       -0.13032148  0.3555030746
## deg_per.visual_performing                    -0.05862170 -0.0360322490
## deg_per.health                                0.17549294 -0.2025988698
## deg_per.business_marketing                   -0.06000421 -0.1340648383
## deg_per.history                               0.14713039 -0.1219897809
## MD_EARN_WNE_P6                                0.02340465 -0.1505310586
##                                                     PC11        PC12
## deg_per.agriculture                           0.19953111 -0.55210565
## deg_per.resources                             0.33896014 -0.18614619
## deg_per.architecture                         -0.01075846  0.14769850
## deg_per.ethnic_cultural_gender               -0.02079402 -0.04377166
## deg_per.communication                         0.06050377  0.36472480
## deg_per.communications_technology            -0.05623269 -0.15139099
## deg_per.computer                             -0.06348596  0.04319506
## deg_per.personal_culinary                    -0.05008588  0.09064263
## deg_per.education                             0.14739825  0.22522913
## deg_per.engineering                          -0.03529386  0.09592976
## deg_per.engineering_technology               -0.11678932 -0.08913016
## deg_per.language                             -0.13690288 -0.01361211
## deg_per.family_consumer_science              -0.03018707  0.02701516
## deg_per.legal                                 0.08402290  0.15300758
## deg_per.english                               0.12035642  0.04602858
## deg_per.humanities                           -0.03088826  0.15631744
## deg_per.biological                            0.13697670  0.09751534
## deg_per.mathematics                          -0.13691605 -0.03836233
## deg_per.multidiscipline                       0.18811942 -0.28621851
## deg_per.parks_recreation_fitness             -0.13567713 -0.03181030
## deg_per.philosophy_religious                 -0.20904140  0.11784367
## deg_per.theology_religious_vocation          -0.38109323 -0.17426647
## deg_per.physical_science                     -0.13184397 -0.03443430
## deg_per.psychology                           -0.10269895 -0.22537132
## deg_per.security_law_enforcement              0.06461248 -0.30120938
## deg_per.public_administration_social_service -0.61965895 -0.13567316
## deg_per.social_science                        0.03357872 -0.03030084
## deg_per.construction                          0.08206221 -0.00810372
## deg_per.mechanic_repair_technology            0.07387137 -0.10799158
## deg_per.precision_production                  0.06489586  0.04986181
## deg_per.transportation                        0.16152486 -0.10813234
## deg_per.visual_performing                    -0.01525397 -0.03210555
## deg_per.health                               -0.01571743 -0.05991123
## deg_per.business_marketing                    0.09343092  0.09000671
## deg_per.history                               0.04280206  0.09388610
## MD_EARN_WNE_P6                                0.04048235  0.06614390
##                                                      PC13        PC14
## deg_per.agriculture                          -0.707749986  0.13344923
## deg_per.resources                             0.200007736  0.32893984
## deg_per.architecture                          0.047704177  0.38134402
## deg_per.ethnic_cultural_gender                0.018081084  0.16605492
## deg_per.communication                        -0.213042039  0.32555275
## deg_per.communications_technology             0.079694872 -0.05752993
## deg_per.computer                              0.060956751  0.13241233
## deg_per.personal_culinary                    -0.191448472 -0.05210577
## deg_per.education                            -0.052281987 -0.25580097
## deg_per.engineering                          -0.084642695 -0.01845221
## deg_per.engineering_technology               -0.027714099 -0.13713864
## deg_per.language                             -0.049263337 -0.17311006
## deg_per.family_consumer_science               0.061497223  0.14688020
## deg_per.legal                                 0.001811478 -0.13757983
## deg_per.english                               0.020425536 -0.09045398
## deg_per.humanities                           -0.157003918 -0.04023422
## deg_per.biological                           -0.054502119  0.15301188
## deg_per.mathematics                          -0.021738256 -0.06145942
## deg_per.multidiscipline                       0.211588667 -0.33883184
## deg_per.parks_recreation_fitness              0.109036682  0.15592711
## deg_per.philosophy_religious                  0.094941189 -0.14394562
## deg_per.theology_religious_vocation          -0.002151425  0.05991087
## deg_per.physical_science                     -0.134038395 -0.04249556
## deg_per.psychology                            0.118711705  0.10184390
## deg_per.security_law_enforcement              0.397955606  0.06862140
## deg_per.public_administration_social_service -0.024632945  0.13062889
## deg_per.social_science                       -0.045565048  0.01709808
## deg_per.construction                          0.008295435 -0.02607482
## deg_per.mechanic_repair_technology           -0.034910996 -0.29725164
## deg_per.precision_production                  0.036661231  0.15289978
## deg_per.transportation                        0.177503430  0.18543398
## deg_per.visual_performing                     0.037642790  0.00961092
## deg_per.health                                0.144637887  0.07767720
## deg_per.business_marketing                    0.031405586 -0.14974192
## deg_per.history                              -0.042286013  0.01763711
## MD_EARN_WNE_P6                                0.030841644  0.07793093
##                                                      PC15        PC16
## deg_per.agriculture                           0.053191659  0.01581091
## deg_per.resources                            -0.016076206  0.27587411
## deg_per.architecture                          0.366672773  0.09026057
## deg_per.ethnic_cultural_gender               -0.199392856  0.10756783
## deg_per.communication                         0.142220342 -0.06444070
## deg_per.communications_technology            -0.082667419  0.01662309
## deg_per.computer                              0.013967918  0.05768095
## deg_per.personal_culinary                     0.184802458 -0.12111477
## deg_per.education                             0.202596686 -0.16594522
## deg_per.engineering                          -0.349720383 -0.06490408
## deg_per.engineering_technology               -0.163848257 -0.06132125
## deg_per.language                              0.263005076 -0.07305545
## deg_per.family_consumer_science              -0.112202029 -0.06051865
## deg_per.legal                                -0.121911781 -0.09813901
## deg_per.english                               0.037846433 -0.07838266
## deg_per.humanities                           -0.085922261  0.46523986
## deg_per.biological                           -0.207409992 -0.08658184
## deg_per.mathematics                          -0.028499065 -0.03551369
## deg_per.multidiscipline                       0.461524649  0.08442603
## deg_per.parks_recreation_fitness              0.009425135 -0.23263160
## deg_per.philosophy_religious                  0.079073013  0.13553183
## deg_per.theology_religious_vocation           0.065934942 -0.24026983
## deg_per.physical_science                     -0.003091669 -0.04032443
## deg_per.psychology                           -0.021757799 -0.09075423
## deg_per.security_law_enforcement             -0.157373887  0.15764261
## deg_per.public_administration_social_service  0.017448724  0.15231713
## deg_per.social_science                       -0.007825192 -0.02724375
## deg_per.construction                          0.006391973 -0.02149992
## deg_per.mechanic_repair_technology           -0.262377861 -0.11442200
## deg_per.precision_production                  0.171222053  0.03480310
## deg_per.transportation                       -0.005216711 -0.57010246
## deg_per.visual_performing                    -0.013466140 -0.04291146
## deg_per.health                                0.087031301 -0.06524613
## deg_per.business_marketing                   -0.138226950  0.18693885
## deg_per.history                              -0.194963858 -0.11098924
## MD_EARN_WNE_P6                               -0.097072498 -0.08284830
##                                                      PC17         PC18
## deg_per.agriculture                          -0.031311589 -0.109287544
## deg_per.resources                             0.172220470 -0.038517281
## deg_per.architecture                         -0.179996201  0.108126910
## deg_per.ethnic_cultural_gender                0.092752824  0.005016011
## deg_per.communication                         0.268522267 -0.359278207
## deg_per.communications_technology            -0.026642308  0.032196308
## deg_per.computer                              0.134565751  0.011249728
## deg_per.personal_culinary                     0.433740405  0.253353401
## deg_per.education                             0.006831591  0.130502903
## deg_per.engineering                          -0.073111991 -0.016636240
## deg_per.engineering_technology                0.006256358 -0.045188584
## deg_per.language                             -0.110408005 -0.077908414
## deg_per.family_consumer_science              -0.402241537 -0.368763139
## deg_per.legal                                 0.029985136 -0.237432771
## deg_per.english                              -0.265303806  0.057643493
## deg_per.humanities                           -0.128383774 -0.158755479
## deg_per.biological                           -0.013569518  0.277841480
## deg_per.mathematics                           0.179436087 -0.027986571
## deg_per.multidiscipline                      -0.127179548 -0.185474408
## deg_per.parks_recreation_fitness             -0.170383827 -0.280135647
## deg_per.philosophy_religious                  0.303873463 -0.274064104
## deg_per.theology_religious_vocation           0.109586240 -0.229721643
## deg_per.physical_science                      0.063853088  0.032947672
## deg_per.psychology                           -0.049281154  0.069773104
## deg_per.security_law_enforcement              0.302348254 -0.065739395
## deg_per.public_administration_social_service -0.146485423  0.271638806
## deg_per.social_science                       -0.069619715  0.008602192
## deg_per.construction                          0.003754100 -0.016725181
## deg_per.mechanic_repair_technology            0.135497954 -0.125025727
## deg_per.precision_production                 -0.063857810  0.035721179
## deg_per.transportation                        0.008997707  0.165857677
## deg_per.visual_performing                    -0.024183946 -0.032913859
## deg_per.health                               -0.008503493 -0.039934629
## deg_per.business_marketing                   -0.188892176  0.202801942
## deg_per.history                              -0.125471815 -0.052345870
## MD_EARN_WNE_P6                               -0.036674012 -0.199997620
##                                                       PC19         PC20
## deg_per.agriculture                           2.573705e-02  0.014580335
## deg_per.resources                            -1.154661e-01  0.413953432
## deg_per.architecture                          6.052225e-02  0.050966052
## deg_per.ethnic_cultural_gender               -8.848611e-02 -0.328300248
## deg_per.communication                        -8.885679e-05 -0.394925401
## deg_per.communications_technology            -1.059498e-01  0.194613770
## deg_per.computer                             -9.407011e-02 -0.077423139
## deg_per.personal_culinary                     2.883312e-01  0.040794878
## deg_per.education                            -2.584413e-01  0.161564935
## deg_per.engineering                           2.525239e-01  0.165742282
## deg_per.engineering_technology                2.914046e-02 -0.036803761
## deg_per.language                             -1.407512e-01  0.126280934
## deg_per.family_consumer_science              -3.369609e-01 -0.102037370
## deg_per.legal                                 2.467500e-01  0.122106089
## deg_per.english                               3.962391e-01 -0.236556813
## deg_per.humanities                            1.106208e-01  0.073913991
## deg_per.biological                           -2.246767e-02  0.132548960
## deg_per.mathematics                          -2.352913e-01 -0.053375879
## deg_per.multidiscipline                       1.484536e-01 -0.205481006
## deg_per.parks_recreation_fitness              2.098350e-01  0.333222174
## deg_per.philosophy_religious                 -2.123802e-02  0.197011969
## deg_per.theology_religious_vocation          -5.548188e-02  0.068464591
## deg_per.physical_science                     -2.618249e-01  0.024815079
## deg_per.psychology                            1.232615e-01 -0.007068682
## deg_per.security_law_enforcement              1.566427e-01 -0.218686528
## deg_per.public_administration_social_service  9.783277e-02 -0.116625627
## deg_per.social_science                       -8.948382e-02 -0.033674659
## deg_per.construction                         -7.873603e-03  0.019815117
## deg_per.mechanic_repair_technology           -8.146379e-02 -0.068778526
## deg_per.precision_production                  4.975867e-02  0.068937310
## deg_per.transportation                       -1.017533e-01 -0.111475019
## deg_per.visual_performing                     6.119930e-02 -0.111206452
## deg_per.health                               -3.313329e-02  0.031611180
## deg_per.business_marketing                   -2.270868e-01 -0.189371779
## deg_per.history                               2.207814e-01  0.052362052
## MD_EARN_WNE_P6                                2.004110e-02 -0.065249972
##                                                      PC21         PC22
## deg_per.agriculture                           0.001263143  0.071082790
## deg_per.resources                             0.033996474  0.217913905
## deg_per.architecture                         -0.019906185  0.093915425
## deg_per.ethnic_cultural_gender               -0.522700023 -0.138130901
## deg_per.communication                         0.143734711  0.071487259
## deg_per.communications_technology             0.031707115  0.065585848
## deg_per.computer                              0.113059157 -0.303300111
## deg_per.personal_culinary                    -0.060992672  0.095215894
## deg_per.education                            -0.286271577 -0.020490193
## deg_per.engineering                          -0.049066729  0.306059848
## deg_per.engineering_technology               -0.055814803  0.019646260
## deg_per.language                              0.170965862  0.310343085
## deg_per.family_consumer_science               0.057493317  0.023523210
## deg_per.legal                                 0.379968381 -0.073322584
## deg_per.english                              -0.004818437  0.157356784
## deg_per.humanities                           -0.066540240 -0.105950564
## deg_per.biological                           -0.090984635 -0.251263984
## deg_per.mathematics                           0.158380070  0.041811156
## deg_per.multidiscipline                      -0.107235054 -0.151579525
## deg_per.parks_recreation_fitness             -0.239086576 -0.246448773
## deg_per.philosophy_religious                 -0.180774408  0.248075211
## deg_per.theology_religious_vocation          -0.148630250  0.046159597
## deg_per.physical_science                      0.289881892 -0.223255022
## deg_per.psychology                            0.149563306 -0.014318808
## deg_per.security_law_enforcement              0.109402190  0.083621117
## deg_per.public_administration_social_service  0.046776209  0.117702381
## deg_per.social_science                       -0.245976213  0.109089983
## deg_per.construction                          0.015026738  0.038635846
## deg_per.mechanic_repair_technology           -0.034264710 -0.027962473
## deg_per.precision_production                  0.043567960  0.044319761
## deg_per.transportation                        0.021363941  0.183965481
## deg_per.visual_performing                    -0.046916873  0.009941863
## deg_per.health                                0.142612736 -0.137268862
## deg_per.business_marketing                    0.106514845  0.319555865
## deg_per.history                               0.113096683 -0.080884899
## MD_EARN_WNE_P6                               -0.173034795  0.340058899
##                                                      PC23         PC24
## deg_per.agriculture                          -0.097523593 -0.088295069
## deg_per.resources                             0.029704658 -0.071497702
## deg_per.architecture                         -0.002055673  0.012157980
## deg_per.ethnic_cultural_gender                0.155667148 -0.110004619
## deg_per.communication                         0.017787075  0.087920404
## deg_per.communications_technology             0.089144294  0.106169186
## deg_per.computer                              0.024889063 -0.074133135
## deg_per.personal_culinary                     0.134134608 -0.002428158
## deg_per.education                            -0.181048954  0.270512481
## deg_per.engineering                          -0.143263429  0.047539820
## deg_per.engineering_technology                0.024202047 -0.012256234
## deg_per.language                              0.117305416  0.342175825
## deg_per.family_consumer_science              -0.308769189  0.014920111
## deg_per.legal                                -0.022146963 -0.179776739
## deg_per.english                              -0.158381869 -0.006922977
## deg_per.humanities                            0.023289987  0.194454465
## deg_per.biological                           -0.407033376  0.010000529
## deg_per.mathematics                           0.029621653  0.080827274
## deg_per.multidiscipline                      -0.048710757 -0.136942448
## deg_per.parks_recreation_fitness              0.420715885 -0.054006016
## deg_per.philosophy_religious                 -0.317243459 -0.453897708
## deg_per.theology_religious_vocation          -0.102056231  0.059896985
## deg_per.physical_science                      0.212736216 -0.059891142
## deg_per.psychology                            0.084523702 -0.062832862
## deg_per.security_law_enforcement             -0.097278262  0.447965355
## deg_per.public_administration_social_service -0.161910491 -0.025528195
## deg_per.social_science                        0.133627568  0.248633348
## deg_per.construction                         -0.032290671  0.016840981
## deg_per.mechanic_repair_technology           -0.006228638  0.033418686
## deg_per.precision_production                 -0.015457563  0.007084392
## deg_per.transportation                       -0.032225393 -0.162848020
## deg_per.visual_performing                    -0.055382106 -0.098683592
## deg_per.health                               -0.132905780 -0.046091016
## deg_per.business_marketing                    0.327551405 -0.350959517
## deg_per.history                               0.081896196  0.122401630
## MD_EARN_WNE_P6                                0.222217707  0.026190076
##                                                      PC25          PC26
## deg_per.agriculture                           0.018388151  0.0164172898
## deg_per.resources                            -0.017743041  0.1271827782
## deg_per.architecture                         -0.155312608 -0.0583442215
## deg_per.ethnic_cultural_gender                0.094013997 -0.0266739534
## deg_per.communication                        -0.010766982  0.0200542981
## deg_per.communications_technology            -0.021901106  0.1668124360
## deg_per.computer                              0.375255048  0.1656530862
## deg_per.personal_culinary                    -0.018748709  0.0284740407
## deg_per.education                            -0.137247579  0.1886188815
## deg_per.engineering                          -0.070735361 -0.1267217503
## deg_per.engineering_technology                0.016170570  0.0892480027
## deg_per.language                              0.498402717 -0.1884389616
## deg_per.family_consumer_science              -0.027276844  0.0420694690
## deg_per.legal                                 0.040893872  0.0171052890
## deg_per.english                               0.157612108 -0.0114516437
## deg_per.humanities                           -0.018585982 -0.0672626467
## deg_per.biological                            0.124954415 -0.2516553560
## deg_per.mathematics                          -0.580092371 -0.4818057074
## deg_per.multidiscipline                      -0.192440404  0.0337090816
## deg_per.parks_recreation_fitness              0.017046567 -0.2285132540
## deg_per.philosophy_religious                  0.047304348  0.0980620015
## deg_per.theology_religious_vocation           0.018647348  0.1214789941
## deg_per.physical_science                     -0.030406166  0.1843419871
## deg_per.psychology                           -0.007709066 -0.1417390683
## deg_per.security_law_enforcement              0.035462267  0.0120636438
## deg_per.public_administration_social_service -0.098037963  0.1705080069
## deg_per.social_science                       -0.010625417  0.1728707664
## deg_per.construction                         -0.079956888 -0.1023925801
## deg_per.mechanic_repair_technology            0.050977443 -0.0281587730
## deg_per.precision_production                 -0.059219245  0.0401580892
## deg_per.transportation                        0.006915830  0.0743027694
## deg_per.visual_performing                     0.007919473 -0.1395502636
## deg_per.health                                0.008430527  0.0065153139
## deg_per.business_marketing                    0.022669314  0.0003792575
## deg_per.history                              -0.323801296  0.5438255993
## MD_EARN_WNE_P6                               -0.049749294  0.0329806161
##                                                      PC27         PC28
## deg_per.agriculture                           0.013846543  0.036715374
## deg_per.resources                             0.139217002 -0.121481566
## deg_per.architecture                         -0.072884080 -0.190475942
## deg_per.ethnic_cultural_gender                0.069922547 -0.130635017
## deg_per.communication                        -0.027618304  0.008310277
## deg_per.communications_technology             0.173173079  0.218474052
## deg_per.computer                              0.082690084  0.105721188
## deg_per.personal_culinary                     0.095959762  0.066145389
## deg_per.education                             0.290622190 -0.157390016
## deg_per.engineering                          -0.154370284 -0.257967172
## deg_per.engineering_technology                0.043246411  0.143383955
## deg_per.language                             -0.094548349  0.039370451
## deg_per.family_consumer_science               0.110461544 -0.014275400
## deg_per.legal                                -0.109647842  0.030352316
## deg_per.english                               0.470955944 -0.073615551
## deg_per.humanities                            0.152358093  0.075723741
## deg_per.biological                           -0.091232247  0.398967180
## deg_per.mathematics                           0.101410611  0.160277747
## deg_per.multidiscipline                      -0.129177939  0.131587536
## deg_per.parks_recreation_fitness              0.034800564  0.018424601
## deg_per.philosophy_religious                  0.001327513  0.007520699
## deg_per.theology_religious_vocation          -0.078752356  0.120697479
## deg_per.physical_science                      0.239557710 -0.252250200
## deg_per.psychology                            0.229455051 -0.161760997
## deg_per.security_law_enforcement             -0.023657882  0.021310086
## deg_per.public_administration_social_service  0.037907675 -0.004602981
## deg_per.social_science                       -0.455724291 -0.034435937
## deg_per.construction                         -0.069813105 -0.290002828
## deg_per.mechanic_repair_technology            0.082067428 -0.113099269
## deg_per.precision_production                  0.070453211  0.423366651
## deg_per.transportation                       -0.020200557  0.030827851
## deg_per.visual_performing                    -0.080641639 -0.164525341
## deg_per.health                               -0.029842009 -0.097842948
## deg_per.business_marketing                   -0.147452684  0.161032110
## deg_per.history                              -0.124702676  0.088360188
## MD_EARN_WNE_P6                                0.333158756  0.292275683
##                                                      PC29        PC30
## deg_per.agriculture                           0.008710260 -0.01039011
## deg_per.resources                             0.092768563 -0.11628891
## deg_per.architecture                         -0.304853585  0.11042790
## deg_per.ethnic_cultural_gender                0.028620934 -0.10872857
## deg_per.communication                        -0.126282784 -0.04256494
## deg_per.communications_technology            -0.387068410 -0.20989418
## deg_per.computer                              0.136159981 -0.30037509
## deg_per.personal_culinary                    -0.052271124  0.03437501
## deg_per.education                             0.117483110  0.06600627
## deg_per.engineering                           0.097941776 -0.09790162
## deg_per.engineering_technology                0.029312795  0.17054978
## deg_per.language                              0.033793086 -0.03830580
## deg_per.family_consumer_science               0.014415954  0.06076810
## deg_per.legal                                -0.082316460  0.13089624
## deg_per.english                              -0.004562589 -0.30717602
## deg_per.humanities                           -0.048009026  0.08999276
## deg_per.biological                           -0.314990380  0.17956102
## deg_per.mathematics                           0.122157152 -0.26793269
## deg_per.multidiscipline                      -0.153089365  0.03703385
## deg_per.parks_recreation_fitness             -0.029040398 -0.05863935
## deg_per.philosophy_religious                 -0.048483864  0.09401004
## deg_per.theology_religious_vocation          -0.035306573 -0.19229643
## deg_per.physical_science                     -0.122097363  0.34300505
## deg_per.psychology                            0.050009012  0.28310080
## deg_per.security_law_enforcement             -0.060111228  0.16111510
## deg_per.public_administration_social_service -0.048482272  0.02746076
## deg_per.social_science                        0.020873145  0.13447917
## deg_per.construction                         -0.296243482 -0.17548320
## deg_per.mechanic_repair_technology           -0.083193494  0.00855809
## deg_per.precision_production                  0.490123364  0.09538448
## deg_per.transportation                       -0.033620066  0.02586762
## deg_per.visual_performing                     0.371958091  0.27550109
## deg_per.health                                0.043869321 -0.14854641
## deg_per.business_marketing                   -0.066726256 -0.09054245
## deg_per.history                               0.069264570 -0.14319007
## MD_EARN_WNE_P6                               -0.156301566  0.30454158
##                                                       PC31         PC32
## deg_per.agriculture                          -0.0349008023 -0.057911659
## deg_per.resources                            -0.0923462902  0.126989587
## deg_per.architecture                          0.0119969815 -0.010893362
## deg_per.ethnic_cultural_gender                0.1801648467 -0.034809210
## deg_per.communication                         0.1555397906 -0.086797412
## deg_per.communications_technology             0.2975953265 -0.147703556
## deg_per.computer                             -0.2703771701 -0.214270007
## deg_per.personal_culinary                    -0.0721205778 -0.014869960
## deg_per.education                            -0.0451948647 -0.094457681
## deg_per.engineering                           0.2392896783 -0.016586240
## deg_per.engineering_technology                0.1322720603 -0.068821865
## deg_per.language                             -0.0845187947 -0.109766708
## deg_per.family_consumer_science              -0.0046657657 -0.070343311
## deg_per.legal                                 0.0614916968  0.074056780
## deg_per.english                               0.1011302052  0.287698308
## deg_per.humanities                           -0.0962916613  0.018565992
## deg_per.biological                           -0.0920920045  0.087070644
## deg_per.mathematics                          -0.0456553725 -0.022676268
## deg_per.multidiscipline                       0.0065094840 -0.022531718
## deg_per.parks_recreation_fitness             -0.0042807887  0.060953720
## deg_per.philosophy_religious                  0.0582881054 -0.133178620
## deg_per.theology_religious_vocation          -0.0981368711  0.401192300
## deg_per.physical_science                      0.1747655130  0.432955744
## deg_per.psychology                            0.0879809274 -0.546230923
## deg_per.security_law_enforcement             -0.0001304525  0.125604739
## deg_per.public_administration_social_service -0.1117350774 -0.009963872
## deg_per.social_science                        0.1749188857  0.016791939
## deg_per.construction                         -0.3212072405  0.051347552
## deg_per.mechanic_repair_technology           -0.0329840020 -0.044981804
## deg_per.precision_production                  0.3086950668  0.136752522
## deg_per.transportation                       -0.0075391866 -0.016037481
## deg_per.visual_performing                    -0.4011234733  0.159280924
## deg_per.health                                0.1067871611 -0.035151361
## deg_per.business_marketing                   -0.0670666736  0.102868298
## deg_per.history                              -0.2681237807 -0.173493920
## MD_EARN_WNE_P6                               -0.3256123524 -0.016823397
##                                                       PC33          PC34
## deg_per.agriculture                           0.0139095634  0.0048513719
## deg_per.resources                             0.0728630935 -0.0814332467
## deg_per.architecture                          0.2103010196 -0.2933621419
## deg_per.ethnic_cultural_gender               -0.3246717976 -0.1741362331
## deg_per.communication                        -0.0646535680 -0.0021925806
## deg_per.communications_technology            -0.0365735079  0.0703520970
## deg_per.computer                              0.2621947873  0.0925754145
## deg_per.personal_culinary                    -0.0291665761 -0.0003835029
## deg_per.education                             0.0127835887 -0.0032197517
## deg_per.engineering                          -0.1355320251 -0.1409847038
## deg_per.engineering_technology                0.3674600971 -0.4783052973
## deg_per.language                             -0.2629672701 -0.2283481605
## deg_per.family_consumer_science              -0.0039020136  0.0310149230
## deg_per.legal                                 0.0902383265  0.1144731531
## deg_per.english                               0.2133118906  0.0938481315
## deg_per.humanities                           -0.0050666370  0.0230281778
## deg_per.biological                           -0.1067612661 -0.0556051420
## deg_per.mathematics                           0.1609123363 -0.0124041316
## deg_per.multidiscipline                      -0.1249151376 -0.0976120065
## deg_per.parks_recreation_fitness              0.0064445118  0.0699538495
## deg_per.philosophy_religious                 -0.0314190790  0.0738817132
## deg_per.theology_religious_vocation           0.0230383377 -0.0866056736
## deg_per.physical_science                     -0.1409123582 -0.0357090714
## deg_per.psychology                           -0.0441456575  0.1331215859
## deg_per.security_law_enforcement             -0.0351120256 -0.0302616241
## deg_per.public_administration_social_service -0.0718021471  0.1756735393
## deg_per.social_science                        0.3773247655  0.4617495892
## deg_per.construction                         -0.3101194546  0.3393889796
## deg_per.mechanic_repair_technology            0.0006485601  0.0821270868
## deg_per.precision_production                 -0.3280187843  0.2196195683
## deg_per.transportation                       -0.0253156942 -0.0005538451
## deg_per.visual_performing                     0.0283225954 -0.0756632441
## deg_per.health                               -0.0638395866 -0.0598767045
## deg_per.business_marketing                   -0.0296140838 -0.0559423085
## deg_per.history                              -0.2410351067 -0.2268516954
## MD_EARN_WNE_P6                                0.0078761797  0.1027095045
##                                                       PC35          PC36
## deg_per.agriculture                          -0.0064896359 -5.032939e-02
## deg_per.resources                             0.0326892645 -4.734011e-02
## deg_per.architecture                          0.2803474794 -1.098568e-02
## deg_per.ethnic_cultural_gender               -0.0411373943 -3.643323e-02
## deg_per.communication                        -0.0031253062 -7.618194e-02
## deg_per.communications_technology            -0.0161490038 -4.925258e-02
## deg_per.computer                              0.0052638140 -7.453139e-02
## deg_per.personal_culinary                     0.0006215253 -2.832100e-01
## deg_per.education                            -0.0409953856 -1.388809e-01
## deg_per.engineering                           0.0166159192 -8.990231e-02
## deg_per.engineering_technology               -0.4356795794 -1.003482e-01
## deg_per.language                              0.0136393680 -4.488712e-02
## deg_per.family_consumer_science              -0.0259046099 -5.971424e-02
## deg_per.legal                                -0.0167260284 -7.477197e-03
## deg_per.english                              -0.0255652995 -6.977449e-02
## deg_per.humanities                           -0.0055834619 -2.875163e-01
## deg_per.biological                            0.0189126727 -1.537694e-01
## deg_per.mathematics                          -0.0127152935 -5.291404e-02
## deg_per.multidiscipline                       0.0299356906 -6.425057e-02
## deg_per.parks_recreation_fitness              0.0395236894 -9.654757e-02
## deg_per.philosophy_religious                 -0.0226342472 -3.288810e-02
## deg_per.theology_religious_vocation           0.0302663592 -4.252257e-02
## deg_per.physical_science                     -0.0491055906 -7.518034e-02
## deg_per.psychology                           -0.0579338162 -1.145728e-01
## deg_per.security_law_enforcement             -0.0276736520 -4.591352e-02
## deg_per.public_administration_social_service  0.1203115237 -2.685770e-02
## deg_per.social_science                       -0.0460789467 -2.344496e-01
## deg_per.construction                         -0.4616471265 -3.634800e-02
## deg_per.mechanic_repair_technology            0.6910576680 -1.030951e-01
## deg_per.precision_production                  0.0347804635 -3.054985e-02
## deg_per.transportation                        0.0004904161 -1.794551e-02
## deg_per.visual_performing                     0.0195774719 -1.786021e-01
## deg_per.health                               -0.0150978377 -7.141510e-01
## deg_per.business_marketing                    0.0323219258 -3.046992e-01
## deg_per.history                               0.0600153660 -4.310841e-02
## MD_EARN_WNE_P6                               -0.0049530571 -1.719026e-05

# ---- Displayed code block 7 ----
fviz_pca_ind(pca_results, cex=.8)

# ---- Displayed code block 8 ----
library(reshape2)
melt(pca_results$rotation) %>%
  filter(Var2 == "PC1") %>% 
  ggplot(aes(x = Var1, y = value)) +
    geom_bar(stat = "identity") +
    labs(y = "loadings", x = "original features")

# ---- Displayed code block 9 ----
melt(pca_results$rotation) %>%
  filter(Var2 == "PC2") %>% 
  ggplot(aes(x = Var1, y = value)) +
    geom_bar(stat = "identity") +
    labs(y = "loadings", x = "original features")

# ---- Displayed code block 10 ----
library(factoextra)
fviz_pca_var(pca_results, repel = TRUE)

# ---- Displayed code block 11 ----
set.seed(253)




hier_model_complete <- hclust(dist(scale(my_subset)), method = "complete")

clusterdata <- my_subset %>% 
  mutate(cluster = as.factor(cutree(hier_model_complete, k = 4)))

# ---- Displayed code block 12 ----
heatmap(scale(data.matrix(my_subset)), Colv = NA)

# ---- Displayed code block 13 ----

fviz_dend(hier_model_complete, cex = 0.25, k = 4)

# ---- Displayed code block 14 ----

ggplot(clusterdata, aes(x = deg_per.social_science, y = MD_EARN_WNE_P6, color = cluster))+
  geom_point()
