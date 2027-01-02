// Join 3 (fitted / always-on) on the axisymmetric lattice, with optional far-field reduction.
// usage: j3 n mode ca cd E0 tmax dmfac I2cols farfield q Rout printfac
//  mode 0 = fitted with g(b) from stores; mode 1 = always-on fitted (g = gamma)
//  I2cols: number of 2D radius bands (i < I2); farfield 1 adds depth-averaged radial cells from band I2 outward
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>

static int n, mode, I2, NP, NF, NT, NL;
static double ca, cd, E0, gam = 4.0, kap, lam, tha, thd;
static int *pi_, *pj_;           // place coords
static int **idx;                // idx[i][j]
static double *a, *sh;
// links
static int *LA, *LB, *Lt;        // type 0 base, 1 across, 2 down
static double *kAB, *kBA;
static int ncore;
static double *omega, *reach;
// landing: for each core place, k1,k2 with weights
static int *Mk1, *Mk2; static double *Mw1, *Mw2;

static double phi(double x) { if (fabs(x) < 1e-12) return 1.0 + x / 2; return x / (-expm1(-x)); }

static double shr(int i, int j) { return (j < i) ? 1.0 : 0.5; }

static double *bx, *gx, *arr, *sent;

static void arrivals(const double *u, double *ar) {
  for (int k = 0; k < n; k++) ar[k] = 0;
  for (int x = 0; x < ncore; x++) {
    ar[Mk1[x]] += Mw1[x] * u[x];
    if (Mk2[x] >= 0) ar[Mk2[x]] += Mw2[x] * u[x];
  }
  for (int k = 0; k < n; k++) ar[k] /= omega[k];
}

static void deriv(const double *u, const double *sig, const double *ar, double *du) {
  if (mode == 0) {
    for (int k = 0; k < n; k++) {
      double r = sig[k]; if (r < 0) r = 0; if (r > 1) r = 1;
      sent[k] = r * ar[k] * omega[k] / reach[k];
    }
    for (int x = 0; x < ncore; x++) {
      double b = Mw1[x] * sent[Mk1[x]] + (Mk2[x] >= 0 ? Mw2[x] * sent[Mk2[x]] : 0);
      gx[x] = gam * b / (1 + b);
    }
  } else {
    for (int x = 0; x < ncore; x++) gx[x] = gam;
  }
  for (int x = 0; x < NT; x++) du[x] = 0;
  for (int l = 0; l < NL; l++) {
    int A = LA[l], B = LB[l];
    double fAB = 1, fBA = 1;
    if (Lt[l] == 1 && tha != 0) { double p = tha * 0.5 * (gx[A] + gx[B]); fBA = phi(p); fAB = phi(-p); }
    else if (Lt[l] == 2 && thd != 0) { double p = thd * 0.5 * (gx[A] + gx[B]); fAB = phi(p); fBA = phi(-p); }
    double F = kAB[l] * fAB * u[A] - kBA[l] * fBA * u[B];
    du[A] -= F; du[B] += F;
  }
}

int main(int argc, char **argv) {
  if (argc < 13) { fprintf(stderr, "args\n"); return 1; }
  n = atoi(argv[1]); mode = atoi(argv[2]); ca = atof(argv[3]); cd = atof(argv[4]); E0 = atof(argv[5]);
  double tmax = atof(argv[6]), dmfac = atof(argv[7]); I2 = atoi(argv[8]); int ff = atoi(argv[9]);
  double q = atof(argv[10]), Rout = atof(argv[11]); double pfac = atof(argv[12]);
  kap = 36.0 / (n * (double)n); lam = 27.0 / (n * (double)n); tha = ca / n; thd = cd / n;
  // places
  NP = 0; for (int i = 0; i < I2; i++) NP += (i < n ? i + 1 : n);
  // far cells
  double *fr_in = NULL, *fr_out = NULL; NF = 0;
  if (ff) {
    int cap = 100000; fr_in = malloc(cap * sizeof(double)); fr_out = malloc(cap * sizeof(double));
    double r = (double)I2 / n, w = 1.0 / n;
    while (r < Rout) { fr_in[NF] = r; fr_out[NF] = r + w; r += w; NF++; w *= q; }
  }
  NT = NP + NF;
  pi_ = malloc(NT * sizeof(int)); pj_ = malloc(NT * sizeof(int)); a = calloc(NT, sizeof(double)); sh = calloc(NT, sizeof(double));
  idx = malloc(I2 * sizeof(int *));
  // order: core places first
  int c = 0;
  for (int i = 0; i < I2; i++) { int jm = i < n - 1 ? i : n - 1; idx[i] = malloc((jm + 1) * sizeof(int)); }
  for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++) { idx[i][j] = c; pi_[c] = i; pj_[c] = j; sh[c] = shr(i, j); a[c] = sh[c] * (i + 0.5) / pow(n, 3); c++; }
  ncore = c;
  for (int i = n; i < I2; i++) for (int j = 0; j < n; j++) { idx[i][j] = c; pi_[c] = i; pj_[c] = j; sh[c] = 1; a[c] = (i + 0.5) / pow(n, 3); c++; }
  for (int f = 0; f < NF; f++) { a[NP + f] = 0.5 * (fr_out[f] * fr_out[f] - fr_in[f] * fr_in[f]); pi_[NP + f] = -1; }
  // links
  int capL = 4 * NT + 10; LA = malloc(capL * sizeof(int)); LB = malloc(capL * sizeof(int)); Lt = malloc(capL * sizeof(int));
  kAB = malloc(capL * sizeof(double)); kBA = malloc(capL * sizeof(double)); NL = 0;
  for (int i = 0; i < I2; i++) {
    int jm = i < n - 1 ? i : n - 1;
    for (int j = 0; j <= jm; j++) {
      int x = idx[i][j];
      // radius link
      if (i + 1 < I2) {
        int jm2 = (i + 1) < n - 1 ? i + 1 : n - 1;
        if (j <= jm2) {
          double P = 2.0 * (i + 1) / (2 * i + 1), Q = 2.0 * (i + 1) / (2 * i + 3);
          LA[NL] = x; LB[NL] = idx[i + 1][j]; kAB[NL] = P / shr(i, j); kBA[NL] = Q / shr(i + 1, j);
          Lt[NL] = (i + 1 < n) ? 1 : 0; NL++;
        }
      }
      // depth link
      if (j + 1 <= jm) {
        LA[NL] = x; LB[NL] = idx[i][j + 1]; kAB[NL] = 1.0 / shr(i, j); kBA[NL] = 1.0 / shr(i, j + 1);
        Lt[NL] = (i < n) ? 2 : 0; NL++;
      }
    }
  }
  if (ff && NF > 0) {
    // 2D column I2-1 to far cell 0 : flux_j = (I2)/n^3 (rho_j - rho_f) per m
    int i = I2 - 1;
    for (int j = 0; j < n; j++) {
      int x = idx[i][j]; double G = (double)I2 / pow(n, 3);
      LA[NL] = x; LB[NL] = NP; kAB[NL] = G / a[x]; kBA[NL] = G / a[NP]; Lt[NL] = 0; NL++;
    }
    for (int f = 0; f + 1 < NF; f++) {
      double R = fr_out[f];
      double dc = 0.5 * (fr_out[f] - fr_in[f]) + 0.5 * (fr_out[f + 1] - fr_in[f + 1]);
      double G = R / dc / ((double)n * n);
      LA[NL] = NP + f; LB[NL] = NP + f + 1; kAB[NL] = G / a[NP + f]; kBA[NL] = G / a[NP + f + 1]; Lt[NL] = 0; NL++;
    }
  }
  // bands
  omega = malloc(n * sizeof(double)); reach = calloc(n, sizeof(double));
  Mk1 = malloc(ncore * sizeof(int)); Mk2 = malloc(ncore * sizeof(int)); Mw1 = malloc(ncore * sizeof(double)); Mw2 = malloc(ncore * sizeof(double));
  for (int k = 0; k < n; k++) omega[k] = (k + 0.5) / ((double)n * n);
  for (int x = 0; x < ncore; x++) {
    int i = pi_[x], j = pj_[x];
    if (i == j) { Mk1[x] = i; Mw1[x] = 1; Mk2[x] = -1; Mw2[x] = 0; }
    else { Mk1[x] = i; Mw1[x] = 0.5; Mk2[x] = j; Mw2[x] = 0.5; }
    reach[Mk1[x]] += a[x] * Mw1[x]; if (Mk2[x] >= 0) reach[Mk2[x]] += a[x] * Mw2[x];
  }
  // time step: max out-rate with max pull
  double *outr = calloc(NT, sizeof(double));
  double pa = tha * gam, pd = thd * gam;
  for (int l = 0; l < NL; l++) {
    double fAB = 1, fBA = 1;
    if (Lt[l] == 1) { fBA = phi(pa); fAB = 1; }
    if (Lt[l] == 2) { fAB = phi(pd); fBA = 1; }
    outr[LA[l]] += kAB[l] * fAB; outr[LB[l]] += kBA[l] * fBA;
  }
  double mo = 0; for (int x = 0; x < NT; x++) if (outr[x] > mo) mo = outr[x];
  double dm = dmfac / mo;
  double *u = calloc(NT, sizeof(double)), *u1 = calloc(NT, sizeof(double)), *d0 = calloc(NT, sizeof(double)), *d1 = calloc(NT, sizeof(double));
  double sig[64] = {0}, sig1[64], ar0[64], ar1[64], sigold[64] = {0}; long nstep = 0; double hprev = 0;
  bx = calloc(ncore, sizeof(double)); gx = calloc(ncore, sizeof(double)); arr = calloc(n, sizeof(double)); sent = calloc(n, sizeof(double));
  double U0 = 0; for (int x = 0; x < ncore; x++) { u[x] = E0 * a[x]; U0 += u[x]; }
  fprintf(stderr, "n=%d NP=%d NF=%d NL=%d dm=%g maxout=%g Rfar=%g\n", n, NP, NF, NL, dm, mo, ff ? fr_out[NF - 1] : (double)I2 / n);
  double m = 0, mmax = tmax * n * (double)n; double t = 0, Sprev = 1, tprev = 0; int got50 = 0;
  double tnext = 1.0;
  while (m < mmax - 1e-9) {
    double h = dm; if (m < 3.0) h = dm / 64; if (m + h > mmax) h = mmax - m;
    arrivals(u, ar0);
    deriv(u, sig, ar0, d0);
    for (int x = 0; x < NT; x++) u1[x] = u[x] + h * d0[x];
    arrivals(u1, ar1);
    // sigma at t_{n+1} by BDF2 (backward Euler on the first step), L-stable
    for (int k = 0; k < n; k++) {
      double s1 = kap * ar1[k], k1 = kap * ar1[k] + lam;
      if (nstep == 0 || h != hprev) sig1[k] = (sig[k] + h * s1) / (1 + h * k1);
      else sig1[k] = (4 * sig[k] - sigold[k] + 2 * h * s1) / (3 + 2 * h * k1);
    }
    deriv(u1, sig1, ar1, d1);
    for (int x = 0; x < NT; x++) u[x] += 0.5 * h * (d0[x] + d1[x]);
    arrivals(u, ar1);
    for (int k = 0; k < n; k++) {
      double s1 = kap * ar1[k], k1 = kap * ar1[k] + lam, sn;
      if (nstep == 0 || h != hprev) sn = (sig[k] + h * s1) / (1 + h * k1);
      else sn = (4 * sig[k] - sigold[k] + 2 * h * s1) / (3 + 2 * h * k1);
      sigold[k] = sig[k]; sig[k] = sn;
    }
    nstep++; hprev = h;
    m += h; t = m / ((double)n * n);
    double Uc = 0; for (int x = 0; x < ncore; x++) Uc += u[x];
    double S = Uc / U0;
    if (!got50 && S <= 0.5) { double tt = tprev + (Sprev - 0.5) / (Sprev - S) * (t - tprev); printf("t50 %.6f\n", tt); got50 = 1; fflush(stdout); }
    if (t >= tnext - 1e-12) {
      double Ut = 0; for (int x = 0; x < NT; x++) Ut += u[x];
      double sm = 0; for (int k = 0; k < n; k++) sm += sig[k];
      printf("t %.4f S %.8f St %.8f Utot/U0 %.10f sigmean %.4e\n", t, S, S * t, Ut / U0, sm / n); fflush(stdout);
      tnext *= pfac;
    }
    Sprev = S; tprev = t;
  }
  double Uc = 0; for (int x = 0; x < ncore; x++) Uc += u[x];
  printf("final t %.4f S %.8f St %.8f\n", t, Uc / U0, Uc / U0 * t);
  return 0;
}
