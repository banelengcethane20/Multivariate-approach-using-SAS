/* Adapted from "SAS START UP2 MULTIVARIATE APPROACH.sas" (repo root).
   Original script referenced a dataset named ARTHR that is not included in
   the repository, so a small mock dataset with the same shape (VACGRP class
   variable; MO1/MO2/MO3 repeated numeric measurements) is created below by
   this bundle's autoexec.sas before the script runs. The analysis logic,
   PROC GLM statements, and options are otherwise unchanged from the
   original, with one mechanical fix: TITLES3 -> TITLE3 (TITLEn, n=1-10, is
   the documented SAS title statement; TITLES3 is not valid SAS syntax and
   the original script would not run as written). */
ods exclude
Partialcorr
errorsscp;
PROC GLM DATA=ARTHR;
CLASS VACGRP;
MODEL MO1 MO2 MO3 = VACGRP/SS3;
REPEATED VISIT PROFILE/PRINTE SUMMARY;
TITLE3 'Multivariate approach';
QUIT;
RUN;
