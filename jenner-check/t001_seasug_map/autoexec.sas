/* cap input rows for the captured run */
options obs=100;

/* The original script reads MAPSGFK.US, SAS's licensed state-boundary
   polygon map dataset (part of the MAPSGFK product), which isn't available
   here. We mock a MAPSGFK.US-shaped dataset -- the columns the script's
   SET statement actually reads (statecode, ID, Segment, x, y) -- with a
   few boundary points for three states, one per branch of the script's
   own state->org SELECT logic (NY->SEASUG, GA->SESUG, CA->Other), so the
   real classification and PROC SGPLOT polygon-map rendering both run
   against the mock geometry. gpath was changed from '~' to a relative
   ./output directory so ODS graphics write inside the run's working dir. */
data mapsgfk.us;
  length statecode $2 ID Segment 8;
  input statecode $ ID Segment x y;
  datalines;
NY 1 1 -75.5 42.0
NY 1 1 -75.0 42.5
NY 1 1 -74.5 42.0
NY 1 1 -75.5 42.0
GA 2 1 -83.5 32.0
GA 2 1 -83.0 32.5
GA 2 1 -82.5 32.0
GA 2 1 -83.5 32.0
CA 3 1 -120.5 37.0
CA 3 1 -120.0 37.5
CA 3 1 -119.5 37.0
CA 3 1 -120.5 37.0
;
run;
