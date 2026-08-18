/* Adapted from march 14th.sas (lines 159-170 of upstream) — PROC SURVEYSELECT
   stratified simple random sample. Original data + logic preserved verbatim. */
data pop;  /*가중치는 50,50 */
do id=1 to 1000;
if 1<=id<=500 then group=1;
else if id>=501 then group=2;
output;
end;
run;

proc surveyselect data=pop method=srs n=10 out=strata seed=0409; /*각층에서 10개*/
strata group;
run;
