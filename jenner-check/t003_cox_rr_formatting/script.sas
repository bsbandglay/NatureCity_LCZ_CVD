/* ------------------------------------------------------------------------
   Excerpted from m.2.1.cox_cvd_lcz_550m_main_v1.sas (bsbandglay/NatureCity_LCZ_CVD).
   The output-formatting DATA step from inside the %submodel macro: it takes
   the Cox parameter estimates (&keyexp._RR1) and builds the formatted rate-ratio
   strings, the per-IQR hazard ratios (HRIQR / HRIQRL / HRIQRU via exp() of the
   estimate +/- 1.96*stderr), and the adjustment-model labels. The macro
   variables the enclosing %submodel supplies are set here with %let so the
   step runs standalone; the DATA step body is the author's, verbatim.

   The external %mphreg9 Cox macro (proprietary, not in this repo) normally
   writes &keyexp._RR1; a synthetic _RR1 of the same column shape is built
   inline below so this script is self-contained.
   ------------------------------------------------------------------------ */

/* synthetic Cox parameter-estimates dataset (shape of %mphreg9 output):
   variable, Estimate, StdErr, HazardRatio, LCL, UCL, ProbChisq, modelno */
data lcz_550m1tv_RR1;
   length variable $32;
   input variable $ modelno Estimate StdErr HazardRatio LCL UCL ProbChisq;
   datalines;
lcz_550m1tv 1 0.0412 0.0180 1.042 1.006 1.079 0.0221
lcz_550m1tv 2 0.0388 0.0191 1.040 1.001 1.079 0.0424
lcz_550m1tv 3 0.0355 0.0195 1.036 0.997 1.077 0.0688
lcz_550m1tv 4 0.0331 0.0198 1.034 0.994 1.075 0.0946
lcz_550m1tv 5 0.0309 0.0201 1.031 0.991 1.073 0.1244
lcz_550m1tv 6 0.0297 0.0203 1.030 0.990 1.072 0.1435
lcz_550m1tv 7 0.0342 0.0197 1.035 0.996 1.076 0.0824
lcz_550m1tv 8 0.0288 0.0205 1.029 0.989 1.072 0.1601
lcz_550m1tv 9 0.0361 0.0199 1.037 0.997 1.078 0.0693
lcz_550m1tv 10 0.0374 0.0202 1.038 0.998 1.080 0.0642
lcz_550m1tv 11 0.0350 0.0204 1.036 0.995 1.078 0.0862
;
run;

%let keyexp = lcz_550m1tv;
%let event  = casecvd;
%let data   = seven;

data &keyexp._RR2;
set &keyexp._RR1;
   ind_var=substr(variable,1,3);
   RR=put(round(HazardRatio,.01),4.2)|| ' (' ||put(round(LCL,.01),4.2)|| ', ' ||put(round(UCL,.01),4.2)|| ')';
   beta=put(Estimate,9.6);
   see =put(StdErr,9.6);
   format model $64. event $64.;

/*HRIQR is per interquartile range increase*/
if variable='lcz_550m1tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m1tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m1tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m1tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if index(variable,'compact') then HRIQR=exp(estimate*(1));
if index(variable,'compact')  then HRIQRL=exp((estimate-1.96*stderr)*(1));
if index(variable,'compact')  then HRIQRU=exp((estimate+1.96*stderr)*(1));
if index(variable,'compact')  then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if index(variable,'nature')  then HRIQR=exp(estimate*(1));
if index(variable,'nature')  then HRIQRL=exp((estimate-1.96*stderr)*(1));
if index(variable,'nature')  then HRIQRU=exp((estimate+1.96*stderr)*(1));
if index(variable,'nature')  then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if modelno=1  then model='model1: age adjusted';
if modelno=2  then model='model2: age race ises work smk comb mifam adjusted';
if modelno=3  then model='model3: model2 + nses';
if modelno=4  then model='model4: model3 + diet alc';
if modelno=5  then model='model5: model3 + diet alc phy bmi';
if modelno=6  then model='model6: model3 + pm25';
if modelno=7  then model='model7: model3 + popd';
if modelno=8  then model='model8: model3 + pm25 popd';
if modelno=9  then model='model9: model3 + division';
if modelno=10  then model='model10: model3 + region';
if modelno=11  then model='model11: model3 + noise';

event="&event.";
   data="&data.";
   keep data event variable RR model ProbChisq beta see modelno HRIQR HRIQRL HRIQRU RRIQR HazardRatio LCL UCL;
run;

proc print data=&keyexp._RR2 noobs;
   var modelno model RR RRIQR beta see ProbChisq;
run;
