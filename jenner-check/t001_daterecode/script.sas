
data IMPORT; 
set IMPORT; 
day = Day(date); 
run;
data IMPORT; 
set IMPORT; 
month = month(date); 
run;
data IMPORT; 
set IMPORT; 
year = year(date); 
run;


proc print data=IMPORT;
	var date day month year;
run;
