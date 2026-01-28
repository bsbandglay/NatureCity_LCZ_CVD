/********************************
Program: n.0.2.descriptive_lcz_550m.sas
Location: /proj/nhairs/nhair2y/progs/beacon/JamesPeter_LCZ_CVD_061924/
Created by Pi-i Debby Lin (nhair2y)
Based on programs for LCZ and CVD outcomes
**************************************/

/**************************************************************************/
/********************* run n.0.1.readin_create_long_lcz_550m.sas******************/
/**************************************************************************/

%include "/proj/nhairs/nhair2y/progs/beacon/JamesPeter_LCZ_CVD_061924/m.0.1.readin_create_long_lcz_550m_v1.sas";



proc contents data=seven varnum; run;



/**************************************************************************/
/********************** make dummy exposure and set ageyr *****************/
/**************************************************************************/

data seven;
   set seven;
    exposure=1; *make a dummy exposure variable;
    ageyr=agemo/12;
run;

proc sort data=seven; by id; run;

/**************************************************************************/
/********************** descriptives for boxplots *************************/
/**************************************************************************/

ods excel file="/proj/nhairs/nhair2y/progs/beacon/JamesPeter_LCZ_CVD_061924/out0_descr_boxplot_lcz_550m_&sysdate..xlsx";
proc means data=seven StackODSOutput P1 P5 P25 P50 P75 P95 P99;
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
ods excel close;

ods excel file="/proj/nhairs/nhair2y/progs/beacon/JamesPeter_LCZ_CVD_061924/descr_boxplot_lcz_550m_&sysdate..xlsx";
proc means data=seven StackODSOutput P1 P5 P25 P50 P75 P95 P99;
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
lcz_550m_water_tv;
run;
ods excel close;



%macro qmeans (var); 
proc means data=seven min max n nmiss median p25 p75; 
class q&var; 
var &var; 
run; 
%mend;
%qmeans(lcz_550m1tv); 
%qmeans(lcz_550m2tv); 
%qmeans(lcz_550m3tv); 
%qmeans(lcz_550m4tv); 
%qmeans(lcz_550m5tv); 
%qmeans(lcz_550m6tv); 
%qmeans(lcz_550m8tv); 
%qmeans(lcz_550m9tv); 
%qmeans(lcz_550m10tv); 
%qmeans(lcz_550m11tv); 
%qmeans(lcz_550m12tv); 
%qmeans(lcz_550m13tv); 
%qmeans(lcz_550m14tv); 
%qmeans(lcz_550m15tv); 
%qmeans(lcz_550m16tv); 
%qmeans(lcz_550m17tv); 

%qmeans(lcz_550m_compact_tv ); 
%qmeans(lcz_550m_open_tv); 
%qmeans(lcz_550m_suburb_tv); 
%qmeans(lcz_550m_industry_tv); 
%qmeans(lcz_550m_nature_tv ); 

proc means data=seven n nmiss min max mean std q1 median q3 qrange;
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
lcz_550m_water_tv;
   run;

*get indicator; 


proc freq data=seven; 
   table
   lcz_550mi1tv
   lcz_550mi12tv
   lcz_550mi3tv
   lcz_550mi4tv
   lcz_550mi5tv
   lcz_550mi6tv
   lcz_550mi8tv
   lcz_550mi9tv
   lcz_550mi10tv
   lcz_550mi11tv
   lcz_550mi12tv
   lcz_550mi13tv
   lcz_550mi14tv
   lcz_550mi15tv
   lcz_550mi16tv
   lcz_550mi17tv
lcz_550mi_compact_tv 
lcz_550mi_open_tv 
lcz_550mi_suburb_tv    
lcz_550mi_industry_tv   
lcz_550mi_nature_tv    
lcz_550mi_water_tv;
run;