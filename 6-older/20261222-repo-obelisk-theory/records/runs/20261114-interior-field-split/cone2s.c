/* cone2.c -- scratch. An interior field inside the cone meeting the exterior places at the cone's surface.
   Every rule in here is an encoding chosen for this scratch test; none is approved text and none is Will's wording.

   Slice through the centre line: y = distance from the centre line, z = depth below A. Surface z = y. Outside z < y. Inside z > y, z <= 1.
   Exterior places (i, j), 0 <= j <= i < n  (radius band i, depth band j), count a = share (i+1/2)/n^3 (share 1/2 on j = i).
   Interior cells: the twin of place (i, j) is the cell with radius band j and depth band i; count v = share (j+1/2)/n^3.
   Both are indexed idx(i, j) = i(i+1)/2 + j.  Bands of surface k = 0..n-1 (band 0 next to A), omega_k = (k+1/2)/n^2.

   Exterior (the records' trunk with the shadow landing S): place x sends e(x) per unit count; arrival per unit of surface
     arr_k = (1/omega_k) sum_x M(x,k) a(x) e(x);  a share R_k is sent back and shared out: s_k = R_k arr_k omega_k / reach_k,
     b(x) = sum_k M(x,k) s_k;  answer: de/dt = rho (gamma b/(1+b) - e).
   Interior: field q per unit count; spreads between neighbouring interior cells (constant D = lam ell^2), is lost at rate lam,
     and is fed at the surface cell under band k by what is not sent back:  sqrt2 kap ell (1 - R_k) arr_k  per unit of omega.
     (That factor makes the field's value at the surface equal the old ring store, (kap/lam)(1-R) arr, when ell is small.)
     Nothing crosses the centre line or the base z = 1.
   Split at the surface, from Q_k = q in the interior surface cell and E_k = e in the exterior surface place of band k:
     law 0  A+ : R = clamp(Q)            (the records' "share equal to the store": the inside builds, the surface sends back more)
     law 1  A- : R = clamp(1 - Q)        (the inside builds, the surface sends back less)
     law 2  C+ : R = Q/(Q+E)             (scale-free contrast, sharpening:  R = (1+chi)/2, chi = (Q-E)/(Q+E))
     law 3  C- : R = E/(Q+E)             (scale-free contrast, softening:   R = (1-chi)/2)
   ring = 1 replaces the interior field by one store per band (d sigma/dt = kap (1-R) arr - lam sigma, Q = sigma): the old ring stores.

   Usage: cone2 n=.. gam=.. law=.. ell=.. [kap lam rho e0 q0 dt tend ring prof quiet]                                          */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

static const char *arg(int argc, char **argv, const char *key, const char *def)
{ size_t kl = strlen(key); for (int i = 1; i < argc; i++) if (!strncmp(argv[i], key, kl) && argv[i][kl] == '=') return argv[i] + kl + 1; return def; }
static double argd(int argc, char **argv, const char *key, double def) { const char *s = arg(argc, argv, key, NULL); return s ? atof(s) : def; }
static int argi(int argc, char **argv, const char *key, int def) { const char *s = arg(argc, argv, key, NULL); return s ? atoi(s) : def; }
static inline int idx(int i, int j) { return i*(i+1)/2 + j; }
static inline double clamp01(double x) { return x <= 0 ? 0 : (x >= 1 ? 1 : x); }

static double split(int law, double Q, double E)
{
  switch (law) {
    case 0: return clamp01(Q);
    case 1: return clamp01(1.0 - Q);
    case 2: return (Q + E > 1e-300) ? Q/(Q + E) : 0.5;
    case 3: return (Q + E > 1e-300) ? E/(Q + E) : 0.5;
    case 4: return (Q + E > 1e-300) ? fabs(Q - E)/(Q + E) : 0.0;     /* contrast magnitude, both signs in one law */
  }
  return 0;
}

int main(int argc, char **argv)
{
  int n = argi(argc, argv, "n", 24), law = argi(argc, argv, "law", 0), ring = argi(argc, argv, "ring", 0);
  int prof = argi(argc, argv, "prof", 0), quiet = argi(argc, argv, "quiet", 0), G = argi(argc, argv, "G", 16);
  double gam = argd(argc, argv, "gam", 6.0), kap = argd(argc, argv, "kap", 1.0), lam = argd(argc, argv, "lam", 0.75), rho = argd(argc, argv, "rho", 1.0);
  double ell = argd(argc, argv, "ell", 0.1), e0 = argd(argc, argv, "e0", -1.0), q0 = argd(argc, argv, "q0", 0.0);
  double dt = argd(argc, argv, "dt", 0.02), tend = argd(argc, argv, "tend", 400.0), tol = argd(argc, argv, "tol", 1e-9);
  double eseed = argd(argc, argv, "eseed", -1.0);   /* if >= 0: start the outside at this level only at places with i >= n/2 (an uneven start) */
  const char *series = arg(argc, argv, "series", NULL);
  int nosilent = argi(argc, argv, "nosilent", 0);
  double efloor = argd(argc, argv, "efloor", 0.0);   /* a trace of background: no place sends less than this */
  int np = n*(n+1)/2; double h = 1.0/n, D = lam*ell*ell;
  double *a = malloc(sizeof(double)*np), *v = malloc(sizeof(double)*np), *M = calloc((size_t)np*n, sizeof(double));
  double *om = malloc(sizeof(double)*n), *reach = calloc(n, sizeof(double));
  int *pi_ = malloc(sizeof(int)*np), *pj_ = malloc(sizeof(int)*np);
  for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++) { int x = idx(i, j); pi_[x] = i; pj_[x] = j;
    double sh = (j < i) ? 1.0 : 0.5; a[x] = sh*(i+0.5)/((double)n*n*n); v[x] = sh*(j+0.5)/((double)n*n*n); }
  for (int k = 0; k < n; k++) om[k] = (k+0.5)/((double)n*n);
  /* landing S: even in angle between straight across and straight down, averaged over the cell with weight y */
  for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++) { int x = idx(i, j); double W = 0;
    for (int gy = 0; gy < G; gy++) for (int gz = 0; gz < G; gz++) {
      double y = (i + (gy+0.5)/G)*h, z = (j + (gz+0.5)/G)*h; if (z >= y) continue;
      double w = y; W += w; double d = y - z, m = 0.5*(y + z);
      for (int k = 0; k < n; k++) { double s1 = fmax(z, k*h), s2 = fmin(y, (k+1)*h); if (s2 <= s1) continue;
        M[(size_t)x*n + k] += w*(2/M_PI)*(atan(2*(s2-m)/d) - atan(2*(s1-m)/d)); } }
    for (int k = 0; k < n; k++) M[(size_t)x*n + k] /= W; }
  for (int x = 0; x < np; x++) for (int k = 0; k < n; k++) reach[k] += a[x]*M[(size_t)x*n + k];

  /* interior operator, banded (half-width n): (I - dt A) q_new = q + dt feed */
  int w = n, bw = 2*w + 1; double *B = calloc((size_t)np*bw, sizeof(double));
#define BM(r,c) B[(size_t)(r)*bw + ((c)-(r)+w)]
  if (!ring) {
    for (int p = 0; p < np; p++) BM(p,p) = 1.0 + dt*lam;
    for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++) { int p = idx(i, j);     /* interior cell: radius band j, depth band i */
      if (j + 1 <= i) { int p2 = idx(i, j+1); double C = D*(j+1)/n;                    /* radial neighbour, same depth band */
        BM(p,p) += dt*C/v[p]; BM(p,p2) -= dt*C/v[p]; BM(p2,p2) += dt*C/v[p2]; BM(p2,p) -= dt*C/v[p2]; }
      if (i + 1 < n) { int p2 = idx(i+1, j); double C = D*(j+0.5)/n;                   /* neighbour one depth band lower */
        BM(p,p) += dt*C/v[p]; BM(p,p2) -= dt*C/v[p]; BM(p2,p2) += dt*C/v[p2]; BM(p2,p) -= dt*C/v[p2]; } }
    for (int k = 0; k < np; k++) { double piv = BM(k,k); int rmax = k + w < np-1 ? k + w : np-1;
      for (int r = k+1; r <= rmax; r++) { double f = BM(r,k); if (f == 0.0) continue; f /= piv; BM(r,k) = f;
        for (int c = k+1; c <= rmax; c++) BM(r,c) -= f*BM(k,c); } }
  }
  double *e = malloc(sizeof(double)*np), *q = calloc(np, sizeof(double)), *sig = calloc(n, sizeof(double));
  double *arr = malloc(sizeof(double)*n), *R = malloc(sizeof(double)*n), *s = malloc(sizeof(double)*n), *rhs = malloc(sizeof(double)*np);
  for (int x = 0; x < np; x++) { e[x] = (e0 >= 0 ? e0 : gam); q[x] = q0; }
  if (eseed >= 0) for (int x = 0; x < np; x++) e[x] = (2*pi_[x] >= n) ? eseed : 0.0;
  for (int k = 0; k < n; k++) sig[k] = q0;
  FILE *fs = series ? fopen(series, "w") : NULL;
  long nsteps = (long)ceil(tend/dt); const char *status = "moving"; double t = 0; int quietcount = 0;
  double win_min = 1e300, win_max = -1e300, win_t0 = 0, last_amp = 0, last_mean = 0; long step;
sweep_again:
  status = "moving"; quietcount = 0; t = 0; win_min = 1e300; win_max = -1e300; win_t0 = 0;
  for (step = 0; step < nsteps; step++) {
    for (int k = 0; k < n; k++) arr[k] = 0;
    for (int x = 0; x < np; x++) { double ae = a[x]*e[x]; if (ae == 0) continue; const double *Mx = &M[(size_t)x*n]; for (int k = 0; k < n; k++) arr[k] += Mx[k]*ae; }
    for (int k = 0; k < n; k++) { arr[k] /= om[k]; double Q = ring ? sig[k] : q[idx(k,k)], E = e[idx(k,k)];
      R[k] = split(law, Q, E); s[k] = R[k]*arr[k]*om[k]/reach[k]; }
    double change = 0, tot = 0;
    for (int x = 0; x < np; x++) { const double *Mx = &M[(size_t)x*n]; double b = 0; for (int k = 0; k < n; k++) b += Mx[k]*s[k];
      double target = gam*b/(1.0 + b), en = target + (e[x] - target)*exp(-rho*dt);
      if (en < efloor) en = efloor;
      double c = fabs(en - e[x])/(fabs(en) + 1e-12); if (c > change) change = c; e[x] = en; tot += a[x]*en; }
    if (ring) {
      for (int k = 0; k < n; k++) { double f = kap*(1.0 - R[k])*arr[k], sn = (sig[k] + dt*f)/(1.0 + dt*lam);
        double c = fabs(sn - sig[k])/(fabs(sn) + 1e-12); if (c > change) change = c; sig[k] = sn; }
    } else {
      for (int p = 0; p < np; p++) rhs[p] = q[p];
      for (int k = 0; k < n; k++) { int p = idx(k,k); rhs[p] += dt*sqrt(2.0)*kap*ell*(1.0 - R[k])*arr[k]*om[k]/v[p]; }
      for (int k = 0; k < np; k++) { int rmax = k + w < np-1 ? k + w : np-1; for (int r = k+1; r <= rmax; r++) { double f = BM(r,k); if (f != 0.0) rhs[r] -= f*rhs[k]; } }
      for (int k = np-1; k >= 0; k--) { int cmax = k + w < np-1 ? k + w : np-1; double xx = rhs[k]; for (int c = k+1; c <= cmax; c++) xx -= BM(k,c)*rhs[c]; rhs[k] = xx/BM(k,k); }
      for (int p = 0; p < np; p++) { double c = fabs(rhs[p] - q[p])/(fabs(rhs[p]) + 1e-12); if (c > change) change = c; q[p] = rhs[p]; }
    }
    t += dt;
    if (fs && step % (long)fmax(1.0, floor(0.25/dt)) == 0) { double qt = 0; for (int p = 0; p < np; p++) qt += (ring ? 0 : v[p]*q[p]); double Rm = 0; for (int k = 0; k < n; k++) Rm += R[k]*om[k]; fprintf(fs, "%.4f %.8g %.8g %.6f\n", t, tot, qt, Rm*2); }
    if (tot < win_min) win_min = tot; if (tot > win_max) win_max = tot;
    if (t - win_t0 >= 40.0) { last_amp = win_max - win_min; last_mean = 0.5*(win_max + win_min); win_min = 1e300; win_max = -1e300; win_t0 = t; }
    if (tot < 1e-9 && !nosilent) { status = "silent"; break; }
    if (change/dt < tol) { if (++quietcount > 200) { status = "rest"; break; } } else quietcount = 0;
  }
  if (fs) fclose(fs);
  /* measures of the final state */
  double tot = 0, emin = 1e300, emax = 0, qtot = 0, qmax = 0; int kbr = 0, kR = 0, kQ = 0;
  for (int x = 0; x < np; x++) { tot += a[x]*e[x]; if (e[x] < emin) emin = e[x]; if (e[x] > emax) emax = e[x]; }
  for (int p = 0; p < np; p++) if (!ring) { qtot += v[p]*q[p]; if (q[p] > qmax) qmax = q[p]; }
  for (int k = 0; k < n; k++) { if (e[idx(k,k)] > e[idx(kbr,kbr)]) kbr = k; if (R[k] > R[kR]) kR = k;
    double Qk = ring ? sig[k] : q[idx(k,k)], Qb = ring ? sig[kQ] : q[idx(kQ,kQ)]; if (Qk > Qb) kQ = k; }
  double Rmean = 0, wsum = 0; for (int k = 0; k < n; k++) { Rmean += R[k]*arr[k]*om[k]; wsum += arr[k]*om[k]; } Rmean = wsum > 0 ? Rmean/wsum : 0;
  int moving = !strcmp(status, "moving");
  if (argd(argc, argv, "gstep", 0.0) != 0.0) printf("gam=%.6f ", gam);
  printf("status=%s t=%.1f outside_total=%.6g emin=%.5g emax=%.5g brightest_band=%d sentback_share=%.5f R_A=%.4f R_mid=%.4f R_rim=%.4f Rmax_band=%d inside_total=%.6g inside_fullest_band=%d swing=%.3g swing_rel=%.3g\n",
         status, t, tot, emin, emax, kbr, Rmean, R[0], R[n/2], R[n-1], kR, qtot, kQ, moving ? last_amp : 0.0, (moving && last_mean > 0) ? last_amp/last_mean : 0.0);
  { int kf = -1; for (int k = 0; k < n; k++) if (e[idx(k,k)] > 1e-6) { kf = k; break; }
    int nd = 0; for (int x = 0; x < np; x++) if (e[x] < 1e-6) nd++;
    printf("EXTRA gam=%.6f status=%s outside_total=%.6g inside_total=%.6g E_A=%.5g E_mid=%.5g E_rim=%.5g Q_A=%.5g Q_mid=%.5g Q_rim=%.5g R_A=%.4f R_mid=%.4f R_rim=%.4f first_lit_band=%d dark_places=%d of %d sentback=%.4f\n",
      gam, status, tot, qtot, e[idx(0,0)], e[idx(n/2,n/2)], e[idx(n-1,n-1)], ring ? sig[0] : q[idx(0,0)], ring ? sig[n/2] : q[idx(n/2,n/2)], ring ? sig[n-1] : q[idx(n-1,n-1)], R[0], R[n/2], R[n-1], kf, nd, np, Rmean); }
  if (prof && !quiet) {
    printf("band:        "); for (int k = 0; k < n; k++) printf(" %7d", k); printf("\n");
    printf("arrival:     "); for (int k = 0; k < n; k++) printf(" %7.4f", arr[k]); printf("\n");
    printf("sent back R: "); for (int k = 0; k < n; k++) printf(" %7.4f", R[k]); printf("\n");
    printf("outside E:   "); for (int k = 0; k < n; k++) printf(" %7.4f", e[idx(k,k)]); printf("\n");
    printf("inside Q:    "); for (int k = 0; k < n; k++) printf(" %7.4f", ring ? sig[k] : q[idx(k,k)]); printf("\n");
    if (!ring) { printf("inside on the centre line by depth band: "); for (int i = 0; i < n; i++) printf(" %7.4f", q[idx(i,0)]); printf("\n");
      printf("inside at the base (depth band n-1) by radius band: "); for (int j = 0; j < n; j++) printf(" %7.4f", q[idx(n-1,j)]); printf("\n"); }
    printf("outside along the top row (depth band 0) by radius band: "); for (int i = 0; i < n; i++) printf(" %7.4f", e[idx(i,0)]); printf("\n");
    printf("outside along the outer edge (radius band n-1) by depth band: "); for (int j = 0; j < n; j++) printf(" %7.4f", e[idx(n-1,j)]); printf("\n");
  }
  { double gstep = argd(argc, argv, "gstep", 0.0), gto = argd(argc, argv, "gto", gam);
    if (gstep != 0.0 && strcmp(status, "silent") && ((gstep < 0 && gam + gstep >= gto - 1e-12) || (gstep > 0 && gam + gstep <= gto + 1e-12))) { gam += gstep; fflush(stdout); goto sweep_again; } }
  return 0;
}
