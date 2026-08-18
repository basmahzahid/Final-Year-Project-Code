/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the repo's SAS-Studio-imported IMPORT dataset (from the
   fatal-police-shootings-data source referenced in SASStudio/INSTRUCTIONS.txt).
   Only the `armed` column RECODECATEGORY1.sas reads is populated here,
   with one value from each of the script's weapon-category buckets. */
data WORK.IMPORT;
	length armed $30;
	infile datalines dlm='|';
	input armed $;
	datalines;
unarmed
toy weapon
undetermined
claimed to be armed
wasp spray
gun
baseball bat
walking stick
vehicle
machete
;
run;
