/**Homework 4.1: Written by Arielle Thibeault**/
options ls=78;

data swiss;
input length Lwidth Rwidth Bmargin Tmargin diagonal;
datalines;
214.4 130.3 130.3 9.0 9.8 140.4
215.1 130.5 129.4 8.2 11.0 141.1
215.5 130.5 129.9 9.2 12.1 140.2
214.6 129.6 129.9 9.6 10.4 140.4
215.0 130.4 130.3 9.7 9.5 141.3
214.3 130.0 129.3 9.5 10.1 140.8
216.2 130.1 130.2 8.2 10.4 141.3
214.9 130.2 129.9 8.5 10.9 139.5
215.6 129.9 130.2 9.5 11.2 139.8
215.3 130.1 130.4 10.1 10.7 139.6
215.2 130.3 130.6 9.1 10.9 141.1
215.0 130.2 130.0 8.9 10.0 140.0
215.1 130.7 130.3 10.6 11.1 141.3
215.0 130.4 130.6 9.2 10.2 142.9
215.0 130.5 130.2 8.4 12.1 142.6
215.0 130.4 130.0 8.6 10.5 140.9
215.3 130.4 129.9 10.9 10.1 141.5
215.3 130.0 129.2 8.6 10.7 141.1
215.5 129.7 129.9 10.1 10.5 137.7
215.2 131.0 130.3 8.6 10.4 140.8
215.9 130.3 129.9 11.1 10.6 142.7
214.6 129.9 130.2 10.9 11.0 140.9
214.2 129.8 129.7 9.0 11.0 140.1
215.2 130.1 129.8 9.6 10.9 141.5
214.7 130.0 129.4 11.1 11.5 140.3
;
run;

/*Use Hotelling's T-square to test printer meets mu0 vector*/
PROC PRINT data = swiss;
RUN;

  /* iml code to compute the hotelling t2 statistic
  * hotel is the name of the module we define here
  * mu0 is the null vector
  * one is a vector of 1s
  * ident is the identity matrix
  * ybar is the vector of sample means
  * s is the sample covariance matrix
  * t2 is the squared statistical distance between ybar and mu0
  * f is the final form of the t2 statistic after scaling
  * to have an f-distribution
  * the module definition is ended with the 'finish' statement
  * use nutrient makes the data set 'swiss' available
  * the variables from swiss are input to x and hotel module is called
  */

proc iml;
  start hotel;
    mu0={215, 130, 130, 9, 10};
    one=j(nrow(x),1,1);
    ident=i(nrow(x));
    ybar=x`*one/nrow(x);
    s=x
`*(ident-one*one`
/nrow(x))*x/(nrow(x)-1.0);
    print mu0 ybar;
    print s;
    t2=nrow(x)*(ybar-mu0)
`*inv(s)*(ybar-mu0);
    f=(nrow(x)-ncol(x))*t2/ncol(x)/(nrow(x)-1);
    df1=ncol(x);
    df2=nrow(x)-ncol(x);
    p=1-probf(f,df1,df2);
    print t2 f df1 df2 p;
  finish;
  use swiss;
  read all var{length Lwidth Rwidth Bmargin Tmargin} into x;
  run hotel;


data a;
set swiss;
  variable="length"; x=length; output;
  variable="Lwidth"; x=Lwidth; output;
  variable="Rwidth"; x=Rwidth; output;
  variable="Bmargin"; x=Bmargin; output;
  variable="Tmargin"; x=Tmargin; output;
  variable="diagonal";x=diagonal; output;
  keep variable x;
run;

proc sort data=a;
  by variable;
run;

proc means data=a noprint;
  by variable;
  var x;
  output out=b n=n mean=xbar var=s2;
run;

DATA c;
set b;
f=finv(0.95,5,95);
RUN;

proc print data=c;
run;

/*95% Confidence Intervals for the means*/
%let p=5;
data d;
  set b;
  t1=tinv(1-0.025,n-1);
  tb=tinv(1-0.025/&p,n-1);
  f=finv(0.95,&p,n-&p);
  loone=xbar-t1*sqrt(s2/n);
  upone=xbar+t1*sqrt(s2/n);
  losim=xbar-sqrt(&p*(n-1)*f*s2/(n-&p)/n);
  upsim=xbar+sqrt(&p*(n-1)*f*s2/(n-&p)/n);
  lobon=xbar-tb*sqrt(s2/n);
  upbon=xbar+tb*sqrt(s2/n);
  run;

proc print data=d;
run;
