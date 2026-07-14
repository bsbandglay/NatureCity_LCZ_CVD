/* cap input rows for the captured run */
options obs=100;

/* -------------------------------------------------------------------------
   Mock 'seven' analytic dataset.

   The upstream descriptive program reads a person-level dataset named
   'seven' created by an external readin program (%include of
   m.0.1.readin_create_long_lcz_550m_v1.sas) not carried in this repo.
   This block synthesizes 'seven' with the full set of Local Climate Zone
   exposure columns (lcz_550m*tv and the aggregated compact/open/suburb/
   industry/nature/water columns) that the PROC MEANS var lists below read,
   so the author's descriptive statements run unchanged.
   ------------------------------------------------------------------------- */
data seven;
   call streaminit(20240619);
   array lcz {*}
      lcz_550m1tv  lcz_550m2tv  lcz_550m3tv  lcz_550m4tv  lcz_550m5tv
      lcz_550m6tv  lcz_550m8tv  lcz_550m9tv  lcz_550m10tv lcz_550m11tv
      lcz_550m12tv lcz_550m13tv lcz_550m14tv lcz_550m15tv lcz_550m16tv
      lcz_550m17tv
      lcz_550m_compact_tv  lcz_550m_open_tv     lcz_550m_suburb_tv
      lcz_550m_industry_tv lcz_550m_nature_tv   lcz_550m_water_tv;
   do id = 1 to 80;
      do _i = 1 to dim(lcz);
         lcz{_i} = round(rand('uniform'), .0001);
      end;
      output;
   end;
   drop _i;
run;
