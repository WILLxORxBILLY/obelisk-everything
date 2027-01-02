/* lump.c -- scratch, mine. One band, one place: the loop reduced to two numbers, integrated in logarithms so nothing underflows.
   x = ln e, y = ln Q.   de/dt = rho (gam R e/(1 + R e) - e),   dQ/dt = lam (mu (1-R) e - Q),   R = split(Q, e).
   Usage: lump law gam mu rho lam e0 Q0 T [floor]   (floor > 0: e and Q are never allowed below it: a trace of background)   */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static int law; static double gam, mu, rho, lam;
static double Rof(double x, double y)
{ double d = y - x;   /* ln(Q/e) */
  switch (law) {
    case 0: { double Q = exp(y); return Q >= 1 ? 1 : Q; }
    case 1: { double Q = exp(y); return Q >= 1 ? 0 : 1 - Q; }
    case 2: return 1.0/(1.0 + exp(-d));
    case 3: return 1.0/(1.0 + exp(d));
    case 4: return fabs(tanh(0.5*d)); }
  return 0; }
static void f(double x, double y, double *fx, double *fy)
{ double R = Rof(x, y), e = exp(x); *fx = rho*(gam*R/(1.0 + R*e) - 1.0); *fy = lam*(mu*(1.0 - R)*exp(x - y) - 1.0); }
int main(int argc, char **argv)
{ law = atoi(argv[1]); gam = atof(argv[2]); mu = atof(argv[3]); rho = atof(argv[4]); lam = atof(argv[5]);
  double x = log(atof(argv[6])), y = log(atof(argv[7])), T = atof(argv[8]), fl = argc > 9 ? atof(argv[9]) : 0.0, lf = fl > 0 ? log(fl) : -1e300; double flq = argc > 10 ? atof(argv[10]) : fl, lfq = flq > 0 ? log(flq) : -1e300;
  double dt = 0.002/fmax(1.0, fmax(rho, lam)); long n = (long)(T/dt), tail = n/4; double lo = 1e300, hi = -1e300, xmin = 1e300; long peaks = 0; double prev = x, prev2 = x, tfirst = -1, tlast = -1;
  for (long k = 0; k < n; k++) {
    double k1x, k1y, k2x, k2y, k3x, k3y, k4x, k4y;
    f(x, y, &k1x, &k1y); f(x + 0.5*dt*k1x, y + 0.5*dt*k1y, &k2x, &k2y); f(x + 0.5*dt*k2x, y + 0.5*dt*k2y, &k3x, &k3y); f(x + dt*k3x, y + dt*k3y, &k4x, &k4y);
    x += dt*(k1x + 2*k2x + 2*k3x + k4x)/6; y += dt*(k1y + 2*k2y + 2*k3y + k4y)/6;
    if (x < lf) x = lf; if (y < lfq) y = lfq;
    if (x < xmin) xmin = x;
    if (k >= n - tail) { if (x < lo) lo = x; if (x > hi) hi = x;
      if (prev > prev2 && prev > x && prev > -20) { peaks++; if (tfirst < 0) tfirst = k*dt; tlast = k*dt; } }
    prev2 = prev; prev = x;
    if (fl == 0.0 && x < -600 ) break; }
  double R = Rof(x, y);
  const char *kind = (x < -40 && hi < -40) ? "dead" : ((hi - lo > 1e-4) ? "SWINGS" : "rest");
  printf("%s e=%.5g Q=%.5g R=%.4f  tail e range %.3g..%.3g  ln(Q/e)=%.3g", kind, exp(x), exp(y), R, exp(lo), exp(hi), y - x);
  if (peaks > 1) printf("  period %.4g", (tlast - tfirst)/(peaks - 1));
  printf("\n"); return 0; }
