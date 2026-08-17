/* Adapted from PROJECT_GROUP03_CODE.sas (random walk forecasting block). */
/* The repo's script imports "APPLE STOCK PRICE RAW DATA.csv" (Delhi apple-commodity  */
/* prices) via SAS Studio's interactive import wizard, which isn't captured in the    */
/* .sas file itself. This DATA step reproduces that import as an inline DATALINES     */
/* sample of the same 30 rows from the repo's CSV, keyed on a TIME date variable, so  */
/* the PROC SORT / PROC ARIMA logic below is unmodified from the original script.     */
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

/* random walk model */
ods noproctitle;
title "Random walk forecasting";
proc sort data=WORK.GROUP03 out=Work.preProcessedData;
	by TIME;
run;

proc arima data=Work.preProcessedData;
	identify var=Price(1);
	estimate noint method=CLS;
	forecast lead=12 back=0 alpha=0.05 id=TIME interval=day;
	run;
quit;

proc delete data=Work.preProcessedData;
run;
