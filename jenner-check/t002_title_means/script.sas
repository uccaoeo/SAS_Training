title; footnote;  *This clears all title and footnotes;
ods noproctitle; *turns off procedure titles*;
proc means data=sashelp.heart;
	var height weight;
run;

