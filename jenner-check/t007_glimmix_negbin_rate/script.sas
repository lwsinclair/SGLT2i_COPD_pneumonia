***Annual rate of severe COPD exacerbation — negative-binomial mixed model;
/* Adapted from "Analytic Code_20260409_V2.sas" (annual-rate block, lines 466-528).
   The source reads OUTCOME.copdex_S_anual_final via an external libname; a small
   synthetic person-year cohort with the same shape (ID exposure fu copdex_sum
   censor_type) is supplied inline. The PROC SUMMARY and the PROC GLIMMIX
   negative-binomial random-intercept model are the author's, unchanged. */
data copdex_S_anual_final;
INPUT ID exposure fu copdex_sum censor_type;
fu_yr = fu / 365;
fu_mo = fu / 30;
log_fu = log(fu_yr);
uniq_id= _N_;
DATALINES;
1 0 362 3 2
1 0 129 3 2
2 0 280 3 2
2 0 194 1 2
2 0 215 1 2
3 0 269 3 2
3 0 254 1 2
4 0 158 1 2
4 0 207 0 3
5 0 290 1 3
5 0 347 4 2
5 0 153 1 2
6 0 329 0 2
7 0 141 4 1
8 0 227 1 1
9 0 350 0 3
9 0 282 2 1
10 0 265 3 2
11 0 184 1 3
11 0 243 1 1
11 0 172 2 1
12 0 336 2 2
12 0 282 1 2
12 0 171 4 2
13 0 326 2 2
13 0 206 1 1
14 0 150 1 2
14 0 142 0 2
14 0 152 1 3
15 0 359 2 2
15 0 231 3 2
15 0 186 1 3
16 1 153 2 2
16 1 164 3 3
16 1 320 3 3
17 1 127 0 2
17 1 235 0 2
17 1 356 2 1
18 1 181 1 2
18 1 156 2 2
18 1 290 1 2
19 1 304 0 2
20 1 365 2 1
20 1 351 1 2
20 1 223 3 2
21 1 349 2 1
21 1 187 0 2
22 1 254 0 2
23 1 314 0 1
23 1 123 1 3
23 1 288 0 2
24 1 333 1 1
25 1 280 2 2
26 1 182 2 2
26 1 260 1 1
26 1 241 1 2
27 1 270 2 2
27 1 288 0 2
28 1 278 1 2
28 1 352 0 2
28 1 141 3 1
29 1 256 1 1
29 1 288 0 2
29 1 179 0 1
30 1 281 2 2
30 1 123 1 2
30 1 238 1 3
;
run;

***fu_yr sum by exposure;
proc summary nway data= copdex_S_anual_final;
var fu_yr;
CLASS exposure;
output out= A sum=fu_yr_sum;
run;
proc print data=  A (obs=50 );
run;

/*Relative Incidence Rates — crude: NB mixed model*/
proc glimmix data =copdex_S_anual_final method=quadrature (  qpoints=5)  empirical=classical ;
class ID exposure(ref='0') ;
model copdex_sum= exposure
/ dist=negbin link=log solution offset=log_fu ddfm=residual;
random int /subject = ID ;
lsmeans  exposure  / diff cl;
run;
