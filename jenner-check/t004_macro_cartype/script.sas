proc print data=sashelp.cars;
where type = "Wagon";
var Type Make Model MSRP;
run;

proc means data=sashelp.cars;
where type = "Wagon";
var MSRP  MPG_Highway;
run;

proc freq data=sashelp.cars;
where type = "Wagon";
tables origin Make;
run;

/* To Make a MACRO VARIABLE */
/* %let CarType=Wagon; */
%let CarType=SUV;
proc print data=sashelp.cars;
where type = "&CarType";
var Type Make Model MSRP;
run;

proc means data=sashelp.cars;
where type = "&CarType";
var MSRP  MPG_Highway;
run;

proc freq data=sashelp.cars;
where type = "&CarType";
