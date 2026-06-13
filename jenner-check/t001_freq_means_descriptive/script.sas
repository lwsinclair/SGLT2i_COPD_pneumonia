***Primary outcome: Severe COPD exacerbation — descriptive summary;
/* Adapted from "Analytic Code_20260409_V2.sas" (Severe COPD block, lines 4-18).
   The source reads OUTCOME.first_S_COPDEX_final via an external libname that is
   not part of the repository; a small synthetic cohort with the same column
   shape (ID exposure fu fu_yr fu_mo outcome censor_type) is supplied inline so
   the PROC FREQ and PROC MEANS logic runs unchanged. */
DATA COX_severe_first;
INPUT ID exposure fu fu_yr fu_mo outcome censor_type;
log_fu = log(fu_yr);
DATALINES;
1 0 2679 7.3397 89.3 1 1
2 0 1186 3.2493 39.5333 1 1
3 0 631 1.7288 21.0333 0 3
4 0 2293 6.2822 76.4333 1 1
5 0 1788 4.8986 59.6 1 1
6 0 443 1.2137 14.7667 1 1
7 0 2129 5.8329 70.9667 0 3
8 0 874 2.3945 29.1333 0 3
9 0 2292 6.2795 76.4 0 2
10 0 2473 6.7753 82.4333 1 1
11 0 86 0.2356 2.8667 0 2
12 0 1791 4.9068 59.7 0 2
13 0 941 2.5781 31.3667 0 2
14 0 478 1.3096 15.9333 1 1
15 0 456 1.2493 15.2 0 2
16 0 2532 6.937 84.4 1 1
17 0 237 0.6493 7.9 0 3
18 0 571 1.5644 19.0333 0 2
19 0 382 1.0466 12.7333 0 3
20 0 2593 7.1041 86.4333 0 2
21 1 2424 6.6411 80.8 0 2
22 1 247 0.6767 8.2333 0 2
23 1 386 1.0575 12.8667 0 2
24 1 1616 4.4274 53.8667 0 3
25 1 1554 4.2575 51.8 1 1
26 1 1515 4.1507 50.5 0 2
27 1 2859 7.8329 95.3 0 3
28 1 2660 7.2877 88.6667 1 1
29 1 1062 2.9096 35.4 1 1
30 1 1614 4.4219 53.8 0 3
31 1 2878 7.8849 95.9333 0 3
32 1 1388 3.8027 46.2667 0 2
33 1 998 2.7342 33.2667 0 2
34 1 1703 4.6658 56.7667 0 2
35 1 2383 6.5288 79.4333 0 2
36 1 930 2.5479 31.0 0 2
37 1 2693 7.3781 89.7667 0 2
38 1 631 1.7288 21.0333 0 3
39 1 2267 6.211 75.5667 0 3
40 1 1814 4.9699 60.4667 0 2
;
run;

/*1_censor type*/
PROC FREQ DATA= COX_severe_first;
TABLES censor_type*exposure / OUT= CD_OO_oxa_FREQ;
RUN;

/*2_censor time*/
proc means data = COX_severe_first;
var fu_mo;
class exposure;
RUN;
