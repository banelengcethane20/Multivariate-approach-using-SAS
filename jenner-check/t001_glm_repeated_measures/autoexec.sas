/* cap input rows for the captured run */
options obs=100;

/* Mock ARTHR dataset -- the original script (repo root) reads a dataset
   named ARTHR that ships with no data anywhere in the repository. This is
   a small synthetic repeated-measures dataset shaped like the classic
   arthritis-trial repeated-measures example (two treatment/vaccine groups,
   three repeated numeric measurements per subject) so the script's PROC
   GLM / REPEATED / MANOVA logic runs against realistic data of the right
   shape and types. */
data ARTHR;
   input VACGRP $ MO1 MO2 MO3;
   datalines;
A 12.1 14.3 15.0
A 11.8 13.9 14.2
A 13.0 15.1 16.4
A 10.9 12.0 13.1
A 12.5 13.8 14.9
A 11.2 12.6 13.0
A 13.4 14.9 15.8
A 12.0 13.1 13.9
A 11.6 12.9 14.0
A 12.8 14.0 15.2
A 13.1 14.4 15.6
A 11.4 12.5 13.3
B 9.8 9.5 9.1
B 10.2 10.0 9.6
B 9.5 9.2 8.8
B 10.6 10.3 10.0
B 9.9 9.6 9.3
B 10.0 9.8 9.4
B 9.7 9.4 9.0
B 10.4 10.1 9.7
B 9.6 9.3 8.9
B 10.1 9.9 9.5
B 9.9 9.7 9.2
B 10.3 10.0 9.6
;
run;
