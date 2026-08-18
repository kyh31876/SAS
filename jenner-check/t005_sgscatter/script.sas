/* Adapted from march 14th.sas (lines 317-327 of upstream) — PROC SGSCATTER
   over the author's sample data. Data + logic preserved verbatim. */
data ex7_1;
input id number @@;
cards;
1 122.2 2 3.2 3 98.6 4 137.5 5 73.6 6 69.2 7 207.2 8 36.5 9 149.2 10 14.1
11 0.8 12 60 13 69.1 14 25.4 15 128.5 16 146.4 17 104.8 18 450.5 19 282.4 20 90.7
;
run;

proc sgscatter data=ex7_1;
plot number*id;
run;
