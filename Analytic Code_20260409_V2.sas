
***Primary outcome: Severe COPD exacerbation;
/*Analysis*/
DATA COX_severe_first;
set OUTCOME.first_S_COPDEX_final  ;
log_fu = log(fu_yr);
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
proc means data=COX_severe_first  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
run;

proc tabulate data=COX_severe_first ;
class exposure;
var fu fu_mo fu_yr;
table (fu fu_mo fu_yr )*(n mean*f=6.1 std*f=6.1 median*f=6.1 min*f=6.1  max*f=6.1), exposure/misstext = "0" ;
run;

/*3_event number*/
PROC FREQ DATA= COX_severe_first ;
TABLES OUTCOME *exposure/ OUT= tt;
RUN;

/*4_person year*/
proc sql;
    select exposure, sum(fu_yr) as sum_py
    from COX_severe_first
    group by exposure;
quit;

/*5_Rate  estimates crude*/
proc genmod data = COX_severe_first;
class exposure ;
model outcome= exposure /  dist=poisson offset=log_fu;
lsmeans exposure  / ilink   cl;
run;

/*6_COX analysis*/
***crude;
PROC PHREG data = COX_severe_first ;
class exposure (ref='0') ;
MODEL fu_yr*outcome(0) =exposure /RISKLIMITS;
run;

***7_fig_crude;
proc format;
value exposuref  0 =  'DPP-4i'  1 =   'SGLT2i';
run;
ODS HTML;
ODS GRAPHICS ON;
ODS TRACE ON;
PROC LIFETEST data = COX_severe_first
METHOD=KM 
PLOTS=survival (NOCENSOR TEST ATRISK(outside)=0 to 8 by 1)
TIMELIST=1,2,3,4,5;  
FORMAT exposure exposuref.;
LABEL fu_yr= "Years Since Drug Initiation" exposure= "Exposure";
TIME fu_yr*outcome(0);
STRATA exposure;
run;
ODS TRACE OFF;
ODS GRAPHICS OFF;





***Primary outcome: Severe pneumonia;
/*Analysis*/
DATA COX_pneumonia_first;
set OUTCOME.first_S_PNEUMONIAEX_final  ;
log_fu = log(fu_yr);
run;

/*1_censor type*/
PROC FREQ DATA= COX_pneumonia_first;
TABLES censor_type*exposure / OUT= CD_OO_oxa_FREQ;
RUN;

/*2_censor time*/
proc means data = COX_pneumonia_first;
var fu_mo;
class exposure;
RUN;
proc means data=COX_pneumonia_first  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
run;
proc means data=COX_pneumonia_first  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
class exposure;
run;

proc tabulate data=COX_pneumonia_first ;
class exposure;
var fu fu_mo fu_yr;
table (fu fu_mo fu_yr )*(n mean*f=6.1 std*f=6.1 median*f=6.1 min*f=6.1  max*f=6.1), exposure/misstext = "0" ;
run;


/*3_event number*/
PROC FREQ DATA= COX_pneumonia_first ;
TABLES OUTCOME *exposure/ OUT= tt;
RUN;

/*4_person year*/
proc sql;
    select exposure, sum(fu_yr) as sum_py
    from COX_pneumonia_first
    group by exposure;
quit;

/*5_Rate  estimates crude*/
proc genmod data = COX_pneumonia_first;
class exposure ;
model outcome= exposure /  dist=poisson offset=log_fu;
lsmeans exposure  / ilink   cl;
run;

/*6_COX analysis*/
***crude;
PROC PHREG data = COX_pneumonia_first ;
class exposure (ref='0') ;
MODEL fu_yr*outcome(0) =exposure /RISKLIMITS;
run;

***fig_crude;
proc format;
value exposuref  0 =  'DPP-4i'  1 =   'SGLT2i';
run;
ODS HTML;
ODS GRAPHICS ON;
ODS TRACE ON;
PROC LIFETEST data = COX_pneumonia_first
METHOD=KM 
PLOTS=survival (NOCENSOR TEST ATRISK(outside)=0 to 8 by 1)
TIMELIST=1,2,3,4,5;  
FORMAT exposure exposuref.;
LABEL fu_yr= "Years Since Drug Initiation" exposure= "exposure";
TIME fu_yr*outcome(0);
STRATA exposure;
run;
ODS TRACE OFF;
ODS GRAPHICS OFF;




***Secondary outcomes: Moderate-to-severe COPD exacerbation;
/*Analysis*/
DATA COX_SM_first;
set OUTCOME.first_SM_COPDEX_final  ;
log_fu = log(fu_yr);
run;

/*1_censor type*/
PROC FREQ DATA= COX_SM_first;
TABLES censor_type*exposure / OUT= CD_OO_oxa_FREQ;
RUN;

/*2_censor time*/
proc means data = COX_SM_first;
var fu_mo;
class exposure;
RUN;
proc means data=COX_SM_first  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
run;
proc tabulate data=COX_SM_first ;
class exposure;
var fu fu_mo fu_yr;
table (fu fu_mo fu_yr )*(n mean*f=6.1 std*f=6.1 median*f=6.1 min*f=6.1  max*f=6.1), exposure/misstext = "0" ;
run;

/*3_event number*/
PROC FREQ DATA= COX_SM_first ;
TABLES OUTCOME *exposure/ OUT= tt;
RUN;

/*4_person year*/
proc sql;
    select exposure, sum(fu_yr) as sum_py
    from COX_SM_first
    group by exposure;
quit;

/*5_Rate  estimates crude*/
proc genmod data = COX_SM_first;
class exposure ;
model outcome= exposure /  dist=poisson offset=log_fu;
lsmeans exposure  / ilink   cl;
run;


/*6_COX analysis*/
***crude;
PROC PHREG data = COX_SM_first ;
class exposure (ref='0') ;
MODEL fu_yr*outcome(0) =exposure /RISKLIMITS;
run;

***7_fig_crude;
proc format;
value exposuref  0 =  'DPP-4i'  1 =   'SGLT2i';
run;
ODS HTML;
ODS GRAPHICS ON;
ODS TRACE ON;
PROC LIFETEST data = COX_SM_first
METHOD=KM 
PLOTS=survival (NOCENSOR TEST ATRISK(outside)=0 to 8 by 1)
TIMELIST=1,2,3,4,5;  
FORMAT exposure exposuref.;
LABEL fu_yr= "Years Since Drug Initiation" exposure= "exposure";
TIME fu_yr*outcome(0);
STRATA exposure;
run;
ODS TRACE OFF;
ODS GRAPHICS OFF;






***Secondary outcomes: Moderate COPD exacerbation;
/*Analysis*/
DATA COX_moderate_first;
set OUTCOME.first_M_COPDEX_final  ;
log_fu = log(fu_yr);
run;

/*1_censor type*/
PROC FREQ DATA= COX_moderate_first;
TABLES censor_type*exposure / OUT= CD_OO_oxa_FREQ;
RUN;

/*2_censor time*/
proc means data = COX_moderate_first;
var fu_mo;
class exposure;
RUN;
proc means data=COX_moderate_first  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
run;
proc tabulate data=COX_moderate_first ;
class exposure;
var fu fu_mo fu_yr;
table (fu fu_mo fu_yr )*(n mean*f=6.1 std*f=6.1 median*f=6.1 min*f=6.1  max*f=6.1), exposure/misstext = "0" ;
run;

/*3_event number*/
PROC FREQ DATA= COX_moderate_first ;
TABLES OUTCOME *exposure/ OUT= tt;
RUN;

/*4_person year*/
proc sql;
    select exposure, sum(fu_yr) as sum_py
    from COX_moderate_first
    group by exposure;
quit;

/*5_Rate  estimates crude*/
proc genmod data = COX_moderate_first;
class exposure ;
model outcome= exposure /  dist=poisson offset=log_fu;
lsmeans exposure  / ilink   cl;
run;

/*6_COX analysis*/
***crude;
PROC PHREG data = COX_moderate_first ;
class exposure (ref='0') ;
MODEL fu_yr*outcome(0) =exposure /RISKLIMITS;
run;

***7_fig_crude;
proc format;
value exposuref  0 =  'DPP-4i'  1 =   'SGLT2i';
run;
ODS HTML;
ODS GRAPHICS ON;
ODS TRACE ON;
PROC LIFETEST data = COX_moderate_first
METHOD=KM 
PLOTS=survival (NOCENSOR TEST ATRISK(outside)=0 to 8 by 1)
TIMELIST=1,2,3,4,5;  
FORMAT exposure exposuref.;
LABEL fu_yr= "Years Since Drug Initiation" exposure= "exposure";
TIME fu_yr*outcome(0);
STRATA exposure;
run;
ODS TRACE OFF;
ODS GRAPHICS OFF;






***Secondary outcomes: All-cause mortality;
/*Analysis*/
DATA COX_death_first;
set OUTCOME.first_DEATH_final  ;
log_fu = log(fu_yr);
run;

/*1_censor type*/
PROC FREQ DATA= COX_death_first;
TABLES censor_type*exposure / OUT= OO_oxa_FREQ;
RUN;

/*2_censor time*/
proc means data = COX_death_first;
var fu_mo;
class exposure;
RUN;
proc means data=COX_death_first  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
run;
proc tabulate data=COX_death_first ;
class exposure;
var fu fu_mo fu_yr;
table (fu fu_mo fu_yr )*(n mean*f=6.1 std*f=6.1 median*f=6.1 min*f=6.1  max*f=6.1), exposure/misstext = "0" ;
run;

/*3_event number*/
PROC FREQ DATA= COX_death_first ;
TABLES OUTCOME *exposure/ OUT= tt;
RUN;

/*4_person year*/
proc sql;
    select exposure, sum(fu_yr) as sum_py
    from COX_death_first
    group by exposure;
quit;

/*5_Rate  estimates crude*/
proc genmod data = COX_death_first;
class exposure ;
model outcome= exposure /  dist=poisson offset=log_fu;
lsmeans exposure  / ilink   cl;
run;

/*6_COX analysis*/
***crude;
PROC PHREG data = COX_death_first ;
class exposure (ref='0') ;
MODEL fu_yr*outcome(0) =exposure /RISKLIMITS;
run;

***7_fig_crude;
proc format;
value exposuref  0 =  'DPP-4i'  1 =   'SGLT2i';
run;
ODS HTML;
ODS GRAPHICS ON;
ODS TRACE ON;
PROC LIFETEST data = COX_death_first
METHOD=KM 
PLOTS=survival (NOCENSOR TEST ATRISK(outside)=0 to 8 by 1)
TIMELIST=1,2,3,4,5;  
FORMAT exposure exposuref.;
LABEL fu_yr= "Years Since Drug Initiation" exposure= "exposure";
TIME fu_yr*outcome(0);
STRATA exposure;
run;
ODS TRACE OFF;
ODS GRAPHICS OFF;




***Secondary outcomes: Respiratory-related mortality;
/*Analysis*/
DATA first_R_DEATH_final;
set OUTCOME.first_R_DEATH_final  ;
log_fu = log(fu_yr);
run;

/*1_censor type*/
PROC FREQ DATA= first_R_DEATH_final;
TABLES censor_type*exposure / OUT= OO_oxa_FREQ;
RUN;

/*2_censor time*/
proc means data = first_R_DEATH_final;
var fu_mo;
class exposure;
RUN;
proc means data=first_R_DEATH_final  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
run;
proc tabulate data=first_R_DEATH_final ;
class exposure;
var fu fu_mo fu_yr;
table (fu fu_mo fu_yr )*(n mean*f=6.1 std*f=6.1 median*f=6.1 min*f=6.1  max*f=6.1), exposure/misstext = "0" ;
run;

/*3_event number*/
PROC FREQ DATA= first_R_DEATH_final ;
TABLES OUTCOME *exposure/ OUT= tt;
RUN;

/*4_person year*/
proc sql;
    select exposure, sum(fu_yr) as sum_py
    from first_R_DEATH_final
    group by exposure;
quit;

/*5_Rate  estimates crude*/
proc genmod data = first_R_DEATH_final;
class exposure ;
model outcome= exposure /  dist=poisson offset=log_fu;
lsmeans exposure  / ilink   cl;
run;

/*6_COX analysis*/
***crude;
PROC PHREG data = first_R_DEATH_final COVSANDWICH;
class exposure (ref='0') ;
MODEL fu_yr*outcome(0) =exposure /RISKLIMITS;
run;

***7_fig_crude;
proc format;
value exposuref  0 =  'DPP-4i'  1 =   'SGLT2i';
run;
ODS HTML;
ODS GRAPHICS ON;
ODS TRACE ON;
PROC LIFETEST data = first_R_DEATH_final
METHOD=KM 
PLOTS=survival (NOCENSOR TEST ATRISK(outside)=0 to 8 by 1)
TIMELIST=1,2,3,4,5;  
FORMAT exposure exposuref.;
LABEL fu_yr= "Years Since Drug Initiation" exposure= "exposure";
TIME fu_yr*outcome(0);
STRATA exposure;
run;
ODS TRACE OFF;
ODS GRAPHICS OFF;




***Secondary outcomes: Annual rate of severe COPD exacerbation;
/*Analysis*/
data   copdex_S_anual_final;
SET  outcome.copdex_S_anual_final  ;
fu_yr = fu / 365;
fu_mo = fu / 30;
log_fu = log(fu_yr);
uniq_id= _N_;
run;

/*censor type*/
PROC FREQ DATA= copdex_S_anual_final;
TABLES censor_type*exposure / OUT= OO_oxa_FREQ;
RUN;

/*censor time*/
proc means data = copdex_S_anual_final;
var fu_mo;
class exposure;
RUN;
proc means data=copdex_S_anual_final  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
run;
proc tabulate data=copdex_S_anual_final ;
class exposure;
var fu fu_mo fu_yr;
table (fu fu_mo fu_yr )*(n mean*f=6.1 std*f=6.1 median*f=6.1 min*f=6.1  max*f=6.1), exposure/misstext = "0" ;
run;

***fu_yr & copdex_sum;
proc summary nway data= copdex_S_anual_final;
var fu_yr;
CLASS exposure;
output out= A sum=fu_yr_sum;
run;
proc print data=  A (obs=50 );
run;

proc summary nway data= copdex_S_anual_final;
var copdex_sum;
CLASS exposure;
output out= B sum=copdex_sum;
run;
proc print data=  B (obs=50 );
run;

***Rate  estimates: NB;
proc genmod data = copdex_S_anual_final;
class exposure ;
model copdex_sum= exposure /  dist=NB offset=log_fu;
lsmeans exposure  / ilink   cl;
run;

/*Relative Incidence Rates*/
***crude: NB;
proc glimmix data =copdex_S_anual_final method=quadrature (  qpoints=5)  empirical=classical ;
class ID exposure(ref='0') ;
model copdex_sum= exposure 
/ dist=negbin link=log solution offset=log_fu ddfm=residual;
random int /subject = ID ;
lsmeans  exposure  / diff cl;
run;

DATA test1;
INPUT Individual_type1 Individual_type2 esti lowerCI upperCI;
CARDS;
1 0 -0.5143 -0.6738 -0.3548 
;
DATA exp1;
set test1;
EXP_esti=EXP(esti);
EXP_lowerCI= EXP(lowerCI);
EXP_UpperCI= EXP(upperCI);
run;
proc print data=exp1 (obs=50);
run;




***Secondary outcomes: Annual rate of moderate-to-severe COPD exacerbation;
/*Analysis*/
data   copdex_SM_anual_final;
SET  outcome.copdex_SM_anual_final  ;
fu_yr = fu / 365;
fu_mo = fu / 30;
log_fu = log(fu_yr);
uniq_id= _N_;
run;
proc print data=  copdex_SM_anual_final (obs=50 );
run;

/*censor type*/
PROC FREQ DATA= copdex_SM_anual_final;
TABLES censor_type*exposure / OUT= OO_oxa_FREQ;
RUN;

/*censor time*/
proc means data = copdex_SM_anual_final;
var fu_mo;
class exposure;
RUN;
proc means data=copdex_SM_anual_final  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
run;
proc tabulate data=copdex_SM_anual_final ;
class exposure;
var fu fu_mo fu_yr;
table (fu fu_mo fu_yr )*(n mean*f=6.1 std*f=6.1 median*f=6.1 min*f=6.1  max*f=6.1), exposure/misstext = "0" ;
run;

***fu_yr & copdex_SMum;
proc summary nway data= copdex_SM_anual_final;
var fu_yr;
CLASS exposure;
output out= A sum=fu_yr_sum;
run;
proc print data=  A (obs=50 );
run;

proc summary nway data= copdex_SM_anual_final;
var copdex_SMum;
CLASS exposure;
output out= B sum=copdex_SMum;
run;
proc print data=  B (obs=50 );
run;

***Rate  estimates: NB;
proc genmod data = copdex_SM_anual_final;
class exposure ;
model copdex_SMum= exposure /  dist=NB offset=log_fu;
lsmeans exposure  / ilink   cl;
run;

/*Relative Incidence Rates*/
***crude: NB;
***2- NB 卡方 / DF=0.36;
/*Pearson χ2 統計量或 Deviance χ2 統計量與其自由度相比。如果該比例遠大於 1，通常表示存在過度離散*/
proc glimmix data =copdex_SM_anual_final method=quadrature (  qpoints=5)  empirical=classical ;
class ID exposure(ref='0') ;
model copdex_SMum= exposure 
/ dist=negbin link=log solution offset=log_fu ddfm=residual;
random int /subject = ID ;
lsmeans  exposure  / diff cl;
run;

DATA test1;
INPUT Individual_type1 Individual_type2 esti lowerCI upperCI;
CARDS;
1 0 -0.3369   -0.4454 -0.2285 
;
DATA exp1;
set test1;
EXP_esti=EXP(esti);
EXP_lowerCI= EXP(lowerCI);
EXP_UpperCI= EXP(upperCI);
run;
proc print data=exp1 (obs=50);
run;





***Secondary outcomes: Annual rate of moderate COPD exacerbation;
/*Analysis*/
data   copdex_M_anual_final;
SET  OUTCOME2.copdex_M_anual_final  ;
fu_yr = fu / 365;
fu_mo = fu / 30;
log_fu = log(fu_yr);
uniq_id= _N_;
run;

/*censor type*/
PROC FREQ DATA= copdex_M_anual_final;
TABLES censor_type*exposure / OUT= OO_oxa_FREQ;
RUN;


/*censor time*/
proc means data = copdex_S_anual_final;
var fu_mo;
class exposure;
RUN;
proc means data=copdex_S_anual_final  min p1 p5 p10 q1 median q3 p90 p95 p99 max;
var fu_mo ;
output out=b  mean = t_amt_mean ;
class exposure;
run;
proc tabulate data=copdex_S_anual_final ;
class exposure;
var fu fu_mo fu_yr;
table (fu fu_mo fu_yr )*(n mean*f=6.1 std*f=6.1 median*f=6.1 min*f=6.1  max*f=6.1), exposure/misstext = "0" ;
run;

***fu_yr & copdex_Mum;
proc summary nway data= copdex_M_anual_final;
var fu_yr;
CLASS exposure;
output out= A sum=fu_yr_sum;
run;
proc print data=  A (obs=50 );
run;

proc summary nway data= copdex_M_anual_final;
var copdex_Mum;
CLASS exposure;
output out= B sum=copdex_Mum;
run;
proc print data=  B (obs=50 );
run;

***Rate  estimates: NB;
proc genmod data = copdex_M_anual_final;
class exposure ;
model copdex_Mum= exposure /  dist=NB offset=log_fu;
lsmeans exposure  / ilink   cl;
run;

/*Relative Incidence Rates*/
***crude: NB;
***2- NB 卡方 / DF=0.33;
proc glimmix data =copdex_M_anual_final method=quadrature (  qpoints=5)  empirical=classical ;
class ID exposure(ref='0') ;
model copdex_Mum= exposure 
/ dist=negbin link=log solution offset=log_fu ddfm=residual;
random int /subject = ID ;
lsmeans  exposure  / diff cl;
run;

DATA test1;
INPUT Individual_type1 Individual_type2 esti lowerCI upperCI;
CARDS;
1 0 0.2330   -0.07381 0.5398 

;
DATA exp1;
set test1;
EXP_esti=EXP(esti);
EXP_lowerCI= EXP(lowerCI);
EXP_UpperCI= EXP(upperCI);
run;
proc print data=exp1 (obs=50);
run;




