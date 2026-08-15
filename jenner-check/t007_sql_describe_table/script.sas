/* Technique 10 from utl-creating-tables-and-macro-variable-lists-with-variable-names-from-any-table:
   proc sql describe table - print the create-table DDL (variable names, types, lengths) of any table */

data class;
  set sashelp.class;
run;quit;

proc sql;
  describe table class;
run;quit;
