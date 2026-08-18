/**Homework 2: Written by Arielle Thibeault**/

OPTIONS PS = 60 LS = 80 NODATE NONUMBER;
DATA parks;
INPUT size visitors;
DATALINES;
529.6 1089.7
217.4 1092.9
719.1 1680.5
72.3 208.4
69.9 210.4
458.7 1330.8
657.1 1361.9
573.6 1893.4
767.9 2529.0
122.5 670.6
655.3 3227.0
779.8 2745.5
672.1 3043.2
483.0 2281.8
220.9 655.5
224.6 517.7
526.8 1809.4
207.1 679.0
536.0 2345.1
596.8 1571.6
792.1 3617.7
563.5 3054.4
221.8 453.6
250.8 757.5
707.3 2320.4
346.7 1957.6
248.7 748.9
247.1 1111.8
349.6 1055.7
432.1 976.0
;
RUN;

/*QQ plot relating the squared Mahalanobis distances to the Chi-Square quantiles*/
PROC PRINCOMP std out = parkpcresult; /*using princomp to calcualte the Mahalanobis distances*/
VAR size visitors;
RUN;

DATA mahal;
SET parkpcresult;
dist2 = uss(of prin1-prin4); /*squared Mahalanobis distances*/
RUN;

PROC PRINT DATA = mahal;
VAR dist2; /*checking the results*/
RUN;

PROC SORT; /*setting up the distance order*/
BY dist2;
RUN;

DATA plotdata;
SET mahal;
prb = (_n_ -.5)/30; /*This calculates the probabilities to be used in the chi-square quantiles*/
chiquant = cinv(prb,4);
RUN;

/*finally, the actual plot*/
PROC gplot;
PLOT dist2*chiquant;
RUN;

/*Hisograms for each variable*/
PROC UNIVARIATE DATA = parks;
HISTOGRAM size;
RUN;

PROC UNIVARIATE DATA = parks;
HISTOGRAM visitors;
RUN;

/*Scatterplot of the two variables*/
PROC sgscatter  DATA = parks;
   PLOT size * visitors;
RUN;
