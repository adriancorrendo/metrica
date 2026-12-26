# Regression case: Assessing model agreement in wheat grain nitrogen content prediction

## 1. Introduction

![](../reference/figures/metrica_logo.png)  
The *`metrica`* package was developed to visualize and compute the level
of agreement between observed ground-truth values and model-derived
(e.g., mechanistic or empirical) predictions.

This package is intended to fit into the following workflow:

1.  a data set containing the observed values is used to train a model  
2.  the trained model is used to generate predictions  
3.  a data frame containing at least the **observed** and
    model-**predicted** values is created  
4.  *`metrica`* package is used to compute goodness of fit and error
    metrics based on observed and predicted values  
5.  *`metrica`* package is used to visualize model fit and selected fit
    metrics

This vignette introduces the functionality of the *`metrica`* package
applied to observed and model-predicted values of wheat grain nitrogen
(N) content (in grams of N $`m^{-2}`$).

## 2. Wheat grain N content

Let’s begin by loading the packages needed.

``` r

library(ggplot2)
library(dplyr)
library(metrica)
```

Now we load the `wheat` data set included in the `metrica` package.

``` r

# Load
data(wheat)

# Printing first observations
head(wheat)
#>        pred    obs
#> 1  2.577314  2.544
#> 2  3.989590  4.831
#> 3  5.645253  6.121
#> 4 13.125101 10.960
#> 5  4.955917  5.767
#> 6  6.687800  8.222
```

This data set contains two columns:

- **pred**: model-predicted wheat grain N content, in g N $`m^{-2}`$,  
- **obs**: ground-truth observed wheat grain N content, in g N
  $`m^{-2}`$

## 3. Visual assessment of agreement

### 3.1 Scatterplot of pred vs. obs

The simplest way to visually assess agreement between observed and
predicted values is with a scatterplot.

We can use the function
[`scatter_plot()`](https://adriancorrendo.github.io/metrica/reference/scatter_plot.md)
from the *metrica* package to create a scatterplot.

The function requires specifying at least:

- the data frame object name (`data` argument)
- the name of the column containing observed values (`obs` argument)  
- the name of the column containing predicted values (`pred` argument)

Besides a scatterplot, this function also adds to the plot the **1:1
line** (solid line) and the **linear regression line** (dashed line).

``` r

scatter_plot(data = wheat, 
             obs = obs, 
             pred = pred)
```

![](regression_case_files/figure-html/scatter_plot%20PO-1.png)

The default behavior of
[`scatter_plot()`](https://adriancorrendo.github.io/metrica/reference/scatter_plot.md)
places the `obs` column on the x axis and the `pred` column on the y
axis (`orientation = "PO"`). This can be inverted by changing the
argument `orientation` to “OP”:

``` r

scatter_plot(data = wheat, 
             obs = obs, 
             pred = pred,
             orientation = "OP")
```

![](regression_case_files/figure-html/scatter_plot%20OP-1.png)

The output of the
[`scatter_plot()`](https://adriancorrendo.github.io/metrica/reference/scatter_plot.md)
function is a `ggplot2` object that can be further customized:

``` r

scatter_plot(data = wheat, 
             obs = obs, 
             pred = pred,
             orientation = "OP",
             regline_color = "#d0f4de",
             shape_color = "#80ed99",
             eq_color = "white",
             )+
  labs(x ="Predicted wheat N content (g N/m2)",
       y = "Observed wheat N content (g N/m2)")+
  theme_dark()
```

![](regression_case_files/figure-html/scatter_plot%20custom-1.png)

## 3.2 Bland-Altman plot

The Bland-Altman plot is another way of visually assessing observed
vs. predicted agreement. It plots the difference between observed and
predicted values on the y axis, and the observed values on the x axis:

``` r

bland_altman_plot(data = wheat,
                  obs = obs, 
                  pred = pred)
```

![](regression_case_files/figure-html/bland-altman-1.png)

## 4. Numerical assessment of agreement

The *metrica* package contains functions for **41 metrics** to assess
agreement between observed and predicted values for continuous data
(i.e., regression error).

A list with all the the metrics including their name, definition,
details, formula, and function name, please check \[here\].

All of the metric functions take the same three arguments as the
plotting functions:

- the data frame object name (`data` argument)
- the name of the column containing observed values (`obs` argument)  
- the name of the column containing predicted values (`pred` argument)

The user can choose to calculate a single metric, or to calculate all
metrics at once.

To calculate a single metric, the metric function can be called.  
For example, to calculate $`R^{2}`$, we can use the
[`R2()`](https://adriancorrendo.github.io/metrica/reference/R2.md)
function:

``` r

R2(data = wheat,
   obs = obs, 
   pred = pred, tidy = TRUE)
#>          R2
#> 1 0.8455538
```

Similarly, to calculate root mean squared error, we can use the
[`RMSE()`](https://adriancorrendo.github.io/metrica/reference/RMSE.md)
function:

``` r

RMSE(data = wheat, 
     obs = obs, 
     pred = pred)
#> $RMSE
#> [1] 1.666441
```

The user can also calculate all 41 metrics at once using the function
[`metrics_summary()`](https://adriancorrendo.github.io/metrica/reference/metrics_summary.md):

``` r

metrics_summary(data = wheat,
                obs = obs, 
                pred = pred, 
                type = "regression")
#>    Metric       Score
#> 1      B0  0.11315564
#> 2      B1  0.95057797
#> 3       r  0.91953997
#> 4      R2  0.84555376
#> 5      Xa  0.99564191
#> 6     CCC  0.91553253
#> 7     MAE  1.32781184
#> 8    RMAE  0.15214665
#> 9    MAPE 17.51424366
#> 10  SMAPE 17.43518492
#> 11    RAE  0.37156585
#> 12    RSE  0.16128874
#> 13    MBE  0.31815953
#> 14    PBE  3.64561486
#> 15    PAB  3.64510277
#> 16    PPB  1.51438787
#> 17    MSE  2.77702701
#> 18   RMSE  1.66644142
#> 19  RRMSE  0.19094834
#> 20    RSR  0.40160770
#> 21 iqRMSE  0.25237725
#> 22    MLA  0.14328045
#> 23    MLP  2.63374656
#> 24   RMLA  0.37852404
#> 25   RMLP  1.62288218
#> 26     SB  0.10122549
#> 27   SDSD  0.04205496
#> 28    LCS  2.63374656
#> 29    PLA  5.15949064
#> 30    PLP 94.84050936
#> 31     Ue 94.84050936
#> 32     Uc  1.51438787
#> 33     Ub  3.64510277
#> 34    NSE  0.83871126
#> 35     E1  0.62843415
#> 36   Erel  0.77057561
#> 37    KGE  0.91064709
#> 38      d  0.95629159
#> 39     d1  0.80649196
#> 40    d1r  0.81421707
#> 41    RAC  0.95770115
#> 42     AC  0.84174217
#> 43 lambda  0.91553253
#> 44  dcorr  0.89747940
#> 45    MIC  0.78940412
#> 46  R2_ss  0.83871126
```

If the user wants just specific metrics, within the same function
[`metrics_summary()`](https://adriancorrendo.github.io/metrica/reference/metrics_summary.md),
user can pass a list of desired metrics using the argument
“metrics_list” as follows:

``` r


my.metrics <- c("R2","MBE", "RMSE", "RSR", "NSE", "KGE", "CCC")

metrics_summary(data = wheat,   
                obs = obs,    
                pred = pred,
                type = "regression",
                metrics_list = my.metrics) 
#>   Metric     Score
#> 1     R2 0.8455538
#> 2    CCC 0.9155325
#> 3    MBE 0.3181595
#> 4   RMSE 1.6664414
#> 5    RSR 0.4016077
#> 6    NSE 0.8387113
#> 7    KGE 0.9106471
```

### 4.1. Data with groups

To evaluate several groups (e.g. crops, sites, or models), use
[`group_by()`](https://dplyr.tidyverse.org/reference/group_by.html) and
leave out the `data` argument of the metrics, so `obs` and `pred` are
taken from each group. With `data = .`, the pipe passes the whole data
frame, so every group would get the same value.

For a single metric, use
[`summarise()`](https://dplyr.tidyverse.org/reference/summarise.html):

``` r

crops <- dplyr::bind_rows(list(wheat = metrica::wheat, 
                               barley = metrica::barley), 
                          .id = "crop")

crops %>% 
  dplyr::group_by(crop) %>% 
  dplyr::summarise(R2 = R2(obs = obs, pred = pred)$R2)
#> # A tibble: 2 × 2
#>   crop      R2
#>   <chr>  <dbl>
#> 1 barley 0.451
#> 2 wheat  0.846
```

The
[`metrics_summary()`](https://adriancorrendo.github.io/metrica/reference/metrics_summary.md)
function returns several rows per group, so use
[`reframe()`](https://dplyr.tidyverse.org/reference/reframe.html):

``` r

crops %>% 
  dplyr::group_by(crop) %>% 
  dplyr::reframe(metrics_summary(obs = obs, pred = pred, 
                                 type = "regression",
                                 metrics_list = my.metrics))
#> # A tibble: 14 × 3
#>    crop   Metric Score
#>    <chr>  <chr>  <dbl>
#>  1 barley R2     0.451
#>  2 barley CCC    0.669
#>  3 barley MBE    0.207
#>  4 barley RMSE   3.99 
#>  5 barley RSR    0.785
#>  6 barley NSE    0.384
#>  7 barley KGE    0.666
#>  8 wheat  R2     0.846
#>  9 wheat  CCC    0.916
#> 10 wheat  MBE    0.318
#> 11 wheat  RMSE   1.67 
#> 12 wheat  RSR    0.402
#> 13 wheat  NSE    0.839
#> 14 wheat  KGE    0.911
```

## 5. Time series 

### 5.1. Example of timeseries prediction

In some cases, we may count with time-series predictions
(e.g. cumulative values from daily simulations). For example, let’s say
that we evaluate the production of drymass during the season. For this
specific case, the Mean Absolute Scaled Error is a more solid metric
compared to conventional RMSE or similar metrics.  

Let’s suppose that we have predictions of wheat grain N over the years
on the same location for a series of 20 years from 2001 to 2020. Thus,
we may get a random sample from the wheat data set and assume they
represent the time series of interest. Therefore, we create a new `time`
variable called `Year` that will serve to sort the observations.

``` r

set.seed(165)

wheat_time <- metrica::wheat %>% sample_n(., size = 20) %>% 
  mutate(Year = seq(2001,2020, by =1)) 

# Plot
wheat_time %>% ggplot2::ggplot(aes(x = Year))+
  geom_point(aes(y = pred, fill = "Predicted", shape = "Predicted"))+
  geom_point(aes(y = obs, fill = "Observed", shape = "Observed"))+
  geom_line(aes(y = pred, col = "Predicted", linetype = "Predicted"), size = .75)+
  geom_line(aes(y = obs, col = "Observed", linetype = "Observed"), size = .75)+
  scale_fill_manual(name = "", values = c("dark red","steelblue"))+
  scale_shape_manual(name = "", values = c(21,24))+
  scale_color_manual(name = "", values = c("dark red","steelblue"))+
  scale_linetype_manual(name = "", values = c(1,2))+
  labs(x = "Year", y = "Wheat Grain N (g/m2)")+
  theme_bw()+
  theme(legend.position = "top")
#> Warning: Using `size` aesthetic for lines was deprecated in ggplot2 3.4.0.
#> ℹ Please use `linewidth` instead.
#> This warning is displayed once per session.
#> Call `lifecycle::last_lifecycle_warnings()` to see where this warning was
#> generated.
```

![](regression_case_files/figure-html/metrics%20time-series-1.png)

### 5.2. Use MASE for timeseries 

In the case of timeseries analysis, the Mean Absolute Scaled Error
(MASE, Hyndman & Koehler, 2006), a scaled error metric, is preferable
over other classic metrics such as the RMSE. With `metrica`, we can use
the function MASE. Please, be aware that MASE requires the `obs` and
`pred` data along with a third column corresponding to the temporal
variable that sorts the data (use the `time` argument to specify it).
The default method to scale the MASE is the `naive` forecast
(random-walk), which requires the user to define the size of the
`naive_step`. Otherwise, an out-of-bag MAE can be specified with the
`oob_mae` argument.  

``` r


# MASE estimate, with naive approach (random-walk, i.e. using observation of t-1 as prediction)
metrica::MASE(data = wheat_time, obs = obs, pred = pred, 
              naive_step = 1, tidy = FALSE, time = "Year")
#> $MASE
#> [1] 0.2444194

metrica::MASE(data = wheat_time, obs = obs, pred = pred, 
              naive_step = 1, tidy = FALSE)
#> $MASE
#> [1] 0.2444194

# MASE estimate, with mae coming from an independent training set.
metrica::MASE(data = wheat_time, obs = obs, pred = pred, 
              naive_step = 1, tidy = FALSE, time = "Year", oob_mae = 6)
#> $MASE
#> [1] 0.2143599
```

## 6. Visual and numerical assessment combined

The user can also create a scatter plot that includes not only the
**predicted** vs. **observed** points, **1:1 line**, and **regression
line**, but also **selected metrics and their values** plus the **SMA
regression equation**.

This is accomplished with the function
[`scatter_plot()`](https://adriancorrendo.github.io/metrica/reference/scatter_plot.md):

``` r

scatter_plot(data = wheat,
             obs = obs, 
             pred = pred)
```

![](regression_case_files/figure-html/scatter_plot-1.png)

To print the metrics on the
[`scatter_plot()`](https://adriancorrendo.github.io/metrica/reference/scatter_plot.md),
just use print.metrics. Warning: do not forget to specify your
‘metrics.list’:

``` r


my.metrica.plot <- scatter_plot(data = wheat,
                                obs = obs, 
                                pred = pred,
                                print_metrics = TRUE, metrics_list = my.metrics)

my.metrica.plot
```

![](regression_case_files/figure-html/scatter_plot%20print_metrics-1.png)
Also, as a ggplot element, outputs are flexible of further edition:

``` r


my.metrica.plot +
  # Modify labels
  labs(x = "Observed (days to emergence)", y = "Predicted (days to emergence)")+
  # Modify theme
  theme_light()
```

![](regression_case_files/figure-html/scatter_plot.edit-1.png)

``` r


my.metrica.plot +
  # Modify labels
  labs(x = "Observed (Mg/ha)", y = "Predicted (Mg/ha)")+
  # Modify theme
  theme_dark()
```

![](regression_case_files/figure-html/scatter_plot.edit-2.png)

## 7. Exporting

To export the metrics summary table, the user can simply write it to
file with the function
[`write.csv()`](https://rdrr.io/r/utils/write.table.html):

``` r

metrics_summary(data = wheat,
                obs = obs, 
                pred = pred,
                type = "regression") %>%
  write.csv("metrics_summary.csv")
```

Similarly, to export a plot, the user can simply write it to file with
the function
[`ggsave()`](https://ggplot2.tidyverse.org/reference/ggsave.html):

``` r


ggsave(plot = my.metrica.plot,
       "scatter_metrics.png",
       width = 5,
       height = 5)
```
