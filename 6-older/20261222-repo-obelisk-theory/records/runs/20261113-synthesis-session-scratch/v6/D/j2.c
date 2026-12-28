// Repaired Join 2, built from SPEC.md. Rest states by Newton + continuation in U; time stepping by RK4.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

static int n, I, N, NC;        // grid, radius bands, places, core places
static int *pi_, *pj_, *surf;  // place coords; surf[k] = index of (k,k)
static double *sh, *aa, *dd;
static int nl; static int *lp, *lq; static double *rpq, *rqp; // links
static double tau, lam, mu, kap, alpha, rho, gam, wd, wa;
static int trueshare = 0;
static double *omega, *reach;
// landing: core place x lands on band i (down) weight wd, band j (across) weight wa; diag weight 1
static int idx(int i, int j) { if (i < n) return i*(i+1)/2 + j; return n*(n+1)/2 + (i-n)*n + j; }
static double share(int i, int j) {
  if (j < i) return 1.0;
  if (trueshare) return 0.5 + 1.0/(12.0*(i+0.5));
  return 0.5;
}
static void build(void) {
  N = idx(I-1, n-1) + 1; NC = n*(n+1)/2;
  pi_ = malloc(N*sizeof(int)); pj_ = malloc(N*sizeof(int)); surf = malloc(n*sizeof(int));
  sh = malloc(N*sizeof(double)); aa = malloc(N*sizeof(double)); dd = malloc(N*sizeof(double));
  for (int i = 0; i < I; i++) { int jm = i < n-1 ? i : n-1;
    for (int j = 0; j <= jm; j++) { int x = idx(i,j); pi_[x]=i; pj_[x]=j; sh[x]=share(i,j);
      aa[x] = sh[x]*(i+0.5)/((double)n*n*n); dd[x] = (double)(i-j)/n; } }
  for (int k = 0; k < n; k++) surf[k] = idx(k,k);
  lp = malloc(2*N*sizeof(int)); lq = malloc(2*N*sizeof(int)); rpq = malloc(2*N*sizeof(double)); rqp = malloc(2*N*sizeof(double));
  nl = 0;
  for (int i = 0; i < I; i++) { int jm = i < n-1 ? i : n-1;
    for (int j = 0; j <= jm; j++) {
      if (i+1 < I) { double P = 2.0*(i+1)/(2*i+1), Q = 2.0*(i+1)/(2*i+3);
        lp[nl]=idx(i,j); lq[nl]=idx(i+1,j); rpq[nl]=P/share(i,j); rqp[nl]=Q/share(i+1,j); nl++; }
      if (j+1 <= jm) { lp[nl]=idx(i,j); lq[nl]=idx(i,j+1); rpq[nl]=1.0/share(i,j); rqp[nl]=1.0/share(i,j+1); nl++; }
    } }
  omega = malloc(n*sizeof(double)); reach = calloc(n, sizeof(double));
  for (int k = 0; k < n; k++) omega[k] = (k+0.5)/((double)n*n);
  for (int x = 0; x < NC; x++) { int i = pi_[x], j = pj_[x];
    if (i == j) reach[i] += aa[x]; else { reach[i] += aa[x]*wd; reach[j] += aa[x]*wa; } }
}
static void netflow(const double *u, double *out) {
  memset(out, 0, N*sizeof(double));
  for (int l = 0; l < nl; l++) { double f = rpq[l]*u[lp[l]] - rqp[l]*u[lq[l]]; out[lp[l]] -= f; out[lq[l]] += f; }
}
static double bval(int x, const double *sent) { int i = pi_[x], j = pj_[x];
  if (i == j) return sent[i]; return wd*sent[i] + wa*sent[j]; }

// ---------- rest equations ----------
static double *F, *Fg, *J; // J dense N*N (only band used)
static double rr[4096], sent[4096], dsent[4096], dT[4096], Tk[4096];
static void rest_res(const double *u, double g_, int wantJ) {
  for (int k = 0; k < n; k++) { double s = u[surf[k]], c = kap*alpha/omega[k];
    double den = lam + c*s; rr[k] = c*s/den; Tk[k] = alpha*s*lam/den;
    sent[k] = rho*rr[k]*alpha*s/reach[k];
    dsent[k] = rho*alpha/reach[k]*(rr[k] + s*c*lam/(den*den));
    dT[k] = alpha*lam*lam/(den*den); }
  netflow(u, F);
  for (int x = 0; x < N; x++) F[x] -= mu*u[x];
  for (int x = 0; x < NC; x++) { double b = bval(x, sent); F[x] += tau*aa[x]*g_*b/(1+b); Fg[x] = tau*aa[x]*b/(1+b); }
  for (int x = NC; x < N; x++) Fg[x] = 0;
  for (int k = 0; k < n; k++) F[surf[k]] -= Tk[k];
  if (!wantJ) return;
  // assemble J (assumed zeroed in band beforehand by caller)
  for (int l = 0; l < nl; l++) { int p = lp[l], q = lq[l];
    J[(size_t)p*N+p] -= rpq[l]; J[(size_t)p*N+q] += rqp[l]; J[(size_t)q*N+p] += rpq[l]; J[(size_t)q*N+q] -= rqp[l]; }
  for (int x = 0; x < N; x++) J[(size_t)x*N+x] -= mu;
  for (int x = 0; x < NC; x++) { double b = bval(x, sent); double gp = tau*aa[x]*g_/((1+b)*(1+b));
    int i = pi_[x], j = pj_[x];
    if (i == j) J[(size_t)x*N+surf[i]] += gp*dsent[i];
    else { J[(size_t)x*N+surf[i]] += gp*wd*dsent[i]; J[(size_t)x*N+surf[j]] += gp*wa*dsent[j]; } }
  for (int k = 0; k < n; k++) J[(size_t)surf[k]*N+surf[k]] -= dT[k];
}
static int KL, KU;
static void zeroJ(void) { for (int r = 0; r < N; r++) { int c0 = r-KL-1; if (c0<0) c0=0; int c1 = r+KU+KL+1; if (c1>N-1) c1=N-1;
  memset(J+(size_t)r*N+c0, 0, (c1-c0+1)*sizeof(double)); } }
static int *piv;
// banded LU with partial pivoting on dense storage
static void lu(void) {
  for (int c = 0; c < N; c++) {
    int rmax = c+KL; if (rmax > N-1) rmax = N-1; int cmax = c+KL+KU; if (cmax > N-1) cmax = N-1;
    int p = c; double best = fabs(J[(size_t)c*N+c]);
    for (int r = c+1; r <= rmax; r++) { double v = fabs(J[(size_t)r*N+c]); if (v > best) { best = v; p = r; } }
    piv[c] = p;
    if (p != c) for (int cc = c; cc <= cmax; cc++) { double t = J[(size_t)c*N+cc]; J[(size_t)c*N+cc] = J[(size_t)p*N+cc]; J[(size_t)p*N+cc] = t; }
    double d = J[(size_t)c*N+c]; if (d == 0) d = 1e-300;
    for (int r = c+1; r <= rmax; r++) { double f = J[(size_t)r*N+c]/d; if (f == 0) continue; J[(size_t)r*N+c] = f;
      double *Rr = J+(size_t)r*N, *Rc = J+(size_t)c*N; for (int cc = c+1; cc <= cmax; cc++) Rr[cc] -= f*Rc[cc]; }
  }
}
static void solve(double *b) {
  for (int c = 0; c < N; c++) { int p = piv[c]; if (p != c) { double t = b[c]; b[c] = b[p]; b[p] = t; }
    int rmax = c+KL; if (rmax > N-1) rmax = N-1; for (int r = c+1; r <= rmax; r++) b[r] -= J[(size_t)r*N+c]*b[c]; }
  for (int c = N-1; c >= 0; c--) { int cmax = c+KL+KU; if (cmax > N-1) cmax = N-1; double s = b[c];
    for (int cc = c+1; cc <= cmax; cc++) s -= J[(size_t)c*N+cc]*b[cc]; b[c] = s/J[(size_t)c*N+c]; }
}
static double sumv(const double *v) { double s = 0; for (int x = 0; x < N; x++) s += v[x]; return s; }
static double nrm(const double *v) { double s = 0; for (int x = 0; x < N; x++) s += v[x]*v[x]; return sqrt(s); }
// Newton at fixed gamma
static int newton_g(double *u, double g_) {
  double *x1 = malloc(N*sizeof(double));
  for (int it = 0; it < 60; it++) {
    zeroJ(); rest_res(u, g_, 1); double r = nrm(F), us = nrm(u);
    if (r < 1e-13*(us+1e-30) ) { free(x1); return it; }
    lu(); memcpy(x1, F, N*sizeof(double)); solve(x1);
    for (int x = 0; x < N; x++) u[x] -= x1[x];
  }
  free(x1); return -1;
}
// Newton at fixed U total: unknowns u, gamma
static int newton_U(double *u, double *g_, double Ut) {
  double *x1 = malloc(N*sizeof(double)), *x2 = malloc(N*sizeof(double));
  for (int it = 0; it < 60; it++) {
    zeroJ(); rest_res(u, *g_, 1); double r = nrm(F), us = nrm(u);
    double cU = sumv(u) - Ut;
    if (r < 1e-13*us && fabs(cU) < 1e-13*Ut && it > 0) { free(x1); free(x2); return it; }
    lu(); memcpy(x1, F, N*sizeof(double)); solve(x1); memcpy(x2, Fg, N*sizeof(double)); solve(x2);
    // J du + Fg dg = -F ; sum du = -cU
    double dg = (-cU + sumv(x1))/(-sumv(x2));
    // du = -x1 - dg x2
    for (int x = 0; x < N; x++) u[x] += -x1[x] - dg*x2[x];
    *g_ += dg;
  }
  free(x1); free(x2); return -1;
}
// ---------- time stepping ----------
static double *k1,*k2,*k3,*k4,*tmp, sg1[4096],sg2[4096],sg3[4096],sg4[4096],sgt[4096];
static void dyn(const double *u, const double *sig, double *du, double *dsig) {
  double sn[4096], r_[4096];
  for (int k = 0; k < n; k++) { double r = sig[k]; if (r < 0) r = 0; if (r > 1) r = 1; r_[k] = r;
    double s = u[surf[k]]; sn[k] = rho*r*alpha*s/reach[k];
    dsig[k] = kap*(1-r)*alpha*s/omega[k] - lam*sig[k]; }
  netflow(u, du);
  for (int x = 0; x < N; x++) du[x] -= mu*u[x];
  for (int x = 0; x < NC; x++) { double b = bval(x, sn); du[x] += tau*aa[x]*gam*b/(1+b); }
  for (int k = 0; k < n; k++) du[surf[k]] -= (1-r_[k])*alpha*u[surf[k]];
}
static void rk4(double *u, double *sig, double dt) {
  dyn(u, sig, k1, sg1);
  for (int x=0;x<N;x++) tmp[x]=u[x]+0.5*dt*k1[x]; for(int k=0;k<n;k++) sgt[k]=sig[k]+0.5*dt*sg1[k];
  dyn(tmp, sgt, k2, sg2);
  for (int x=0;x<N;x++) tmp[x]=u[x]+0.5*dt*k2[x]; for(int k=0;k<n;k++) sgt[k]=sig[k]+0.5*dt*sg2[k];
  dyn(tmp, sgt, k3, sg3);
  for (int x=0;x<N;x++) tmp[x]=u[x]+dt*k3[x]; for(int k=0;k<n;k++) sgt[k]=sig[k]+dt*sg3[k];
  dyn(tmp, sgt, k4, sg4);
  for (int x=0;x<N;x++) u[x]+=dt/6*(k1[x]+2*k2[x]+2*k3[x]+k4[x]);
  for (int k=0;k<n;k++) sig[k]+=dt/6*(sg1[k]+2*sg2[k]+2*sg3[k]+sg4[k]);
}
static double Ucore(const double *u) { double s = 0; for (int x = 0; x < NC; x++) s += u[x]; return s; }
// run in t-units; returns final U_core; prints trace optionally
static double run(double *u, double *sig, double T, double dtm, int trace) {
  long steps = (long)ceil(T*n*n/dtm); double dt = T*n*n/steps;
  for (long s = 0; s < steps; s++) { rk4(u, sig, dt);
    if (trace && (s % (steps/20 ? steps/20 : 1) == 0)) printf("  t=%.3f Ucore=%.6e U=%.6e\n", (s+1)*dt/(n*n), Ucore(u), sumv(u)); }
  return Ucore(u);
}
static void report(const double *u, double g_, const char *tag) {
  rest_res(u, g_, 0);
  double U = sumv(u), Uc = Ucore(u), Md = 0, Mc = 0;
  for (int x = 0; x < N; x++) Md += dd[x]*u[x]; for (int x = 0; x < NC; x++) Mc += dd[x]*u[x];
  double Lam = 0; for (int j = 0; j < n; j++) { double P = 2.0*n/(2*n-1), Q = 2.0*n/(2*n+1);
    Lam += P/share(n-1,j)*u[idx(n-1,j)] - Q/share(n,j)*u[idx(n,j)]; }
  double take = 0, made = 0; for (int k = 0; k < n; k++) take += Tk[k];
  for (int x = 0; x < NC; x++) { double b = bval(x, sent); made += tau*aa[x]*g_*b/(1+b); }
  double cc = 0; for (int x = 0; x < NC; x++) cc += aa[x]; // core count
  double outer = 0; for (int j = 0; j < n; j++) outer += u[idx(I-1,j)];
  printf("%s gamma=%.10f U=%.10e Uc=%.10e Mc=%.10f M=%.10f Lam_t=%.10e take_t=%.10e made_t=%.10e\n", tag, g_, U, Uc, Mc/Uc, Md/U,
    Lam*n*n, take*n*n, made*n*n);
  printf("%s budget: made-take-muU=%.3e (rel %.2e); Lam-mu(U-Uc)=%.3e (rel %.2e); bound tau*g*cc/mu=%.6e U/bound=%.4f outer/U=%.2e resid=%.2e\n",
    tag, made-take-mu*U, (made-take-mu*U)/made, Lam-mu*(U-Uc), (Lam-mu*(U-Uc))/Lam, tau*g_*cc/mu, U/(tau*g_*cc/mu), outer/U, nrm(F)/nrm(u));
}

int main(int argc, char **argv) {
  // args: mode n Rmax mu_t alpha6 wd wa trueshare [extra]
  if (argc < 9) { fprintf(stderr, "usage\n"); return 1; }
  const char *mode = argv[1]; n = atoi(argv[2]); double Rmax = atof(argv[3]); double mut = atof(argv[4]);
  double a6 = atof(argv[5]); wd = atof(argv[6]); wa = atof(argv[7]); trueshare = atoi(argv[8]);
  I = (int)lround(Rmax*n);
  tau = 36.0/(n*n); lam = 27.0/(n*n); mu = mut/(n*n); kap = 1; alpha = 6*a6/n; rho = n*n/36.0;
  build();
  KL = NC + 2; KU = n + 2;
  F = malloc(N*sizeof(double)); Fg = malloc(N*sizeof(double)); J = calloc((size_t)N*N, sizeof(double)); piv = malloc(N*sizeof(int));
  k1=malloc(N*8);k2=malloc(N*8);k3=malloc(N*8);k4=malloc(N*8);tmp=malloc(N*8);
  double *u = malloc(N*sizeof(double)), *sig = malloc(n*sizeof(double));
  fprintf(stderr, "n=%d I=%d N=%d NC=%d\n", n, I, N, NC);
  if (!strcmp(mode, "branch")) {
    // lit state at gamma0 by time stepping from top state, then Newton, then continuation in U
    double g0 = atof(argv[9]); gam = g0;
    for (int x = 0; x < N; x++) u[x] = tau*g0/mu*aa[x]; for (int k = 0; k < n; k++) sig[k] = 1;
    run(u, sig, 15.0, 0.1, 0);
    int it = newton_g(u, g0); fprintf(stderr, "newton lit it=%d\n", it);
    report(u, g0, "LIT");
    // continuation in U downward
    double U0 = sumv(u), g = g0; double *up = malloc(N*8), *uq = malloc(N*8); double Up = U0, gp = g0;
    memcpy(up, u, N*8);
    double f = 0.97; int nb = 0; double Us[4000], gs[4000]; Us[nb]=U0; gs[nb]=g0; nb++;
    double Uc_ = U0; int passed_min = 0; double gmin = 1e9, Umin = 0;
    while (nb < 3990) {
      double Un = Uc_*f;
      // predictor: scale previous solution
      memcpy(uq, u, N*8); for (int x = 0; x < N; x++) u[x] *= Un/Uc_;
      double gtry = g; int r = newton_U(u, &gtry, Un);
      if (r < 0) { memcpy(u, uq, N*8); f = 1 - (1-f)/2; if (1-f < 1e-6) break; continue; }
      g = gtry; Uc_ = Un; Us[nb] = Un; gs[nb] = g; nb++;
      printf("BR U=%.10e gamma=%.10f Uc=%.6e\n", Un, g, Ucore(u));
      if (g < gmin) { gmin = g; Umin = Un; }
      if (g > g0 && gmin < g0 && Un < Umin) {
        // crossed gamma0 on middle branch: bisect in U between Us[nb-2], Us[nb-1]
        double Ua = Us[nb-2], Ub = Us[nb-1]; double *ua = malloc(N*8); memcpy(ua, uq, N*8); // ua at Ua
        double ga = gs[nb-2];
        for (int b = 0; b < 60; b++) { double Um = 0.5*(Ua+Ub); double gm = ga; double *ut = malloc(N*8); memcpy(ut, ua, N*8);
          for (int x = 0; x < N; x++) ut[x] *= Um/Ua; newton_U(ut, &gm, Um);
          if (gm < g0) { Ua = Um; ga = gm; memcpy(ua, ut, N*8); } else Ub = Um; free(ut); if ((Ub-Ua) < 1e-12*Ub) break; }
        memcpy(u, ua, N*8); newton_g(u, g0);
        report(u, g0, "MID");
        // nudge
        double *w = malloc(N*8);
        for (int s = -1; s <= 1; s += 2) { gam = g0; memcpy(w, u, N*8); for (int x = 0; x < N; x++) w[x] *= 1 + s*0.03;
          for (int k = 0; k < n; k++) { double c = kap*alpha/omega[k]; double ss = w[surf[k]]; sig[k] = c*u[surf[k]]/(lam + c*u[surf[k]]); }
          printf("NUDGE %+d%%:\n", 3*s); double Uf = run(w, sig, 30.0, 0.1, 1); printf("NUDGE %+d%% final Ucore=%.6e\n", 3*s, Uf); }
        break;
      }
      if (g > 4*g0) break;
      if (Un < 1e-12) break;
    }
    // fold: refine minimum of gamma(U) by golden section using Newton at fixed U
    int im = 0; for (int b = 0; b < nb; b++) if (gs[b] < gs[im]) im = b;
    if (im > 0 && im < nb-1) {
      double A = Us[im+1], B = Us[im-1]; // U decreasing with index
      // golden section
      double gr = (sqrt(5)-1)/2; double c = B - gr*(B-A), d = A + gr*(B-A);
      // need solutions: start from lit state, re-continue to c and d
      double *uc = malloc(N*8);
      // use branch continuation from solution at Us[im]: recompute by continuing from LIT is costly; instead store? recompute here.
      // regenerate solution near Us[im] by running newton_U from scaled current u fails possibly; so do a fresh continuation
      double gg = g0; for (int x = 0; x < N; x++) uc[x] = tau*g0/mu*aa[x]; for (int k = 0; k < n; k++) sig[k] = 1; gam = g0;
      run(uc, sig, 15.0, 0.1, 0); newton_g(uc, g0);
      double Ucur = sumv(uc);
      while (Ucur*0.99 > B) { double Un = Ucur*0.99; for (int x=0;x<N;x++) uc[x]*=Un/Ucur; newton_U(uc,&gg,Un); Ucur = Un; }
      double *ub = malloc(N*8);
      double fc, fd; double gc = gg, gd = gg;
      memcpy(ub, uc, N*8); for (int x=0;x<N;x++) ub[x]*=c/Ucur; newton_U(ub,&gc,c); fc = gc;
      memcpy(ub, uc, N*8); for (int x=0;x<N;x++) ub[x]*=d/Ucur; newton_U(ub,&gd,d); fd = gd;
      for (int it = 0; it < 60; it++) {
        if (fc < fd) { B = d; d = c; fd = fc; c = B - gr*(B-A); double g1 = fd; memcpy(ub, uc, N*8); for (int x=0;x<N;x++) ub[x]*=c/Ucur; newton_U(ub,&g1,c); fc = g1; }
        else { A = c; c = d; fc = fd; d = A + gr*(B-A); double g1 = fc; memcpy(ub, uc, N*8); for (int x=0;x<N;x++) ub[x]*=d/Ucur; newton_U(ub,&g1,d); fd = g1; }
        if (B-A < 1e-7*B) break;
      }
      printf("FOLD gamma=%.10f at U=%.8e (grid min %.10f)\n", fc < fd ? fc : fd, 0.5*(A+B), gs[im]);
    } else printf("FOLD not bracketed im=%d nb=%d\n", im, nb);
  } else if (!strcmp(mode, "start")) {
    // least start: bisection on E0 at gamma g0; classify by final Ucore relative to threshold
    double g0 = atof(argv[9]); double Elo = atof(argv[10]), Ehi = atof(argv[11]); double T = atof(argv[12]); double dtm = atof(argv[13]);
    gam = g0;
    for (int b = 0; b < 40; b++) { double E = 0.5*(Elo+Ehi);
      for (int x = 0; x < N; x++) u[x] = x < NC ? E*aa[x] : 0; for (int k = 0; k < n; k++) sig[k] = 0;
      double U0 = sumv(u); double Uf = run(u, sig, T, dtm, 0);
      int lit = Uf > 1e-3*U0 && Uf > 1e-8; printf("E0=%.8f final Ucore=%.6e lit=%d\n", E, Uf, lit); fflush(stdout);
      if (lit) Ehi = E; else Elo = E; if ((Ehi-Elo) < 1e-4*Ehi) break; }
    printf("LEASTSTART in [%.8f, %.8f]\n", Elo, Ehi);
  } else if (!strcmp(mode, "trace")) {
    double g0 = atof(argv[9]); double E = atof(argv[10]); double T = atof(argv[11]); gam = g0;
    for (int x = 0; x < N; x++) u[x] = x < NC ? E*aa[x] : 0; for (int k = 0; k < n; k++) sig[k] = 0;
    run(u, sig, T, atof(argv[12]), 1);
  }
  return 0;
}
