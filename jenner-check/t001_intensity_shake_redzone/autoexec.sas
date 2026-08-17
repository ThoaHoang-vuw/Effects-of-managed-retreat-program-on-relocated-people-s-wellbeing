/* cap input rows for the captured run */
options obs=100;

/* Upstream identify_intensity_shake.sas points these libnames at a local
   IDI (Statistics NZ Integrated Data Infrastructure) project drive:
     libname output "E:\IDI_redzone\output";
     libname input  "E:\IDI_redzone\input";
   IDI is restricted government microdata and isn't shipped anywhere, so
   this bundle keeps both libraries in WORK instead and fills `input` with
   small synthetic meshblock-level tables built inline below, matching the
   columns the original script reads (FID / mb2018_v1_ / dbh_tc /
   paramvalue). No real IDI or survey data is used anywhere in this bundle
   -- every value below is fabricated. */
libname output (work);
libname input  (work);

/* Upstream script reads work.intensity_shake / work.mb2018 as if they were
   already loaded earlier in the same SAS session (e.g. imported from an
   Excel extract). Reconstruct them here, plus the other INPUT.* tables the
   script joins against, so the script is runnable standalone. */
data work.intensity_shake;
  input FID Paramvalue;
  datalines;
1 0.62
2 0.58
3 0.71
4 0.65
5 0.49
6 0.83
7 0.77
8 0.55
9 0.68
10 0.60
;
run;

data work.mb2018;
  input FID mb2018_v1_;
  datalines;
1 3123400
2 3123401
3 3123402
4 3123403
5 3123404
6 3123405
7 3123406
8 3123407
9 3123408
10 3123409
;
run;

data input.RR_Mb18_intensity_110812;
  input mb2018_v1_ dbh_tc paramvalue;
  datalines;
3123400 1 0.62
3123401 0 0.58
3123402 1 0.71
3123403 0 0.65
3123404 0 0.49
3123405 1 0.83
3123406 0 0.77
3123407 0 0.55
3123408 1 0.68
3123409 0 0.60
;
run;

data input.inten_cante;
  input mb2018_v1_ paramvalue;
  datalines;
3123400 0.62
3123400 0.63
3123401 0.58
3123402 0.71
3123403 0.65
3123404 0.49
3123405 0.83
3123406 0.77
3123407 0.55
3123408 0.68
3123409 0.60
;
run;

data input.inten_nz;
  input mb2018_v1_ paramvalue;
  datalines;
3123400 0.62
3123401 0.58
3123402 -0.10
3123403 0.65
3123404 0.49
3123405 0.83
3123406 0.77
3123407 -0.05
3123408 0.68
3123409 0.60
;
run;

data input.redzone_mb2018;
  input mb2018_v1_;
  datalines;
3123400
3123401
3123402
3123403
3123404
3123405
3123406
3123407
3123408
3123409
;
run;
