/* ------------------------------------------------------------------------
   Excerpted from m.0.2.descriptive_lcz_550m.sas (bsbandglay/NatureCity_LCZ_CVD).
   Descriptive percentile and summary statistics across the Local Climate
   Zone exposure variables. The var lists and PROC MEANS options are the
   author's; the upstream ODS EXCEL wrapper (which wrote to an absolute
   /proj/... path) is omitted so the tables land in the standard listing.
   ------------------------------------------------------------------------ */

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
