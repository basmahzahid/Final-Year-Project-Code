/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the repo's SAS-Studio-imported IMPORT dataset (from the
   fatal-police-shootings-data source referenced in SASStudio/INSTRUCTIONS.txt).
   Only the `state` column STATESRECODE.sas reads is populated here, with
   one state abbreviation from each of the script's five US regions. */
data WORK.IMPORT;
	length state $2;
	input state $;
	datalines;
IL
NY
FL
TX
CA
OH
MA
GA
AZ
OR
;
run;
