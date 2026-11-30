/* Mock rows standing in for the MIS445 Telco workbook that PROC IMPORT read */
data WORK.IMPORT;
	input CHURN AGE TENURE GENDER ED INCOME;
	datalines;
1 34 39 0 4 142
0 23 3 1 5 94
1 67 8 0 5 112
0 30 14 1 2 26
1 70 34 1 2 62
0 59 48 0 5 106
1 51 32 0 2 141
0 54 39 0 3 99
1 51 25 1 4 93
1 29 30 1 3 31
0 48 36 1 3 57
1 31 9 1 2 132
0 41 56 1 5 70
1 25 8 0 3 80
0 30 38 1 1 30
0 24 37 1 1 102
0 28 53 0 3 69
1 37 18 1 4 60
0 19 47 0 4 63
0 70 47 1 5 44
1 32 55 0 1 35
0 66 22 0 5 30
0 56 32 1 1 51
0 37 53 0 4 71
0 45 63 0 2 127
1 60 55 0 4 68
0 35 33 0 5 73
0 45 34 0 3 33
1 39 15 1 1 146
0 46 27 0 3 95
0 70 41 1 5 75
1 62 35 1 4 147
0 36 25 0 4 52
0 36 8 0 4 140
1 43 28 0 2 60
0 35 15 1 4 76
0 31 21 1 5 140
1 47 4 0 1 48
0 35 18 0 3 40
1 52 2 1 3 39
0 53 59 1 2 99
1 67 63 1 1 39
1 58 47 1 4 133
0 31 39 1 4 50
0 29 48 0 2 58
0 40 34 0 2 21
0 26 70 0 4 143
1 52 32 1 3 111
0 30 1 0 5 100
0 48 40 1 5 133
1 35 47 1 2 130
0 28 23 1 3 70
1 41 12 0 4 65
0 42 42 0 3 25
1 52 12 1 1 60
0 50 10 0 2 142
0 66 29 1 4 80
0 64 29 1 3 78
0 53 68 1 4 149
1 39 37 1 4 23
;
run;

PROC FREQ;
	TABLES CHURN;
RUN;

PROC REG;
	MODEL CHURN = AGE TENURE GENDER ED INCOME;
RUN;

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sort data=WORK.IMPORT out=_HistogramTaskData;
	by churn;
run;

proc sgplot data=_HistogramTaskData;
	by churn;
	histogram age /;
	yaxis grid;
run;

ods graphics / reset;

proc datasets library=WORK noprint;
	delete _HistogramTaskData;
	run;

PROC CONTENTS DATA=WORK.IMPORT; RUN;
