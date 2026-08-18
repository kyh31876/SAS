/* Adapted from march 14th.sas (lines 212-241 of upstream) — stratified
   PROC SURVEYMEANS with inverse-probability weights across three strata.
   Data + logic preserved verbatim as the author wrote them. */
data st1;
input area $ y@@;
cards;
A 35 A 43 A 39 A 28 A 28 A 29 A 25 A 38 A 27 B 27 B 15 B 4 B 41 B 30 C 8 C 14 C 12 C 15 C 30 C 32 C 21 C 20 C 11 C 24
;
run;

data st2;
set st1;
if area ='A' then prob=10/150;
else if area='B' then prob = 5/60;
else if area='C' then prob = 10/90;
w=1/prob;
run;

data st_total; /*모집단 만들기 */
input area $ _total_; /*total 은 __ 를 앞과뒤에 써야됨 */
cards;
A 150
B 60
C 90
;
run;

proc surveymeans data=st2  total=st_total;
var y;
strata area;
weight w;
run;
