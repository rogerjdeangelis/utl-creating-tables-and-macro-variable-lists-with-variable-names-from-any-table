/* Technique 4 from utl-creating-tables-and-macro-variable-lists-with-variable-names-from-any-table:
   SQL dictionaries (sashelp.vcolumn) - grab variable names of any table into a one-column table */

data class;
  set sashelp.class;
run;quit;

proc sql;
  create
     table sqlDic as
  select
     name
  from
     sashelp.vcolumn
  where
     libname="WORK"
     and memname="CLASS"
;quit;

proc print data=sqlDic;
run;
