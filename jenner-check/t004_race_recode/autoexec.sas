/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the repo's SAS-Studio-imported IMPORT dataset (from the
   fatal-police-shootings-data source referenced in SASStudio/INSTRUCTIONS.txt).
   Only the `race` column RACE_RECODE.sas reads is populated here, using
   the single-letter codes (W/B/N/A/H/O) the source dataset uses. */
data WORK.IMPORT;
	length race $1;
	input race $;
	datalines;
W
B
N
A
H
O
W
B
H
A
;
run;
