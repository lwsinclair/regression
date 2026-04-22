/* Jenner demo — small regression-style preamble.
 *
 * The repo is a set of regression exercises from the Kutner/Neter/Nachtsheim/Li
 * "Applied Linear Statistical Models" textbook, built around the toluca
 * lot-size / work-hours dataset. The original .sas files import that data
 * from Windows paths that don't exist in the repo; the scripts also use
 * PROC GPLOT / SYMBOL / goptions that are textbook-era SAS/GRAPH idioms.
 *
 * This demo is deliberately small — no external files, no proc graphics —
 * so it runs in a second and shows Jenner reading the canonical toluca
 * sample inline, computing centered variables by hand, and printing them.
 * That mirrors what Kutner Table 1.1 is about without going through the
 * textbook's exact PROC stack.
 */

/* Kutner Ch. 1 toluca data — 25 rows, x = lot size, y = work hours. */
data toluca;
  input x y;
  label x = "Lot Size" y = "Work Hours";
  datalines;
 80 399
 30 121
 50 221
 90 376
 70 361
 60 224
120 546
 80 352
100 353
 50 157
 40 160
 70 252
 90 389
 20 113
110 435
100 420
 30 212
 50 268
 90 377
110 421
 30 273
 90 468
 40 244
 80 342
 70 323
;
run;

/* Textbook centred values. The grand means below were computed from the
 * 25-row sample above (xbar = 70.00, ybar = 312.28). Kutner Ch. 1
 * Table 1.1 lays out xdif, ydif, and the cross-product crp as the
 * arithmetic that drives the least-squares slope. */
data toluca_c;
  set toluca;
  xdif = x - 70.00;
  ydif = y - 312.28;
  crp  = xdif * ydif;
run;

proc print data=toluca_c;
  var x y xdif ydif crp;
  title "Centered lot size / work hours + cross-product (Kutner Table 1.1 pattern)";
run;

proc means data=toluca_c sum mean;
  var xdif ydif crp;
  title "Means and sums over the centered variables";
run;

proc means data=toluca mean std;
  var x y;
  title "Grand means and std devs over the raw toluca data";
run;
