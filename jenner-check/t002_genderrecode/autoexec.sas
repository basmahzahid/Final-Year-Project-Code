/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the repo's SAS-Studio-imported IMPORT dataset (from the
   fatal-police-shootings-data source referenced in SASStudio/INSTRUCTIONS.txt).
   Only the `gender` column GENDERRECODE.sas reads is populated here. */
data WORK.IMPORT;
	length gender $1;
	input gender $;
	datalines;
M
F
M
U
F
M
M
F
U
M
;
run;
