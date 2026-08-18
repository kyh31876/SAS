/* Adapted from march 14th.sas (lines 473-480 of upstream) — repeated
   systematic sampling via PROC SURVEYSELECT (rep=10 independent draws of
   n=6). Data + logic preserved verbatim as the author wrote them. */
data pop;
do id=1 to 960;
output;
end;
run;

proc surveyselect data=pop method=sys n=6 rep=10 out=r_systematic seed=0409; /*표본 6을 10번반복*/
run;
