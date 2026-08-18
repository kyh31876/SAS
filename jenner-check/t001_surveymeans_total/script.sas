/* Adapted from march 14th.sas (lines 37-54 of upstream) — PROC SURVEYMEANS
   population-total estimate. Original data + logic preserved verbatim;
   only the source is inline here (it already was inline datalines upstream). */
data ex;  /*ex data 생성 */
input id $ y;
cards;
1 33.5
2 32
3 52
4 43
5 40
6 45
7 42.5
8 39
9 41
;
run;

proc surveymeans data=ex total=484; /*total 모집단의수  */
var y;
run;
