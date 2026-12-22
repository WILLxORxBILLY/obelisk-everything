/* cone4.c (cone3 plus two variants asked for by the adversary: earr, openb) -- scratch. The same model as cone2.c (see SPEC.md), with five changes made after the checks:
     1. the absorbed share (1 - R) is computed directly, never as 1 minus a rounded R (cone2 lost a faint inside to rounding);
     2. an optional trace of background on both sides (efloor, qfloor): nothing is ever exactly zero, so exact zero cannot trap a run;
     3. an optional feed "fed": the share of what the surface absorbs that enters the interior field as amount
        (fed=1: all of it; if fed is not given the feed is the ring-matched one of cone2, sqrt2 kap ell);
     4. a gain sweep (gstep, gto) that carries the state from one gain to the next, a dump of the final state, and swing statistics;
     5. qrate scales the whole interior law (spreading, loss and feed) so the inside can be made slower or faster without moving any rest state.
   Every rule in here is an encoding chosen for this scratch test; none is approved text and none is Will's wording.

   Split laws (Q = interior field in the surface cell of the band, E = sending of the exterior surface place of the band):
     0  A+  R = clamp(Q)            1  A-  R = clamp(1 - Q)
     2  C+  R = Q/(Q+E)             3  C-  R = E/(Q+E)
     4  |c| R = |Q-E|/(Q+E)         5  c^2 R = ((Q-E)/(Q+E))^2
   Usage: cone3 n= gam= law= ell= [fed= kap= lam= rho= qrate= e0= q0= efloor= qfloor= nosilent= dt= tend= tol= ring= prof= dump= gstep= gto= G=] */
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

/* R = share sent back, A = 1 - R = share absorbed, each computed without cancellation */
static void split(int law, double Q, double E, double *R, double *A)
{
  double s = Q + E;
  switch (law) {
    case 0: *R = clamp01(Q); *A = 1.0 - *R; return;
    case 1: *A = clamp01(Q); *R = 1.0 - *A; return;
    case 2: if (s > 1e-300) { *R = Q/s; *A = E/s; } else { *R = 0.5; *A = 0.5; } return;
    case 3: if (s > 1e-300) { *R = E/s; *A = Q/s; } else { *R = 0.5; *A = 0.5; } return;
    case 4: if (s > 1e-300) { *R = fabs(Q - E)/s; *A = 2.0*fmin(Q, E)/s; } else { *R = 0.0; *A = 1.0; } return;
    case 5: if (s > 1e-300) { double c = (Q - E)/s; *R = c*c; *A = 4.0*(Q/s)*(E/s); } else { *R = 0.0; *A = 1.0; } return;
  }
  *R = 0; *A = 1;
}

int main(int argc, char **argv)
{
  int n = argi(argc, argv, "n", 24), law = argi(argc, argv, "law", 0), ring = argi(argc, argv, "ring", 0);
  int prof = argi(argc, argv, "prof", 0), G = argi(argc, argv, "G", 16), nosilent = argi(argc, argv, "nosilent", 0);
  double gam = argd(argc, argv, "gam", 6.0), kap = argd(argc, argv, "kap", 1.0), lam = argd(argc, argv, "lam", 0.75), rho = argd(argc, argv, "rho", 1.0);
  double ell = argd(argc, argv, "ell", 0.2), e0 = argd(argc, argv, "e0", -1.0), q0 = argd(argc, argv, "q0", 0.0), qrate = argd(argc, argv, "qrate", 1.0);
  double dt = argd(argc, argv, "dt", 0.02), tend = argd(argc, argv, "tend", 400.0), tol = argd(argc, argv, "tol", 1e-9);
  double efloor = argd(argc, argv, "efloor", 0.0), qfloor = argd(argc, argv, "qfloor", 0.0), fed = argd(argc, argv, "fed", -1.0);
  double gstep = argd(argc, argv, "gstep", 0.0), gto = argd(argc, argv, "gto", gam);
  const char *dump = arg(argc, argv, "dump", NULL);
  int earr = argi(argc, argv, "earr", 0);     /* 1: the outside level in the split is what arrives at the band, not the sending of the surface place */
  int openb = argi(argc, argv, "openb", 0);   /* 1: the interior field is held at zero on the base z = 1 */
  int np = n*(n+1)/2; double h = 1.0/n, lamq = qrate*lam, D = lamq*ell*ell;
  double feedc = qrate*(fed >= 0 ? fed : sqrt(2.0)*kap*ell);       /* amount entering the interior per unit of absorbed amount (times qrate) */
  double tiny = (efloor > 0) ? 1e-300 : 1e-12;
  double *a = malloc(sizeof(double)*np), *v = malloc(sizeof(double)*np), *M = calloc((size_t)np*n, sizeof(double));
  double *om = malloc(sizeof(double)*n), *reach = calloc(n, sizeof(double));
  for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++) { int x = idx(i, j);
    double sh = (j < i) ? 1.0 : 0.5; a[x] = sh*(i+0.5)/((double)n*n*n); v[x] = sh*(j+0.5)/((double)n*n*n); }
  for (int k = 0; k < n; k++) om[k] = (k+0.5)/((double)n*n);
  /* landing S: even in angle between straight across and straight down, averaged over the cell with weight y (as cone2) */
  for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++) { int x = idx(i, j); double W = 0;
    for (int gy = 0; gy < G; gy++) for (int gz = 0; gz < G; gz++) {
      double y = (i + (gy+0.5)/G)*h, z = (j + (gz+0.5)/G)*h; if (z >= y) continue;
      double w = y; W += w; double d = y - z, m = 0.5*(y + z);
      for (int k = 0; k < n; k++) { double s1 = fmax(z, k*h), s2 = fmin(y, (k+1)*h); if (s2 <= s1) continue;
        M[(size_t)x*n + k] += w*(2/M_PI)*(atan(2*(s2-m)/d) - atan(2*(s1-m)/d)); } }
    for (int k = 0; k < n; k++) M[(size_t)x*n + k] /= W; }
  for (int x = 0; x < np; x++) for (int k = 0; k < n; k++) reach[k] += a[x]*M[(size_t)x*n + k];

  /* interior operator, banded (half-width n): (I - dt A) q_new = q + dt feed  (as cone2, with lamq) */
  int w = n, bw = 2*w + 1; double *B = calloc((size_t)np*bw, sizeof(double));
#define BM(r,c) B[(size_t)(r)*bw + ((c)-(r)+w)]
  if (!ring) {
    for (int p = 0; p < np; p++) BM(p,p) = 1.0 + dt*lamq;
    for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++) { int p = idx(i, j);     /* interior cell: radius band j, depth band i */
      if (j + 1 <= i) { int p2 = idx(i, j+1); double C = D*(j+1)/n;
        BM(p,p) += dt*C/v[p]; BM(p,p2) -= dt*C/v[p]; BM(p2,p2) += dt*C/v[p2]; BM(p2,p) -= dt*C/v[p2]; }
      if (i + 1 < n) { int p2 = idx(i+1, j); double C = D*(j+0.5)/n;
        BM(p,p) += dt*C/v[p]; BM(p,p2) -= dt*C/v[p]; BM(p2,p2) += dt*C/v[p2]; BM(p2,p) -= dt*C/v[p2]; }
      if (openb && i == n-1) { double C = 2.0*D*(j+0.5)/n; BM(p,p) += dt*C/v[p]; } }
    for (int k = 0; k < np; k++) { double piv = BM(k,k); int rmax = k + w < np-1 ? k + w : np-1;
      for (int r = k+1; r <= rmax; r++) { double f = BM(r,k); if (f == 0.0) continue; f /= piv; BM(r,k) = f;
        for (int c = k+1; c <= rmax; c++) BM(r,c) -= f*BM(k,c); } }
  }
  double *e = malloc(sizeof(double)*np), *q = calloc(np, sizeof(double)), *sig = calloc(n, sizeof(double));
  double *arr = malloc(sizeof(double)*n), *R = malloc(sizeof(double)*n), *Ab = malloc(sizeof(double)*n), *s = malloc(sizeof(double)*n), *rhs = malloc(sizeof(double)*np);
  for (int x = 0; x < np; x++) { e[x] = (e0 >= 0 ? e0 : gam); q[x] = q0; }
  for (int k = 0; k < n; k++) sig[k] = q0;
  long nsteps = (long)ceil(tend/dt);

  for (;;) {     /* one pass per gain of the sweep */
    const char *status = "moving"; double t = 0; int quietcount = 0;
    double smin = 1e300, smax = -1e300, p2v = 0, p1v = 0, tlastpk = -1e300, tfirstpk = -1; long npk = 0;
    for (long step = 0; step < nsteps; step++) {
      for (int k = 0; k < n; k++) arr[k] = 0;
      for (int x = 0; x < np; x++) { double ae = a[x]*e[x]; if (ae == 0) continue; const double *Mx = &M[(size_t)x*n]; for (int k = 0; k < n; k++) arr[k] += Mx[k]*ae; }
      for (int k = 0; k < n; k++) { arr[k] /= om[k]; double Q = ring ? sig[k] : q[idx(k,k)], E = earr ? arr[k] : e[idx(k,k)];
        split(law, Q, E, &R[k], &Ab[k]); s[k] = R[k]*arr[k]*om[k]/reach[k]; }
      double change = 0, tot = 0;
      for (int x = 0; x < np; x++) { const double *Mx = &M[(size_t)x*n]; double b = 0; for (int k = 0; k < n; k++) b += Mx[k]*s[k];
        double target = gam*b/(1.0 + b), en = target + (e[x] - target)*exp(-rho*dt);
        if (en < efloor) en = efloor;
        double c = fabs(en - e[x])/(fabs(en) + tiny); if (c > change) change = c; e[x] = en; tot += a[x]*en; }
      if (ring) {
        for (int k = 0; k < n; k++) { double f = qrate*kap*Ab[k]*arr[k], sn = (sig[k] + dt*f)/(1.0 + dt*lamq);
          if (sn < qfloor) sn = qfloor;
          double c = fabs(sn - sig[k])/(fabs(sn) + tiny); if (c > change) change = c; sig[k] = sn; }
      } else {
        for (int p = 0; p < np; p++) rhs[p] = q[p];
        for (int k = 0; k < n; k++) { int p = idx(k,k); rhs[p] += dt*feedc*Ab[k]*arr[k]*om[k]/v[p]; }
        for (int k = 0; k < np; k++) { int rmax = k + w < np-1 ? k + w : np-1; for (int r = k+1; r <= rmax; r++) { double f = BM(r,k); if (f != 0.0) rhs[r] -= f*rhs[k]; } }
        for (int k = np-1; k >= 0; k--) { int cmax = k + w < np-1 ? k + w : np-1; double xx = rhs[k]; for (int c = k+1; c <= cmax; c++) xx -= BM(k,c)*rhs[c]; rhs[k] = xx/BM(k,k); }
        for (int p = 0; p < np; p++) { double qn = rhs[p]; if (qn < qfloor) qn = qfloor;
          double c = fabs(qn - q[p])/(fabs(qn) + tiny); if (c > change) change = c; q[p] = qn; }
      }
      t += dt;
      if (t > 0.5*tend) { if (tot < smin) smin = tot; if (tot > smax) smax = tot;
        if (p1v > p2v && p1v >= tot && p1v > 1e-6 && (t - dt) - tlastpk > 2.0) { npk++; if (tfirstpk < 0) tfirstpk = t - dt; tlastpk = t - dt; } }
      p2v = p1v; p1v = tot;
      if (tot < 1e-9 && !nosilent && efloor == 0.0) { status = "silent"; break; }
      if (change/dt < tol) { if (++quietcount > 200) { status = "rest"; break; } } else quietcount = 0;
    }
    /* measures of the final state */
    double tot = 0, qtot = 0, absb = 0, sent = 0, wsum = 0; int kbr = 0, kQ = 0, kf = -1;
    for (int x = 0; x < np; x++) tot += a[x]*e[x];
    if (ring) { for (int k = 0; k < n; k++) qtot += om[k]*sig[k]; } else { for (int p = 0; p < np; p++) qtot += v[p]*q[p]; }
    for (int k = 0; k < n; k++) { if (e[idx(k,k)] > e[idx(kbr,kbr)]) kbr = k;
      double Qk = ring ? sig[k] : q[idx(k,k)], Qb = ring ? sig[kQ] : q[idx(kQ,kQ)]; if (Qk > Qb) kQ = k;
      absb += Ab[k]*arr[k]*om[k]; sent += R[k]*arr[k]*om[k]; wsum += arr[k]*om[k];
      if (kf < 0 && e[idx(k,k)] > 1e-6) kf = k; }
    int moving = !strcmp(status, "moving");
    if (!strcmp(status, "rest") && tot < 1e-9) status = "dark";
    printf("gam=%.6f status=%s t=%.1f outside_total=%.6g inside_total=%.6g absorbed_rate=%.6g sentback=%.5f E_0=%.5g E_mid=%.5g E_rim=%.5g Q_0=%.5g Q_mid=%.5g Q_rim=%.5g R_0=%.4f R_mid=%.4f R_rim=%.4f first_lit_band=%d brightest_band=%d fullest_band=%d swing_min=%.4g swing_max=%.4g swing_period=%.4g\n",
           gam, status, t, tot, qtot, absb, wsum > 0 ? sent/wsum : 0.0, e[idx(0,0)], e[idx(n/2,n/2)], e[idx(n-1,n-1)],
           ring ? sig[0] : q[idx(0,0)], ring ? sig[n/2] : q[idx(n/2,n/2)], ring ? sig[n-1] : q[idx(n-1,n-1)], R[0], R[n/2], R[n-1], kf, kbr, kQ,
           moving ? smin : 0.0, moving ? smax : 0.0, (moving && npk > 1) ? (tlastpk - tfirstpk)/(npk - 1) : 0.0);
    if (prof) {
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
    fflush(stdout);
    if (gstep != 0.0 && strcmp(status, "silent") && ((gstep < 0 && gam + gstep >= gto - 1e-12) || (gstep > 0 && gam + gstep <= gto + 1e-12))) { gam += gstep; continue; }
    break;
  }
  if (dump) { FILE *f = fopen(dump, "w");
    for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++) fprintf(f, "E %d %d %.6g\n", i, j, e[idx(i,j)]);
    for (int i = 0; i < n; i++) for (int j = 0; j <= i; j++) fprintf(f, "Q %d %d %.6g\n", i, j, ring ? 0.0 : q[idx(i,j)]);
    for (int k = 0; k < n; k++) fprintf(f, "R %d %.6g\n", k, R[k]);
    fclose(f); }
  return 0;
}
