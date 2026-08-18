/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the repo's SAS-Studio-imported IMPORT dataset (from the
   fatal-police-shootings-data source referenced in SASStudio/INSTRUCTIONS.txt).
   Only the `date` column DATARECODE.sas actually reads is populated here,
   as a real SAS date value the way PROC IMPORT would have produced it. */
data IMPORT;
	length date_txt $10;
	input date_txt $;
	date = input(date_txt, mmddyy10.);
	format date mmddyy10.;
	drop date_txt;
	datalines;
2/1/2015
3/1/2015
4/1/2015
5/1/2015
6/1/2015
7/1/2015
8/1/2015
9/1/2015
10/1/2015
11/1/2015
12/1/2015
1/2/2015
;
run;
