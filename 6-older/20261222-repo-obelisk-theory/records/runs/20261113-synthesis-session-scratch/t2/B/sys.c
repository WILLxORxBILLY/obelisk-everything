// Blind rebuild of SPEC.md system. Usage: sys RULE n lambda MODE [args]
// RULE: T S P C ; MODE: least | state gamma | c | gain1
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

static int n, N; static char rule; static double lam, kap = 1.0;
static double *a, *M, *om, *reach; static int *pi_, *pj_;
static int GP = 6, GQ = 5, ND = 256; // panels, gauss pts, directions per dim

static const double gx5[5] = {-0.9061798459386640, -0.5384693101056831, 0.0, 0.5384693101056831, 0.9061798459386640};
static const double gw5[5] = {0.2369268850561891, 0.4786286704993665, 0.5688888888888889, 0.4786286704993665, 0.2369268850561891};

static double S_frac(double y, double z, double s1, double s2) {
  if (s1 < z) s1 = z; if (s2 > y) s2 = y; if (s2 <= s1) return 0;
  double m = 0.5 * (y + z), d = y - z;
  if (d <= 0) return (m >= s1 && m < s2) ? 1 : 0;
  return (2 / M_PI) * (atan(2 * (s2 - m) / d) - atan(2 * (s1 - m) / d));
}
static double P_frac(double y, double z, double s1, double s2) {
  if (s1 < z) s1 = z; if (s2 > y) s2 = y; if (s2 <= s1) return 0;
  double den = y * y - z * z; if (den <= 0) return 1;
  return (s2 * s2 - s1 * s1) / den;
}
// C: landing radius for point (y,z), direction v; returns -1 if lost
static double C_land(double px, double pz, double vx, double vy, double vz) {
  double A = vz * vz - vx * vx - vy * vy, B = 2 * (pz * vz - px * vx), Cc = pz * pz - px * px;
  double t = -1;
  if (fabs(A) < 1e-14) { if (B > 0) t = -Cc / B; }
  else {
    double D = B * B - 4 * A * Cc;
    if (D >= 0) {
      double sq = sqrt(D), t1 = (-B - sq) / (2 * A), t2 = (-B + sq) / (2 * A);
      if (t1 > t2) { double tt = t1; t1 = t2; t2 = tt; }
      if (t1 > 0) t = t1; else if (t2 > 0) t = t2;
    }
  }
  if (t < 0) return -1;
  double Z = pz + t * vz; if (Z >= 1 || Z < 0) return -1;
  return Z;
}
static double *dirs; static int ndir;
static void make_dirs(void) {
  ndir = ND * ND; dirs = malloc(sizeof(double) * 3 * ndir);
  double c45 = cos(M_PI / 4), r2 = sqrt(0.5);
  double u[3] = {-r2, 0, r2}, e1[3] = {r2, 0, r2}, e2[3] = {0, 1, 0};
  int q = 0;
  for (int a1 = 0; a1 < ND; a1++) {
    double ct = c45 + (1 - c45) * (a1 + 0.5) / ND, st = sqrt(1 - ct * ct);
    for (int b1 = 0; b1 < ND; b1++) {
      double ph = 2 * M_PI * (b1 + 0.5) / ND;
      for (int c = 0; c < 3; c++) dirs[3 * q + c] = ct * u[c] + st * (cos(ph) * e1[c] + sin(ph) * e2[c]);
      q++;
    }
  }
}
static void point_weights(double y, double z, double *w) { // w[k], k<n
  for (int k = 0; k < n; k++) w[k] = 0;
  if (rule == 'S' || rule == 'P') {
    for (int k = 0; k < n; k++) w[k] = (rule == 'S' ? S_frac : P_frac)(y, z, (double)k / n, (double)(k + 1) / n);
  } else {
    for (int q = 0; q < ndir; q++) {
      double R = C_land(y, z, dirs[3 * q], dirs[3 * q + 1], dirs[3 * q + 2]);
      if (R < 0) continue; int k = (int)floor(R * n); if (k >= n) continue; w[k] += 1.0 / ndir;
    }
  }
}
static void build(void) {
  N = n * (n + 1) / 2; a = calloc(N, 8); M = calloc((size_t)N * n, 8); om = calloc(n, 8); reach = calloc(n, 8);
  pi_ = calloc(N, sizeof(int)); pj_ = calloc(N, sizeof(int));
  for (int k = 0; k < n; k++) om[k] = (k + 0.5) / ((double)n * n);
  if (rule == 'C') make_dirs();
  double *w = calloc(n, 8);
  int x = 0;
  for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++, x++) {
    pi_[x] = i; pj_[x] = j;
    a[x] = (j < i ? 1.0 : 0.5) * (i + 0.5) / ((double)n * n * n);
    double *Mx = M + (size_t)x * n;
    if (rule == 'T') {
      if (j < i) { Mx[i] += 0.5; Mx[j] += 0.5; } else Mx[i] = 1;
      continue;
    }
    double tot = 0; double h = 1.0 / n;
    for (int py = 0; py < GP; py++) for (int qy = 0; qy < GQ; qy++) {
      double y0 = i * h + h * py / GP, y1 = y0 + h / GP;
      double y = 0.5 * (y0 + y1) + 0.5 * (y1 - y0) * gx5[qy], wy = 0.5 * (y1 - y0) * gw5[qy];
      double zlo = j * h, zhi = (j + 1) * h; if (zhi > y) zhi = y;
      for (int pz = 0; pz < GP; pz++) for (int qz = 0; qz < GQ; qz++) {
        double z0 = zlo + (zhi - zlo) * pz / GP, z1 = zlo + (zhi - zlo) * (pz + 1) / GP;
        double z = 0.5 * (z0 + z1) + 0.5 * (z1 - z0) * gx5[qz], wz = 0.5 * (z1 - z0) * gw5[qz];
        double wt = wy * wz * y; point_weights(y, z, w);
        for (int k = 0; k < n; k++) Mx[k] += wt * w[k];
        tot += wt;
      }
    }
    for (int k = 0; k < n; k++) Mx[k] /= tot;
  }
  for (int k = 0; k < n; k++) { reach[k] = 0; for (x = 0; x < N; x++) reach[k] += a[x] * M[(size_t)x * n + k]; }
}
static double *arr, *rr, *ss;
static void step(const double *e, double *eo, double g) {
  for (int k = 0; k < n; k++) arr[k] = 0;
  for (int x = 0; x < N; x++) { double ae = a[x] * e[x]; if (ae == 0) continue; double *Mx = M + (size_t)x * n; for (int k = 0; k < n; k++) arr[k] += Mx[k] * ae; }
  for (int k = 0; k < n; k++) { arr[k] /= om[k]; rr[k] = kap * arr[k] / (kap * arr[k] + lam); ss[k] = rr[k] * arr[k] * om[k] / reach[k]; }
  for (int x = 0; x < N; x++) { double b = 0, *Mx = M + (size_t)x * n; for (int k = 0; k < n; k++) b += Mx[k] * ss[k]; eo[x] = g * b / (1 + b); }
}
// returns 1 lit, 0 silent; leaves state in e
static long last_iters;
static int run(double g, double *e) {
  double *t = malloc(8 * N);
  for (int x = 0; x < N; x++) e[x] = g;
  long it;
  for (it = 0; it < 2000000000L; it++) {
    step(e, t, g);
    double mx = 0, dmax = 0;
    for (int x = 0; x < N; x++) { if (t[x] > mx) mx = t[x]; double d = fabs(t[x] - e[x]); if (d > dmax) dmax = d; }
    memcpy(e, t, 8 * N);
    if (mx < 1e-200) { last_iters = it; free(t); return 0; }
    if (dmax < 1e-15 * mx && mx > 1e-6 * g) { last_iters = it; free(t); return 1; }
    if (mx < 1e-8 * g) { /* quadratic collapse; continue until tiny */ }
  }
  last_iters = it; free(t); fprintf(stderr,"iteration cap hit at g=%.12g\n",g); return e[0] > 0;
}
int main(int argc, char **argv) {
  rule = argv[1][0]; n = atoi(argv[2]); lam = atof(argv[3]); const char *mode = argv[4];
  if (getenv("GP")) GP = atoi(getenv("GP")); if (getenv("ND")) ND = atoi(getenv("ND"));
  build();
  arr = calloc(n, 8); rr = calloc(n, 8); ss = calloc(n, 8);
  double *e = malloc(8 * N);
  if (!strcmp(mode, "c")) {
    for (int k = 0; k < n; k++) printf("c %d %.10f\n", k, reach[k] / om[k]);
    double lost = 0, tw = 0; for (int x = 0; x < N; x++) { double s = 0; for (int k = 0; k < n; k++) s += M[(size_t)x * n + k]; lost += a[x] * (1 - s); tw += a[x]; }
    printf("landed-weighted-loss %.6g\n", lost / tw);
    return 0;
  }
  if (!strcmp(mode, "least")) {
    double lo = 0.5, hi = 1;
    while (!run(hi, e)) { lo = hi; hi *= 2; }
    if (run(lo, e)) { lo = 0.01; if (run(lo, e)) { printf("lit at 0.01\n"); return 0; } }
    while ((hi - lo) > 1e-9 * hi) { double mid = 0.5 * (lo + hi); if (run(mid, e)) hi = mid; else lo = mid; }
    run(hi, e);
    printf("least %c n=%d lam=%g : %.9f  (iters at hi %ld)\n", rule, n, lam, 0.5 * (lo + hi), last_iters);
    return 0;
  }
  if (!strcmp(mode, "state")) {
    double g = atof(argv[5]); int lit = run(g, e);
    step(e, e, g); // recompute arr/rr from converged e (one more step, already fixed)
    printf("gamma %g lit %d iters %ld\n", g, lit, last_iters);
    for (int k = 0; k < n; k++) printf("r %d %.10f arr %.6g\n", k, rr[k], arr[k]);
    int best = -1; double bv = -1; int x = 0;
    double tot = 0, top = 0;
    for (x = 0; x < N; x++) { tot += a[x] * e[x]; if (pj_[x] < n / 12) top += a[x] * e[x]; if (pi_[x] == pj_[x] && e[x] > bv) { bv = e[x]; best = pi_[x]; } }
    printf("brightest_surface_band %d e=%.8f\n", best, bv);
    printf("share_j_lt_%d %.10f\n", n / 12, top / tot);
    double emin = 1e300, emax = 0; for (x = 0; x < N; x++) { if (e[x] < emin) emin = e[x]; if (e[x] > emax) emax = e[x]; }
    printf("e range %.8g %.8g\n", emin, emax);
    return 0;
  }
  return 1;
}
