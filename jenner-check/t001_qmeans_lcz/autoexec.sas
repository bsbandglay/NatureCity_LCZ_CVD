/* cap input rows for the captured run */
options obs=100;

/* -------------------------------------------------------------------------
   Mock 'seven' analytic dataset.

   The upstream descriptive program reads a person-level dataset named
   'seven' produced by an external readin program (%include of
   m.0.1.readin_create_long_lcz_550m_v1.sas) that is not part of this
   repository. This block synthesizes a small 'seven' with the same column
   shapes the %qmeans macro reads: a continuous LCZ exposure column
   (lcz_550m*tv) and its matching quantile-class column (q lcz_550m*tv),
   so the macro below runs exactly as written against realistic data.
   ------------------------------------------------------------------------- */
data seven;
   call streaminit(20240619);
   do id = 1 to 60;
      agemo = 600 + int(rand('uniform') * 360);          /* age in months */

      lcz_550m1tv        = round(rand('uniform'), .0001);
      lcz_550m2tv        = round(rand('uniform'), .0001);
      lcz_550m6tv        = round(rand('uniform'), .0001);
      lcz_550m_compact_tv = round(rand('uniform'), .0001);
      lcz_550m_nature_tv  = round(rand('uniform'), .0001);

      /* quantile-class columns (0..3), as the upstream readin creates */
      qlcz_550m1tv         = int(rand('uniform') * 4);
      qlcz_550m2tv         = int(rand('uniform') * 4);
      qlcz_550m6tv         = int(rand('uniform') * 4);
      qlcz_550m_compact_tv = int(rand('uniform') * 4);
      qlcz_550m_nature_tv  = int(rand('uniform') * 4);

      output;
   end;
run;
