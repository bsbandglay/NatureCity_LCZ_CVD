/* ------------------------------------------------------------------------
   Excerpted from m.0.2.descriptive_lcz_550m.sas (bsbandglay/NatureCity_LCZ_CVD).
   The %qmeans macro summarizes each Local Climate Zone exposure variable
   within its quantile class. Macro definition and calls are the author's,
   run here against the mock 'seven' built in autoexec.sas.
   ------------------------------------------------------------------------ */

proc sort data=seven; by id; run;

%macro qmeans (var);
proc means data=seven min max n nmiss median p25 p75;
class q&var;
var &var;
run;
%mend;

%qmeans(lcz_550m1tv);
%qmeans(lcz_550m2tv);
%qmeans(lcz_550m6tv);
%qmeans(lcz_550m_compact_tv);
%qmeans(lcz_550m_nature_tv);
