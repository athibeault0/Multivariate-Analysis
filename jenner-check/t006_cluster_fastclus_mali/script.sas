/*Assignment L14.1: Written by Arielle Thibeault*/

data mali;
input x1-x9;
ident=_n_;
datalines;
7.3 21.5 31.1 14.8 22.7 37.3 42.5 10.1 20.0
7.9 16.0 29.0 15.7 21.6 37.4 37.9 7.9 16.3
14.0 21.9 33.0 15.9 21.3 33.6 40.0 6.9 23.6
8.9 17.2 32.5 12.0 28.4 34.6 40.4 8.7 19.9
7.5 16.3 32.9 12.9 27.2 32.7 43.8 13.2 22.0
12.1 20.6 31.8 12.0 24.8 37.6 37.6 13.4 23.1
9.3 18.9 29.6 14.1 29.0 34.1 36.2 6.7 21.7
13.9 20.0 29.9 15.4 27.0 32.8 40.9 10.5 21.0
47.4 57.4 68.8 58.4 63.8 75.8 78.5 46.8 56.5
52.5 62.2 69.0 56.5 66.4 78.2 83.7 49.3 63.9
53.7 60.7 73.1 54.9 64.0 73.0 83.0 47.3 56.6
52.4 62.2 69.9 57.7 61.4 73.1 78.3 49.4 57.4
46.6 58.7 73.2 58.9 67.0 74.8 78.0 53.7 60.2
51.8 56.2 67.7 57.7 67.4 78.1 80.8 49.4 60.6
52.8 58.5 70.3 53.2 67.1 71.1 81.5 53.6 56.2
50.7 61.2 72.8 55.7 63.1 74.2 83.7 53.2 57.1
86.8 76.8 66.2 84.6 72.1 67.9 61.2 87.0 80.3
88.6 80.0 67.8 82.3 72.5 64.0 61.7 90.4 76.4
91.7 83.0 72.2 87.3 71.1 64.7 56.5 92.1 77.4
91.7 78.0 71.6 83.5 71.3 64.1 58.5 93.2 78.4
90.0 80.4 73.6 81.8 75.8 65.1 61.9 93.7 78.5
91.6 80.2 70.5 81.5 77.5 68.8 58.8 88.5 83.9
86.9 76.6 66.6 87.5 77.1 64.6 61.0 86.2 81.2
89.5 80.1 69.1 84.2 72.8 61.4 59.5 88.0 81.6
;
run;

/**Cluster using Ward's method**/
proc sort data=mali;
by ident;
run;

/*Heirarchical clustering*/
proc cluster data=mali method=ward outtree=clust1;
var x1-x9;
id ident;
run;

/*Dendrogram*/
proc tree data=clust1 horizontal nclusters=6 out=clust2;
id ident;
run;

proc sort data=clust2;
by ident;
run;

/*Combining the two datasets*/
data combine;
merge mali clust2;
by ident;
run;

/*Clusters and ANOVA stats*/
proc glm data=combine;
class cluster;
model x1-x9 = cluster;
means cluster;
run;


/**Cluster using K-means method, K = 4**/
/*mali is already sorted by ident, so we can just get into it*/
proc fastclus data=mali maxclusters=4 replace=random;
var x1-x9;
id ident;
run;

proc fastclus data=mali maxclusters=5 replace=random;
var x1-x9;
id ident;
run;

proc fastclus data=mali maxclusters=6 replace=random;
var x1-x9;
id ident;
run;
