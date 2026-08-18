/*Homework 5.2: Written by Arielle Thibeault*/

data iris;
input slength swidth plength pwidth type;
datalines;
5.1 3.5 1.4 0.2 1
4.9 3.0 1.4 0.2 1
4.7 3.2 1.3 0.2 1
4.6 3.1 1.5 0.2 1
5.0 3.6 1.4 0.2 1
5.4 3.9 1.7 0.4 1
4.6 3.4 1.4 0.3 1
5.0 3.4 1.5 0.2 1
7.0 3.2 4.7 1.4 2
6.4 3.2 4.5 1.5 2
6.9 3.1 4.9 1.5 2
5.5 2.3 4.0 1.3 2
6.5 2.8 4.6 1.5 2
5.7 2.8 4.5 1.3 2
6.3 3.3 4.7 1.6 2
4.9 2.4 3.3 1.0 2
6.3 3.3 6.0 2.5 3
5.8 2.7 5.1 1.9 3
7.1 3.0 5.9 2.1 3
6.3 2.9 5.6 1.8 3
6.5 3.0 5.8 2.2 3
7.6 3.0 6.6 2.1 3
4.9 2.5 4.5 1.7 3
7.3 2.9 6.3 1.8 3
;
run;

PROC PRINT data = iris;
RUN;


proc glm data=iris;
  class type;
  model slength plength = type;
  lsmeans type / stderr;
  manova h=type / printe printh;
  run;

/*Homogineity in Variance-Covariance*/
  proc discrim data=iris pool=test;
  class type;
  var slength plength;
  run;

/*Contrasts*/
  proc glm data=iris;
  class type;
  model slength plength = type;
  estimate '1-(2+3)/2' type  2 -1 -1/ divisor=2;
  lsmeans type / stderr;
/*  manova h=type / printe printh;*/
  run;


%let p=3;
data e;
set iris;
run;

proc sort;
  by type;
  run;

proc means;
  by type;
  var slength plength;
  output out=g n=n mean=xbar var=s2;
  run;

data h;
  set g;
  f=finv(0.95,&p,n-&p);
  losim=xbar-sqrt(&p*(n-1)*f*s2/(n-&p)/n); output;
  upsim=xbar+sqrt(&p*(n-1)*f*s2/(n-&p)/n); output;
  run;

PROC PRINT data= h;
RUN;
