/********************************
Program: n.2.1.cox_cvd_lcz_550m_main_v2.sas
Location: /proj/nhairs/nhair2y/progs/beacon/lcz/lcz_550m
Created by: Pi-i Debby Lin (nhpdl as nhair2y), based on codes by Jochem Klompmaker (nhair2h) for noise and CVD outcomes
**************************************/ 



/**************************************************************************/
/********************* run m.0.1.readin_create_long_lcz_550m_v1.sas" *******************/
/**************************************************************************/


*load long data created by "/proj/nhairs/nhair2y/progs/beacon/JamesPeter_LCZ_CVD_061924/m.0.1.readin_create_long_lcz_550m_v1.sas";
%include "/proj/nhairs/nhair2y/progs/beacon/JamesPeter_LCZ_CVD_061924/m.0.1.readin_create_long_lcz_550m_v1.sas";

proc sort data=seven; by id; run;
proc means data=seven n nmiss median p25 p75 mean std min max;
var
lcz_550m1tv
lcz_550m2tv
lcz_550m3tv
lcz_550m4tv
lcz_550m5tv
lcz_550m6tv
lcz_550m8tv
lcz_550m9tv
lcz_550m10tv
lcz_550m11tv
lcz_550m12tv
lcz_550m13tv
lcz_550m14tv
lcz_550m15tv
lcz_550m16tv
lcz_550m17tv
lcz_550m_compact_tv 
lcz_550m_open_tv   
lcz_550m_suburb_tv     
lcz_550m_industry_tv   
lcz_550m_nature_tv    
lcz_550m_water_tv
;
run;



/**************************************************************************/
/************** creating macro for unstratified cox models ****************/
/**************************************************************************/
  

%macro submodel(data=, event=, time=, keyexp=);

%mphreg9(data=&data, event=&event, time=&time, timevar=blahtime, 
         contvar=&keyexp agemo yr nSEStv pkyr,
         tvar=blahtime, agevar=agemo, strata=agemo, id=id, 
         
   model1=&keyexp yr,
	model2=&keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601,
 	model3=&keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601
                  nSEStv,                  
	model4=&keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601
                  nSEStv
                  ahei0 misahei alcohol0 misalc,    
	model5=&keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601
                  nSEStv
                  ahei0 misahei alcohol0 misalc 
                  phyact bmicat,   
	model6=&keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601
                  nSEStv
                  pm25mnth,   
    model7= &keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601
                  nSEStv
                  popd,  
    model8= &keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601
                  nSEStv
                  pm25mnth popd,  
	model9= &keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601
                  nSEStv
                  division, 
	model10= &keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601
                  nSEStv
			         region2 region3 region4, 
	model11= &keyexp yr white 
                  livealone marry
                  momw2 dadw2
                  retire1
                  hused2 hused3 husedm
                  shiftcat2 shiftcat3 shiftcat4 shiftcatm
                  smkn2 smkn3 smknm pkyr
                   mifam601
                  nSEStv
                  /*L50_ant*/,       
        outdat=&keyexp._RR1);

/**************************************************************************/
/************************ create output file ******************************/
/**************************************************************************/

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

if variable='lcz_550m2tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m2tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m2tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m2tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m3tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m3tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m3tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m3tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m4tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m4tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m4tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m4tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m5tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m5tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m5tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m5tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m6tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m6tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m6tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m6tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m8tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m8tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m8tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m8tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m9tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m9tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m9tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m9tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m10tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m10tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m10tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m10tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m11tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m11tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m11tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m11tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m12tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m12tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m12tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m12tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m13tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m13tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m13tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m13tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m14tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m14tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m14tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m14tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m15tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m15tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m15tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m15tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m16tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m16tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m16tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m16tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if variable='lcz_550m17tv' then HRIQR=exp(estimate*(1));
if variable='lcz_550m17tv' then HRIQRL=exp((estimate-1.96*stderr)*(1));
if variable='lcz_550m17tv' then HRIQRU=exp((estimate+1.96*stderr)*(1));
if variable='lcz_550m17tv' then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if index(variable,'compact') then HRIQR=exp(estimate*(1));
if index(variable,'compact')  then HRIQRL=exp((estimate-1.96*stderr)*(1));
if index(variable,'compact')  then HRIQRU=exp((estimate+1.96*stderr)*(1));
if index(variable,'compact')  then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if index(variable,'open')  then HRIQR=exp(estimate*(1));
if index(variable,'open')  then HRIQRL=exp((estimate-1.96*stderr)*(1));
if index(variable,'open')  then HRIQRU=exp((estimate+1.96*stderr)*(1));
if index(variable,'open')  then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if index(variable,'suburb')  then HRIQR=exp(estimate*(1));
if index(variable,'suburb')  then HRIQRL=exp((estimate-1.96*stderr)*(1));
if index(variable,'suburb')  then HRIQRU=exp((estimate+1.96*stderr)*(1));
if index(variable,'suburb')  then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if index(variable,'industry')  then HRIQR=exp(estimate*(1));
if index(variable,'industry')  then HRIQRL=exp((estimate-1.96*stderr)*(1));
if index(variable,'industry')  then HRIQRU=exp((estimate+1.96*stderr)*(1));
if index(variable,'industry')  then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if index(variable,'nature')  then HRIQR=exp(estimate*(1));
if index(variable,'nature')  then HRIQRL=exp((estimate-1.96*stderr)*(1));
if index(variable,'nature')  then HRIQRU=exp((estimate+1.96*stderr)*(1));
if index(variable,'nature')  then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

if index(variable,'water')  then HRIQR=exp(estimate*(1));
if index(variable,'water')  then HRIQRL=exp((estimate-1.96*stderr)*(1));
if index(variable,'water')  then HRIQRU=exp((estimate+1.96*stderr)*(1));
if index(variable,'water')  then RRIQR=put(round(HRIQR,.01),4.2)|| ' (' ||put(round(HRIQRL,.01),4.2)|| ', ' ||put(round(HRIQRU,.01),4.2)|| ')';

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

%mend submodel;



/**************************************************************************/
/********************** run cox model for each exposure *******************/
/**************************************************************************/

%macro theouts(data,event,time);

%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m1tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m2tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m3tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m4tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m5tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m6tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m8tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m9tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m10tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m11tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m12tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m13tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m14tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m15tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m16tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m17tv);

%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m_compact_tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m_open_tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m_suburb_tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m_industry_tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m_nature_tv);
%submodel(data=&data, event=&event, time=&time, keyexp=lcz_550m_water_tv);

/**************************************************************************/
/********************** merge and save files ******************************/
/**************************************************************************/

data allexp_&event.;
set
lcz_550m1tv_RR2 
lcz_550m2tv_RR2 
lcz_550m3tv_RR2 
lcz_550m4tv_RR2 
lcz_550m5tv_RR2 
lcz_550m6tv_RR2 
lcz_550m8tv_RR2 
lcz_550m9tv_RR2 
lcz_550m10tv_RR2 
lcz_550m11tv_RR2 
lcz_550m12tv_RR2 
lcz_550m13tv_RR2 
lcz_550m14tv_RR2 
lcz_550m15tv_RR2 
lcz_550m16tv_RR2 
lcz_550m17tv_RR2 
lcz_550m_compact_tv_RR2  
lcz_550m_open_tv_RR2    
lcz_550m_suburb_tv_RR2      
lcz_550m_industry_tv_RR2    
lcz_550m_nature_tv_RR2     
lcz_550m_water_tv_RR2 
;
run;

/*Print Datasets to XLS*/
ods html file="/proj/nhairs/nhair2y/progs/beacon/JamesPeter_LCZ_CVD_061924/out2_lcz_550m_v1_main_&event._&sysdate..xls";
title "Full Formatted Tables for lcz and &event";
proc print data=allexp_&event.;
run;
ods html close;


/**************************************************************************/
/********************** delete files **************************************/
/**************************************************************************/

proc delete data=
lcz_550m1tv_RR1 
lcz_550m2tv_RR1 
lcz_550m3tv_RR1 
lcz_550m4tv_RR1 
lcz_550m5tv_RR1 
lcz_550m6tv_RR1 
lcz_550m8tv_RR1 
lcz_550m9tv_RR1 
lcz_550m10tv_RR1 
lcz_550m11tv_RR1 
lcz_550m12tv_RR1 
lcz_550m13tv_RR1 
lcz_550m14tv_RR1 
lcz_550m15tv_RR1 
lcz_550m16tv_RR1 
lcz_550m17tv_RR1 
lcz_550m_compact_tv_RR1  
lcz_550m_open_tv_RR1    
lcz_550m_suburb_tv_RR1      
lcz_550m_industry_tv_RR1    
lcz_550m_nature_tv_RR1     
lcz_550m_water_tv_RR1 

lcz_550m1tv_RR2 
lcz_550m2tv_RR2 
lcz_550m3tv_RR2 
lcz_550m4tv_RR2 
lcz_550m5tv_RR2 
lcz_550m6tv_RR2 
lcz_550m8tv_RR2 
lcz_550m9tv_RR2 
lcz_550m10tv_RR2 
lcz_550m11tv_RR2 
lcz_550m12tv_RR2 
lcz_550m13tv_RR2 
lcz_550m14tv_RR2 
lcz_550m15tv_RR2 
lcz_550m16tv_RR2 
lcz_550m17tv_RR2 
lcz_550m_compact_tv_RR2  
lcz_550m_open_tv_RR2    
lcz_550m_suburb_tv_RR2      
lcz_550m_industry_tv_RR2    
lcz_550m_nature_tv_RR2     
lcz_550m_water_tv_RR2 
; run;

%mend theouts;

/***********************************************************************/
/************************* Run models for each outcome *****************/
/***********************************************************************/

%theouts(seven, casecvd, tcasecvd);
%theouts(seven, casestroke, tcasestroke);
%theouts(seven, casemi, tcasemi);

run;




