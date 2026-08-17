/* Adapted from PROJECT_GROUP03_CODE.sas (HOLT exponential smoothing block). */
/* Same inline-DATALINES substitution as the other bundles here: a 30-row sample of  */
/* the repo's own "APPLE STOCK PRICE RAW DATA.csv" (Delhi apple-commodity prices),   */
/* in place of the interactive SAS Studio import the original script depended on.    */
data WORK.GROUP03;
	length States $10 Commodity $10;
	informat TIME date9.;
	format TIME date9.;
	input TIME States $ Commodity $ Price;
	datalines;
25DEC2018 Delhi Apple 6500
27DEC2018 Delhi Apple 8000
28DEC2018 Delhi Apple 8250
02JAN2019 Delhi Apple 8000
25FEB2019 Delhi Apple 4120
23MAR2019 Delhi Apple 4333
09APR2019 Delhi Apple 6767
18APR2019 Delhi Apple 6767
02MAY2019 Delhi Apple 6767
10MAY2019 Delhi Apple 6767
06JUN2019 Delhi Apple 6840
19JUN2019 Delhi Apple 5167
20JUN2019 Delhi Apple 5167
21JUN2019 Delhi Apple 5167
22JUN2019 Delhi Apple 5167
25JUN2019 Delhi Apple 5000
09JUL2019 Delhi Apple 5367
10JUL2019 Delhi Apple 5367
11JUL2019 Delhi Apple 5367
12JUL2019 Delhi Apple 5367
13JUL2019 Delhi Apple 5367
02DEC2019 Delhi Apple 5140
03DEC2019 Delhi Apple 5140
04DEC2019 Delhi Apple 5140
06DEC2019 Delhi Apple 5140
10DEC2019 Delhi Apple 4015
11DEC2019 Delhi Apple 5140
12DEC2019 Delhi Apple 5140
13DEC2019 Delhi Apple 5140
24DEC2019 Delhi Apple 4225
;
run;

/* EXPONENTIAL SMOOTHING */
ods noproctitle;
title "HOLT exponential smoothing";
proc sort data=WORK.GROUP03 out=Work.preProcessedData;
	by TIME;
run;

proc esm data=Work.preProcessedData back=0 lead=12;
	id TIME interval=day;
	forecast Price / alpha=0.05 model=linear transform=none;
run;

proc delete data=Work.preProcessedData;
run;
