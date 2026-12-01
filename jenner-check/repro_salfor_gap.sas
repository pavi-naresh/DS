/* SALFOR from project_telecom.sas, with sales amounts that fall between the ranges. */
data sales;
  input sales_amt;
  format sales_amt dollar10.2;
  datalines;
99.99
100.00
500.00
500.50
501.00
800.00
800.50
801.00
;
run;

proc format;
  value salfor_orig
    0-<100='FAIR'
    100-500='NORMAL'
    501-800='GOOD'
    801-high='EXCELENT';
  value salfor_fixed
    0-<100='FAIR'
    100-<501='NORMAL'
    501-<801='GOOD'
    801-high='EXCELENT';
run;

data cmp;
  set sales;
  orig  = put(sales_amt, salfor_orig.);
  fixed = put(sales_amt, salfor_fixed.);
run;

proc print data=cmp noobs;
  var sales_amt orig fixed;
run;
