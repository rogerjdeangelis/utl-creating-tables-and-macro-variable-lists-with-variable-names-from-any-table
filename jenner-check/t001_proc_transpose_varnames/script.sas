/* Technique 1 from utl-creating-tables-and-macro-variable-lists-with-variable-names-from-any-table:
   proc transpose - grab variable names of any table into a one-column table */

data class;
  set sashelp.class;
run;quit;

proc transpose data=class(obs=1) out=xpoTranspose(drop=col1);
  var _all_;
run;quit;

proc print data=xpoTranspose;
run;
