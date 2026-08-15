/* Technique 9 from utl-creating-tables-and-macro-variable-lists-with-variable-names-from-any-table:
   proc sql create table like - create an empty table with the same structure as any table */

data class;
  set sashelp.class;
run;quit;

proc sql;
  create
    table clone like class
;quit;

proc contents data=clone varnum;
run;
