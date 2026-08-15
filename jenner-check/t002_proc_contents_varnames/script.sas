/* Technique 2 from utl-creating-tables-and-macro-variable-lists-with-variable-names-from-any-table:
   proc contents - grab variable names of any table into a one-column table */

data class;
  set sashelp.class;
run;quit;

proc contents data=class out=xpocon (keep=name);
run;quit;

proc print data=xpocon;
run;
