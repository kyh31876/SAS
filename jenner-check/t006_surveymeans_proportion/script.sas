/* Adapted from 중간_solution.sas (midterm solutions, problem 9) — stratified
   proportion estimation via PROC SURVEYMEANS with inverse-probability
   weights. Data + logic preserved verbatim as the author wrote them. */
data data9;
input sex $ y @@;
cards;
M 1 M 1 M 1 M 1 M 1
M 0 M 0 M 0 M 0 M 0
M 0 M 0 M 0 M 0 M 0
F 1 F 1 F 0 F 0 F 0
F 0 F 0 F 0 F 0 F 0
F 0 F 0 F 0 F 0 F 0
F 0 F 0 F 0 F 0 F 0
;
run;

data strata_prop2;
set data9;
if sex='M' then prob=15/70;
else if sex='F' then prob=20/80;
w=1/prob;
run;

data strata_total;
input sex $ _total_;
cards;
M 70
F 80
;
run;

proc surveymeans data=strata_prop2 total=strata_total;
var y;
strata sex;
weight w;
run;
