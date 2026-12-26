# Regression performance metrics and indices

## Description 

The **metrica** package compiles +80 functions to assess regression
(continuous) and classification (categorical) prediction performance
from multiple perspectives.  

For regression models, it includes 4 plotting functions (scatter, tiles,
density, & Bland-Altman plots), and 51 prediction performance scores
including error metrics (MBE, MAE, RAE, RMAE, MAPE, SMAPE, MSE, RMSE,
RRMSE, RSR, PBE, iqRMSE), error decomposition (MLA, MLP, RMLA, RMLP,
PLA, PLP, PAB, PPB, SB, SDSD, LCS, Ub, Uc, Ue), model efficiency (NSE,
E1, Erel, KGE), indices of agreement (d, d1, d1r, RAC, AC, lambda),
goodness of fit (r, R2, R2_ss, RSS, TSS, RSE), adjusted correlation
coefficients (CCC, Xa, distance correlation-dcorr-, maximal information
coefficient -MIC-), variability (uSD, var_u), and symmetric regression
coefficients (B0_sma, B1_sma). Specifically for time-series predictions,
`metrica` also includes the Mean Absolute Scaled Error (MASE).  

For supervised models, always keep in mind the concept of
“cross-validation” since predicted values should ideally come from
out-of-bag samples (unseen by training sets) to avoid overestimation of
the prediction performance.  

## Using the functions. 

There are two basic arguments common to all `metrica` functions: (i)
`obs`(Oi; observed, a.k.a. actual, measured, truth, target, label), and
(ii) `pred` (Pi; predicted, a.k.a. simulated, fitted, modeled, estimate)
values.  

Optional arguments include `data` that allows to call an existing data
frame containing both observed and predicted vectors, and `tidy`, which
controls the type of output as a list (tidy = FALSE) or as a data.frame
(tidy = TRUE).  

For regression, some specific functions for regression also require to
define the axis `orientation`. For example, the slope of the symmetric
linear regression describing the bivariate scatter (SMA).  

## List of regression prediction performance metrics (continuous variables) 

[TABLE]

  

## References: 

1.  Correndo et al. (2021). Revisiting linear regression to test
    agreement in continuous predicted-observed datasets. *Agric. Syst.
    192, 103194.*  

2.  Duveiller et al. (2016). Revisiting the concept of a symmetric index
    of agreement for continuous datasets. *Sci. Rep. 6, 1-14.* .
    Corrected in: Duveiller et al. (2022). Author Correction. *Sci.
    Rep. 12, 20138.*  

3.  Gupta et al. (1999). Status of automatic calibration for hydrologic
    models: Comparison with multilevel expert calibration. *J.
    Hydrologic Eng. 4(2): 135-143.*  

4.  Janssen & Heuberger (1995). Calibration of process-oriented models.
    *Ecol. Modell. 83, 55-66.*  

5.  Ji & Gallo (2006). An agreement coefficient for image comparison.
    *Photogramm. Eng. Remote Sensing 7, 823–833.*  

6.  Kling et al. (2012). Runoff conditions in the upper Danube basin
    under an ensemble of climate change scenarios. *J. Hydrol., 424-425,
    264-277.*  

7.  Kirch (2008). Pearson’s Correlation Coefficient. *In: Kirch W. (eds)
    Encyclopedia of Public Health. Springer, Dordrecht.*  

8.  Krause et al. (2005). Comparison of different efficiency criteria
    for hydrological model assessment. *Adv. Geosci. 5, 89–97.*  

9.  Kobayashi & Salam (2000). Comparing simulated and measured values
    using mean squared deviation and its components. *Agron. J. 92,
    345–352.*  

10. Legates & McCabe (1999). Evaluating the use of “goodness-of-fit”
    measures in hydrologic and hydroclimatic model validation. *Water
    Resour. Res.*  

11. Lin (1989). A concordance correlation coefficient to evaluate
    reproducibility. *Biometrics 45 (1), 255–268.*  

12. Makridakis (1993). Accuracy measures: theoretical and practical
    concerns. *Int. J. Forecast. 9, 527-529.*  

13. Moriasi et al. (2007). Model Evaluation Guidelines for Systematic
    Quantification of Accuracy in Watershed Simulations. *Trans. ASABE
    50, 885–900.*  

14. Nash & Sutcliffe (1970). River flow forecasting through conceptual
    models part I - A discussion of principles. *J. Hydrol. 10(3),
    292-290.*  

15. Robinson (1957). The statistical measurement of agreement. *Am.
    Sociol. Rev. 22(1), 17-25.*  

16. Robinson (1959). The geometric interpretation of agreement. *Am.
    Sociol. Rev. 24(3), 338-345.*  

17. Smith & Rose (1995). Model goodness-of-fit analysis using regression
    and related techniques. *Ecol. Model. 77, 49–64.*  

18. Warton et al. (2006). Bivariate line-fitting methods for allometry.
    *Biol. Rev. Camb. Philos. Soc. 81, 259–291.*  

19. Willmott (1981). On the validation of models. *Phys. Geogr. 2,
    184–194.*  

20. Willmott et al. (1985). Statistics for the evaluation and comparison
    of models. *J. Geophys. Res. 90, 8995.*  

21. Willmott & Matsuura (2005). Advantages of the mean absolute error
    (MAE) over the root mean square error (RMSE) in assessing average
    model performance. *Clim. Res. 30, 79–82.*  

22. Willmott et al. (2012). A refined index of model performance.
    *Int. J. Climatol. 32, 2088–2094.*  

23. Yang et al. (2014). An evaluation of the statistical methods for
    testing the performance of crop models with observed data. *Agric.
    Syst. 127, 81-89.*  

24. Szekely, G.J., Rizzo, M.L., and Bakirov, N.K. (2007). Measuring and
    testing dependence by correlation of distances. *Annals of
    Statistics, Vol. 35(6): 2769-2794.*  

25. Reshef, D., Reshef, Y., Finucane, H., Grossman, S., McVean, G.,
    Turnbaugh, P., Lander, R., Mitzenmacher, M., and Sabeti, P. (2011).
    Detecting novel associations in large datasets. *Science 334, 6062*.

26. Hyndman, R.J., Koehler, A.B. (2006). Another look at measures of
    forecast accuracy. *Int. J. Forecast. 22(4), 679-688.*  

27. Alexander et al. (2015). Beware of R2: Simple, unambiguous
    assessment of the prediction accuracy of QSAR and QSPR models. *J.
    Chem. Inf. Model. 55(7), 1316-1322.*  
