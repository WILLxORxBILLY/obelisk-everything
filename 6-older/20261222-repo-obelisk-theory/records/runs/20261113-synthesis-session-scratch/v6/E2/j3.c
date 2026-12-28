/* j3.c -- scratch engine for the three candidate joins on the ring lattice. Candidate only; nothing here is approved text.
   Places (i, j): i = radius band, j = depth band below A, 0 <= j <= min(i, n-1), i < I2. Core = i < n.
   Optional far field: Q depth-averaged radial cells beyond band I2-1, widths growing by `stretch` (reflecting at the far end).
   All rates are per unit m; t = m / n^2.  Usage: j3 key=value ...                                                          */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

typedef struct {
  int n, I2, Q, N2, N, ncore, nl, w;
  int *pi, *pj, *iscore, *core;
  double *a, *dep, *ycen;
  int *LA, *LB, *Lpull, *Lface;
  double *Lab, *Lba;
  int *surf; double *omega, *reach;
  int *mk1, *mk2; double *mw1, *mw2;
  double acore;
} Lat;

typedef struct {
  int join, scheme;
  double tau, kap, lam, mu, gam, alpha, rscale, tha, thd, gconst;
} Par;

static double share_f(int i, int j, int mode) { if (j < i) return 1.0; return mode == 0 ? 0.5 : 0.5 + 1.0/(12.0*(i+0.5)); }
static double ringP(int i) { return 2.0*(i+1)/(2*i+1); }
static double ringQ(int i) { return 2.0*(i+1)/(2*i+3); }
static inline double bern(double x) { if (fabs(x) < 1e-5) return 1.0 - 0.5*x + x*x/12.0; return x/expm1(x); }
static inline double clamp01(double x) { return x <= 0.0 ? 0.0 : (x >= 1.0 ? 1.0 : x); }

static Lat *build(int n, int I2, int Q, double stretch, int smode, double wd)
{
  Lat *L = calloc(1, sizeof(Lat));
  L->n = n; L->I2 = I2; L->Q = Q;
  int *off = malloc(sizeof(int)*(I2+1)); int N2 = 0;
  for (int i = 0; i < I2; i++) { off[i] = N2; N2 += (i < n-1 ? i : n-1) + 1; }
  off[I2] = N2; int N = N2 + Q; L->N2 = N2; L->N = N;
  L->pi = malloc(sizeof(int)*N); L->pj = malloc(sizeof(int)*N); L->iscore = calloc(N, sizeof(int));
  L->a = malloc(sizeof(double)*N); L->dep = malloc(sizeof(double)*N); L->ycen = malloc(sizeof(double)*N);
  L->mk1 = malloc(sizeof(int)*N); L->mk2 = malloc(sizeof(int)*N); L->mw1 = calloc(N, sizeof(double)); L->mw2 = calloc(N, sizeof(double));
  double n3 = (double)n*n*n; int nc = 0;
  for (int i = 0; i < I2; i++) for (int j = 0; j <= (i < n-1 ? i : n-1); j++) {
    int t = off[i] + j; L->pi[t] = i; L->pj[t] = j;
    L->a[t] = share_f(i, j, smode)*(i+0.5)/n3; L->dep[t] = (double)(i-j)/n; L->ycen[t] = (i+0.5)/n;
    L->iscore[t] = (i < n); if (i < n) nc++;
    L->mk1[t] = -1; L->mk2[t] = -1;
  }
  L->ncore = nc; L->core = malloc(sizeof(int)*nc); nc = 0; L->acore = 0.0;
  for (int t = 0; t < N2; t++) if (L->iscore[t]) { L->core[nc++] = t; L->acore += L->a[t]; }
  int maxl = 2*N2 + n + Q + 8;
  L->LA = malloc(sizeof(int)*maxl); L->LB = malloc(sizeof(int)*maxl); L->Lpull = malloc(sizeof(int)*maxl); L->Lface = malloc(sizeof(int)*maxl);
  L->Lab = malloc(sizeof(double)*maxl); L->Lba = malloc(sizeof(double)*maxl);
  int nl = 0;
  for (int i = 0; i < I2; i++) for (int j = 0; j <= (i < n-1 ? i : n-1); j++) {
    int A = off[i] + j;
    if (i+1 < I2) { int B = off[i+1] + j;
      L->LA[nl] = A; L->LB[nl] = B; L->Lab[nl] = ringP(i)/share_f(i, j, smode); L->Lba[nl] = ringQ(i)/share_f(i+1, j, smode);
      L->Lpull[nl] = (i+1 < n) ? 1 : 0; L->Lface[nl] = (i == n-1); nl++; }
    if (j+1 <= (i < n-1 ? i : n-1)) { int B = off[i] + j + 1;
      L->LA[nl] = A; L->LB[nl] = B; L->Lab[nl] = 1.0/share_f(i, j, smode); L->Lba[nl] = 1.0/share_f(i, j+1, smode);
      L->Lpull[nl] = (i < n) ? 2 : 0; L->Lface[nl] = 0; nl++; }
  }
  if (Q > 0) {
    double y = (double)I2/n, w0 = 1.0/n, wq = w0, wprev = w0;
    for (int q = 0; q < Q; q++) {
      int t = N2 + q; double ylo = y, yhi = y + wq;
      L->pi[t] = -1; L->pj[t] = -1; L->a[t] = 0.5*(yhi*yhi - ylo*ylo); L->ycen[t] = 0.5*(ylo+yhi); L->dep[t] = L->ycen[t] - 0.5;
      L->mk1[t] = -1; L->mk2[t] = -1;
      if (q == 0) {
        for (int j = 0; j < n; j++) { int A = off[I2-1] + j;
          double C = ylo*(1.0/n)/(0.5*(1.0/n + wq)*(double)n*n);
          L->LA[nl] = A; L->LB[nl] = t; L->Lab[nl] = C/L->a[A]; L->Lba[nl] = C/L->a[t]; L->Lpull[nl] = 0; L->Lface[nl] = 0; nl++; }
      } else {
        double C = ylo*1.0/(0.5*(wprev + wq)*(double)n*n);
        L->LA[nl] = t-1; L->LB[nl] = t; L->Lab[nl] = C/L->a[t-1]; L->Lba[nl] = C/L->a[t]; L->Lpull[nl] = 0; L->Lface[nl] = 0; nl++;
      }
      y = yhi; wprev = wq; wq *= stretch;
    }
  }
  L->nl = nl;
  int w = 1; for (int l = 0; l < nl; l++) { int d = L->LB[l] - L->LA[l]; if (d < 0) d = -d; if (d > w) w = d; }
  L->w = w;
  L->surf = malloc(sizeof(int)*n); L->omega = malloc(sizeof(double)*n); L->reach = calloc(n, sizeof(double));
  for (int k = 0; k < n; k++) { L->surf[k] = off[k] + k; L->omega[k] = (k+0.5)/((double)n*n); }
  for (int c = 0; c < L->ncore; c++) { int t = L->core[c]; int i = L->pi[t], j = L->pj[t];
    if (i == j) { L->mk1[t] = i; L->mw1[t] = 1.0; L->mk2[t] = -1; L->mw2[t] = 0.0; }
    else { L->mk1[t] = i; L->mw1[t] = wd; L->mk2[t] = j; L->mw2[t] = 1.0 - wd; }
    L->reach[L->mk1[t]] += L->a[t]*L->mw1[t]; if (L->mk2[t] >= 0) L->reach[L->mk2[t]] += L->a[t]*L->mw2[t];
  }
  free(off);
  return L;
}

static void fields(const Lat *L, const Par *P, const double *u, const double *s, double *arr, double *r, double *sent, double *gb)
{
  int n = L->n;
  if (P->join == 2) { for (int k = 0; k < n; k++) arr[k] = P->alpha*u[L->surf[k]]/L->omega[k]; }
  else {
    for (int k = 0; k < n; k++) arr[k] = 0.0;
    for (int c = 0; c < L->ncore; c++) { int t = L->core[c]; arr[L->mk1[t]] += L->mw1[t]*u[t]; if (L->mk2[t] >= 0) arr[L->mk2[t]] += L->mw2[t]*u[t]; }
    for (int k = 0; k < n; k++) arr[k] /= L->omega[k];
  }
  double rsc = (P->join == 2) ? P->rscale : 1.0;
  for (int k = 0; k < n; k++) { r[k] = clamp01(s[k]); sent[k] = rsc*r[k]*arr[k]*L->omega[k]/L->reach[k]; }
  for (int c = 0; c < L->ncore; c++) { int t = L->core[c];
    double b = L->mw1[t]*sent[L->mk1[t]]; if (L->mk2[t] >= 0) b += L->mw2[t]*sent[L->mk2[t]];
    gb[t] = b > 0.0 ? P->gam*b/(1.0+b) : 0.0; }
}

static inline void linkrates(const Lat *L, const Par *P, const double *gb, int l, double *rab, double *rba)
{
  double ab = L->Lab[l], ba = L->Lba[l];
  if (P->join == 3) {
    int pl = L->Lpull[l], A = L->LA[l], B = L->LB[l];
    if (pl == 1 && P->tha != 0.0) {
      double g = P->gconst >= 0.0 ? P->gconst : (P->scheme == 0 ? gb[B] : 0.5*(gb[A]+gb[B])); double p = P->tha*g;
      if (P->scheme == 0) ba *= 1.0 + p; else { ba *= bern(-p); ab *= bern(p); }
    } else if (pl == 2 && P->thd != 0.0) {
      double g = P->gconst >= 0.0 ? P->gconst : (P->scheme == 0 ? gb[A] : 0.5*(gb[A]+gb[B])); double p = P->thd*g;
      if (P->scheme == 0) ab *= 1.0 + p; else { ab *= bern(-p); ba *= bern(p); }
    }
  }
  *rab = ab; *rba = ba;
}

typedef struct { double *arr, *r, *sent, *gb; } Fld;

static void deriv(const Lat *L, const Par *P, const double *u, const double *s, double *du, double *ds, Fld *F)
{
  int N = L->N, n = L->n;
  fields(L, P, u, s, F->arr, F->r, F->sent, F->gb);
  for (int t = 0; t < N; t++) du[t] = -P->mu*u[t];
  for (int l = 0; l < L->nl; l++) { double rab, rba; linkrates(L, P, F->gb, l, &rab, &rba);
    int A = L->LA[l], B = L->LB[l]; double f = rab*u[A] - rba*u[B]; du[A] -= f; du[B] += f; }
  if (P->join == 1) { for (int c = 0; c < L->ncore; c++) { int t = L->core[c]; du[t] += P->tau*(L->a[t]*F->gb[t] - u[t]); } }
  else if (P->join == 2) {
    for (int c = 0; c < L->ncore; c++) { int t = L->core[c]; du[t] += P->tau*L->a[t]*F->gb[t]; }
    for (int k = 0; k < n; k++) { int t = L->surf[k]; du[t] -= (1.0 - F->r[k])*P->alpha*u[t]; }
  }
  for (int k = 0; k < n; k++) ds[k] = P->kap*(1.0 - F->r[k])*F->arr[k] - P->lam*s[k];
}

static double maxrate(const Lat *L, const Par *P)
{
  int N = L->N; double *out = calloc(N, sizeof(double)); double mx = 0.0;
  double ma = 1.0, md = 1.0, mau = 1.0, mdu = 1.0;
  if (P->join == 3) { double g = P->gconst >= 0.0 ? P->gconst : P->gam;
    if (P->scheme == 0) { ma = 1.0 + P->tha*g; md = 1.0 + P->thd*g; }
    else { ma = bern(-P->tha*g); md = bern(-P->thd*g); } }
  for (int l = 0; l < L->nl; l++) { int A = L->LA[l], B = L->LB[l]; double ab = L->Lab[l], ba = L->Lba[l];
    if (L->Lpull[l] == 1) { ba *= ma; ab *= mau; } else if (L->Lpull[l] == 2) { ab *= md; ba *= mdu; }
    out[A] += ab; out[B] += ba; }
  for (int t = 0; t < N; t++) { double x = out[t] + P->mu; if (P->join == 1 && L->iscore[t]) x += P->tau; if (x > mx) mx = x; }
  if (P->join == 2) { for (int k = 0; k < L->n; k++) { double x = out[L->surf[k]] + P->mu + P->alpha; if (x > mx) mx = x; } }
  free(out); return mx;
}

typedef struct { double U, Uc, G, Gc, Lam, take, made, PA, Psurf, Pnear, ybar, smax, smin, gbar; } Meas;

static void measure(const Lat *L, const Par *P, const double *u, const double *s, Fld *F, Meas *M)
{
  int N = L->N, n = L->n; double U = 0, Uc = 0, G = 0, Gc = 0, PA = 0, Ps = 0, Pn = 0, yb = 0, gb = 0;
  fields(L, P, u, s, F->arr, F->r, F->sent, F->gb);
  for (int t = 0; t < N; t++) { U += u[t]; G += L->dep[t]*u[t]; }
  for (int c = 0; c < L->ncore; c++) { int t = L->core[c]; Uc += u[t]; Gc += L->dep[t]*u[t];
    if (6*L->pi[t] < n) PA += u[t];                       /* within a sixth of the base radius of the centre line */
    if (L->pi[t] == L->pj[t]) Ps += u[t];                 /* on the surface places */
    if (6*(L->pi[t]-L->pj[t]) < n) Pn += u[t];            /* departure below 1/6 */
    yb += L->ycen[t]*u[t]; gb += L->a[t]*F->gb[t]; }
  double Lam = 0; for (int l = 0; l < L->nl; l++) if (L->Lface[l]) Lam += L->Lab[l]*u[L->LA[l]] - L->Lba[l]*u[L->LB[l]];
  double take = 0, made = 0;
  if (P->join == 2) for (int k = 0; k < n; k++) take += (1.0 - F->r[k])*P->alpha*u[L->surf[k]];
  if (P->join == 1 || P->join == 2) for (int c = 0; c < L->ncore; c++) { int t = L->core[c]; made += P->tau*L->a[t]*F->gb[t]; }
  double smax = 0, smin = 1e300; for (int k = 0; k < n; k++) { if (s[k] > smax) smax = s[k]; if (s[k] < smin) smin = s[k]; }
  M->U = U; M->Uc = Uc; M->G = G; M->Gc = Gc; M->Lam = Lam; M->take = take; M->made = made;
  M->PA = Uc > 0 ? PA/Uc : 0; M->Psurf = Uc > 0 ? Ps/Uc : 0; M->Pnear = Uc > 0 ? Pn/Uc : 0; M->ybar = Uc > 0 ? yb/Uc : 0;
  M->smax = smax; M->smin = smin; M->gbar = gb/L->acore/(P->gam > 0 ? P->gam : 1.0);
}

/* ---------- implicit step (backward Euler, rates and sources held from the start of the step), banded LU without pivoting ---------- */
typedef struct { double *Mb, *rhs; Fld F; double *tmp_s; } Work;

static void be_step(const Lat *L, const Par *P, const double *u, const double *s, double h, double *un, double *sn, Work *W)
{
  int N = L->N, n = L->n, w = L->w, bw = 2*w + 1;
  Fld *F = &W->F; double *Mb = W->Mb;
  fields(L, P, u, s, F->arr, F->r, F->sent, F->gb);
  memset(Mb, 0, sizeof(double)*(size_t)N*bw);
#define MB(r,c) Mb[(size_t)(r)*bw + ((c)-(r)+w)]
  for (int t = 0; t < N; t++) { MB(t,t) = 1.0 + h*P->mu; un[t] = u[t]; }
  for (int l = 0; l < L->nl; l++) { double rab, rba; linkrates(L, P, F->gb, l, &rab, &rba); int A = L->LA[l], B = L->LB[l];
    MB(A,A) += h*rab; MB(B,A) -= h*rab; MB(B,B) += h*rba; MB(A,B) -= h*rba; }
  if (P->join == 1) { for (int c = 0; c < L->ncore; c++) { int t = L->core[c]; MB(t,t) += h*P->tau; un[t] += h*P->tau*L->a[t]*F->gb[t]; } }
  else if (P->join == 2) {
    for (int c = 0; c < L->ncore; c++) { int t = L->core[c]; un[t] += h*P->tau*L->a[t]*F->gb[t]; }
    for (int k = 0; k < n; k++) { int t = L->surf[k]; MB(t,t) += h*(1.0 - F->r[k])*P->alpha; }
  }
  for (int k = 0; k < N; k++) { double piv = MB(k,k); int rmax = k + w < N-1 ? k + w : N-1;
    for (int r = k+1; r <= rmax; r++) { double f = MB(r,k); if (f == 0.0) continue; f /= piv;
      double *rr = &Mb[(size_t)r*bw + (k - r + w)], *rk = &Mb[(size_t)k*bw + w];
      for (int c = 1; c <= rmax - k; c++) rr[c] -= f*rk[c];
      un[r] -= f*un[k]; } }
  for (int k = N-1; k >= 0; k--) { int cmax = k + w < N-1 ? k + w : N-1; double x = un[k]; double *rk = &Mb[(size_t)k*bw + w];
    for (int c = 1; c <= cmax - k; c++) x -= rk[c]*un[k+c];
    un[k] = x/rk[0]; }
#undef MB
  /* stores: exact step of the (piecewise linear) store law with the arrivals of the new amounts */
  fields(L, P, un, s, F->arr, F->r, F->sent, F->gb);
  for (int k = 0; k < n; k++) { double rate = P->kap*F->arr[k] + P->lam, rest = rate > 0 ? P->kap*F->arr[k]/rate : 0.0;
    sn[k] = rest + (clamp01(s[k]) - rest)*exp(-rate*h); }
}

/* ---------- main ---------- */
static const char *arg(int argc, char **argv, const char *key, const char *def)
{ size_t kl = strlen(key); for (int i = 1; i < argc; i++) if (!strncmp(argv[i], key, kl) && argv[i][kl] == '=') return argv[i] + kl + 1; return def; }
static double argd(int argc, char **argv, const char *key, double def) { const char *s = arg(argc, argv, key, NULL); return s ? atof(s) : def; }
static int argi(int argc, char **argv, const char *key, int def) { const char *s = arg(argc, argv, key, NULL); return s ? atoi(s) : def; }

static void print_meas(const Lat *L, const Par *P, double t, double U0, const Meas *M)
{
  double n2 = (double)L->n*L->n;
  printf("t=%.6g S=%.8g U=%.8g Uc=%.8g M=%.6g Mc=%.6g Lam_t=%.6g PA=%.5g Psurf=%.5g Pnear=%.5g ybar=%.5g smax=%.5g smin=%.5g gbar=%.5g take_t=%.6g made_t=%.6g\n",
         t, M->Uc/U0, M->U, M->Uc, M->U > 0 ? M->G/M->U : 0.0, M->Uc > 0 ? M->Gc/M->Uc : 0.0, M->Lam*n2, M->PA, M->Psurf, M->Pnear, M->ybar, M->smax, M->smin, M->gbar, M->take*n2, M->made*n2);
}

int main(int argc, char **argv)
{
  int n = argi(argc, argv, "n", 6); double R2 = argd(argc, argv, "R2", 20.0); int Q = argi(argc, argv, "Q", 0);
  double stretch = argd(argc, argv, "stretch", 1.08); int smode = argi(argc, argv, "share", 0); double wd = argd(argc, argv, "wd", 0.5);
  Par P; P.join = argi(argc, argv, "join", 3); P.scheme = argi(argc, argv, "scheme", 0);
  P.tau = argd(argc, argv, "tau", 1.0); P.kap = argd(argc, argv, "kap", 1.0); P.lam = argd(argc, argv, "lam", 0.75); P.mu = argd(argc, argv, "mu", 0.0);
  P.gam = argd(argc, argv, "gam", 4.0); P.alpha = argd(argc, argv, "alpha", 0.0); P.rscale = argd(argc, argv, "rscale", 1.0);
  P.tha = argd(argc, argv, "tha", 0.0); P.thd = argd(argc, argv, "thd", 0.0); P.gconst = argd(argc, argv, "gconst", -1.0);
  double E0 = argd(argc, argv, "E0", 1.0), sig0 = argd(argc, argv, "sig0", 0.0); int everywhere = argi(argc, argv, "everywhere", 0);
  const char *mode = arg(argc, argv, "mode", "rk4");
  double tend = argd(argc, argv, "tend", 5.0), cfl = argd(argc, argv, "cfl", 0.25), tol = argd(argc, argv, "tol", 1e-3);
  int perdec = argi(argc, argv, "perdec", 4); double t0out = argd(argc, argv, "t0out", 0.01);
  const char *outs = arg(argc, argv, "outs", NULL), *dump = arg(argc, argv, "dump", NULL), *load = arg(argc, argv, "load", NULL);
  int quiet = argi(argc, argv, "quiet", 0);
  int I2 = (int)floor(R2*n + 0.5);
  Lat *L = build(n, I2, Q, stretch, smode, wd); int N = L->N; double n2 = (double)n*n;
  double *u = calloc(N, sizeof(double)), *s = calloc(n, sizeof(double));
  for (int t = 0; t < N; t++) if (everywhere || L->iscore[t]) u[t] = E0*L->a[t];
  for (int k = 0; k < n; k++) s[k] = sig0;
  if (load) { FILE *f = fopen(load, "rb"); if (!f) { fprintf(stderr, "cannot load %s\n", load); return 2; }
    if (fread(u, sizeof(double), N, f) != (size_t)N || fread(s, sizeof(double), n, f) != (size_t)n) { fprintf(stderr, "bad state file\n"); return 2; } fclose(f);
    double sc = argd(argc, argv, "loadscale", 1.0); if (sc != 1.0) for (int t = 0; t < N; t++) u[t] *= sc; }
  Fld F; F.arr = malloc(sizeof(double)*n); F.r = malloc(sizeof(double)*n); F.sent = malloc(sizeof(double)*n); F.gb = calloc(N, sizeof(double));
  Meas M; measure(L, &P, u, s, &F, &M); double U0 = M.U; if (U0 <= 0) U0 = 1.0;
  double far_edge = 0; for (int t = 0; t < N; t++) if (L->ycen[t] > far_edge) far_edge = L->ycen[t];
  if (!quiet) printf("# n=%d I2=%d Q=%d N=%d ncore=%d w=%d acore=%.8g far=%.5g join=%d scheme=%d tha=%g thd=%g gam=%g mu=%g tau=%g kap=%g lam=%g alpha=%g rscale=%g gconst=%g E0=%g\n",
         n, I2, Q, N, L->ncore, L->w, L->acore, far_edge, P.join, P.scheme, P.tha, P.thd, P.gam, P.mu, P.tau, P.kap, P.lam, P.alpha, P.rscale, P.gconst, E0);
  double levels[5] = {0.9, 0.75, 0.5, 0.25, 0.1}; double tcross[5] = {-1, -1, -1, -1, -1};
  double mend = tend*n2, m = 0.0;

  if (!strcmp(mode, "rk4")) {
    double outt[512]; int no = 0;
    if (outs) { char *buf = strdup(outs); for (char *tok = strtok(buf, ","); tok && no < 512; tok = strtok(NULL, ",")) outt[no++] = atof(tok); free(buf); }
    else { outt[no++] = tend; }
    double mr = maxrate(L, &P), hmax = cfl/mr;
    double *k1 = malloc(sizeof(double)*N), *k2 = malloc(sizeof(double)*N), *k3 = malloc(sizeof(double)*N), *k4 = malloc(sizeof(double)*N), *ut = malloc(sizeof(double)*N);
    double *q1 = malloc(sizeof(double)*n), *q2 = malloc(sizeof(double)*n), *q3 = malloc(sizeof(double)*n), *q4 = malloc(sizeof(double)*n), *st = malloc(sizeof(double)*n);
    int io = 0; double Sprev = M.Uc/U0, mprev = 0.0; long steps = 0;
    while (io < no) {
      double mt = outt[io]*n2;
      while (m < mt - 1e-12*mt) {
        deriv(L, &P, u, s, k1, q1, &F);
        double amax = 0; for (int k = 0; k < n; k++) if (F.arr[k] > amax) amax = F.arr[k];
        double h = hmax, hs = cfl/(P.kap*amax + P.lam + 1e-300); if (hs < h) h = hs; if (m + h > mt) h = mt - m;
        for (int t = 0; t < N; t++) ut[t] = u[t] + 0.5*h*k1[t]; for (int k = 0; k < n; k++) st[k] = s[k] + 0.5*h*q1[k];
        deriv(L, &P, ut, st, k2, q2, &F);
        for (int t = 0; t < N; t++) ut[t] = u[t] + 0.5*h*k2[t]; for (int k = 0; k < n; k++) st[k] = s[k] + 0.5*h*q2[k];
        deriv(L, &P, ut, st, k3, q3, &F);
        for (int t = 0; t < N; t++) ut[t] = u[t] + h*k3[t]; for (int k = 0; k < n; k++) st[k] = s[k] + h*q3[k];
        deriv(L, &P, ut, st, k4, q4, &F);
        for (int t = 0; t < N; t++) u[t] += h/6.0*(k1[t] + 2*k2[t] + 2*k3[t] + k4[t]);
        for (int k = 0; k < n; k++) s[k] += h/6.0*(q1[k] + 2*q2[k] + 2*q3[k] + q4[k]);
        m += h; steps++;
        double Uc = 0; for (int c = 0; c < L->ncore; c++) Uc += u[L->core[c]]; double S = Uc/U0;
        for (int v = 0; v < 5; v++) if (tcross[v] < 0 && Sprev > levels[v] && S <= levels[v]) tcross[v] = (mprev + (m - mprev)*(Sprev - levels[v])/(Sprev - S))/n2;
        Sprev = S; mprev = m;
      }
      measure(L, &P, u, s, &F, &M); print_meas(L, &P, outt[io], U0, &M); io++;
    }
    if (!quiet) printf("# steps=%ld\n", steps);
  } else if (!strcmp(mode, "imp") || !strcmp(mode, "settle")) {
    int settle = !strcmp(mode, "settle");
    Work W; W.Mb = malloc(sizeof(double)*(size_t)N*(2*L->w+1)); W.F = F;
    double *u1 = malloc(sizeof(double)*N), *ua = malloc(sizeof(double)*N), *u2 = malloc(sizeof(double)*N);
    double *s1 = malloc(sizeof(double)*n), *sa = malloc(sizeof(double)*n), *s2 = malloc(sizeof(double)*n);
    double h = argd(argc, argv, "h0", 1e-3/maxrate(L, &P)); double hcap = argd(argc, argv, "hcap", 1e300);
    double nextout = t0out; double ratio = pow(10.0, 1.0/perdec); long steps = 0, rej = 0;
    double Sprev = M.Uc/U0, mprev = 0.0; double epsf = argd(argc, argv, "epsf", 1e-9)*U0/L->acore; int done = 0; const char *status = "tend";
    double rest_tol = argd(argc, argv, "rest", 1e-9), silent_floor = argd(argc, argv, "floor", 1e-7);
    while (m < mend && !done) {
      if (h > hcap) h = hcap; if (m + h > mend) h = mend - m;
      be_step(L, &P, u, s, h, u1, s1, &W);
      be_step(L, &P, u, s, 0.5*h, ua, sa, &W);
      be_step(L, &P, ua, sa, 0.5*h, u2, s2, &W);
      double err = 0;
      for (int t = 0; t < N; t++) { double e = fabs(u1[t] - u2[t])/(fabs(u2[t]) + epsf*L->a[t]); if (e > err) err = e; }
      for (int k = 0; k < n; k++) { double e = fabs(s1[k] - s2[k]); if (e > err) err = e; }
      if (err > tol && h > 1e-14) { h *= fmax(0.2, 0.9*sqrt(tol/err)); rej++; continue; }
      int neg = 0; for (int t = 0; t < N; t++) { double x = 2.0*u2[t] - u1[t]; if (x < 0.0) { neg = 1; break; } }
      double dUrel = 0, Unew = 0, Uold = 0;
      for (int t = 0; t < N; t++) { double x = neg ? u2[t] : 2.0*u2[t] - u1[t]; Uold += u[t]; Unew += x; double d = fabs(x - u[t])/(fabs(x) + epsf*L->a[t]); if (d > dUrel) dUrel = d; u[t] = x; }
      double dS = 0; for (int k = 0; k < n; k++) { double x = clamp01(2.0*s2[k] - s1[k]); if (fabs(x - s[k]) > dS) dS = fabs(x - s[k]); s[k] = x; }
      m += h; steps++;
      double Uc = 0; for (int c = 0; c < L->ncore; c++) Uc += u[L->core[c]]; double S = Uc/U0;
      for (int v = 0; v < 5; v++) if (tcross[v] < 0 && Sprev > levels[v] && S <= levels[v]) tcross[v] = (mprev + (m - mprev)*(Sprev - levels[v])/(Sprev - S))/n2;
      Sprev = S; mprev = m;
      if (!settle) { while (m/n2 >= nextout*(1 - 1e-12) && nextout <= tend*(1 + 1e-9)) { measure(L, &P, u, s, &F, &M); print_meas(L, &P, m/n2, U0, &M); nextout *= ratio; } }
      else {
        if (Uc/L->acore < silent_floor) { status = "silent"; done = 1; }
        else if (dUrel/h < rest_tol && dS/h < rest_tol && steps > 20) { status = "lit"; done = 1; }
      }
      h *= fmin(2.0, fmax(0.3, 0.9*sqrt(tol/(err + 1e-300))));
    }
    measure(L, &P, u, s, &F, &M);
    if (settle) { printf("status=%s m=%.6g ", done ? status : "slow", m); print_meas(L, &P, m/n2, U0, &M); }
    if (!quiet) printf("# steps=%ld rejected=%ld\n", steps, rej);
  } else { fprintf(stderr, "unknown mode\n"); return 2; }
  printf("cross:"); for (int v = 0; v < 5; v++) printf(" t%g=%.6g", levels[v], tcross[v]); printf("\n");
  if (argi(argc, argv, "bands", 0)) {     /* band densities outside the core, and store levels */
    printf("stores:"); for (int k = 0; k < n; k++) printf(" %.6g", s[k]); printf("\n");
    printf("coreprofile(i: amount share of band i):");
    { double *bs = calloc(n, sizeof(double)), Uc = 0; for (int c = 0; c < L->ncore; c++) { bs[L->pi[L->core[c]]] += u[L->core[c]]; Uc += u[L->core[c]]; }
      for (int i = 0; i < n; i++) printf(" %.5g", bs[i]/Uc); printf("\n"); free(bs); }
    int nb = argi(argc, argv, "bands", 0); printf("phi:");
    for (int i = n; i < n + nb && i < I2; i++) { double su = 0, sa2 = 0; for (int t = 0; t < L->N2; t++) if (L->pi[t] == i) { su += u[t]; sa2 += L->a[t]; } printf(" %.8g", su/sa2); } printf("\n");
  }
  if (dump) { FILE *f = fopen(dump, "wb"); fwrite(u, sizeof(double), N, f); fwrite(s, sizeof(double), n, f); fclose(f); }
  return 0;
}
