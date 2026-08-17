/* Adapted from PROJECT_GROUP03_CODE.sas (BOX-JENKINS MODEL block, the project's  */
/* namesake technique). Same inline-DATALINES substitution as the other bundles   */
/* here, standing in for the interactive SAS Studio CSV import.                   */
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

/* BOX-JENKINS MODEL */
ods noproctitle;
title "BOX-JENKINS FORECASTING MODEL FOR APPLE STOCK PRICE PREDICTION";
proc sort data=WORK.GROUP03 out=Work.preProcessedData;
	by TIME;
run;

proc arima data=Work.preProcessedData;
	identify var=Price(1) outcov=work.outcov0001;
	estimate method=ML outest=work.outest0001 outstat=work.outstat0001
		outmodel=work.outmodel0001;
	forecast lead=12 back=0 alpha=0.05 id=TIME interval=day;
	outlier;
	run;
quit;

proc delete data=Work.preProcessedData;
run;
