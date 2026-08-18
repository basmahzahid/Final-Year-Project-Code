/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for the repo's SAS-Studio-imported IMPORT dataset (from the
   fatal-police-shootings-data source referenced in SASStudio/INSTRUCTIONS.txt).
   Only the manner_of_death / threat_level columns OTHERRECODE.sas reads
   are populated here. Pipe-delimited so values with embedded spaces
   ('shot and Tasered') survive intact, matching the values the script's
   WHEN clauses compare against. */
data WORK.IMPORT;
	length manner_of_death $20 threat_level $20;
	infile datalines dlm='|';
	input manner_of_death $ threat_level $;
	datalines;
shot|attack
shot|other
shot|undetermined
shot and Tasered|attack
shot|other
shot|undetermined
shot|attack
shot and Tasered|other
shot|attack
shot|undetermined
;
run;
