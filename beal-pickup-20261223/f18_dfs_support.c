/* Section 53: every m-set S of counts in 0..T has det[tau | P_S] != 0 (mod p), checked by depth-first search.
   At each node we keep a basis of the orthogonal complement of span{tau, P_t1..P_ti} (mod p). Adding a column
   removes one dimension (one pivot, one inverse). At depth m-1 the complement is one vector n, and each leaf
   S = prefix + {t} costs one dot product <n, P_t>.  A zero (or a column already in the span) is printed as a
   candidate; the Python driver rechecks every candidate exactly in rationals.
   Input file: m T p, then tau (m+1 numbers), then P_0..P_T (each m+1 numbers), all reduced mod p.
   Usage: f18_dfs_support INPUT WORKER NWORKERS   (work split by the pair (t1, t2), round robin)        */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef uint64_t u64;
static int m, T; static u64 p;
static u64 tau[64], P[160][64];
static u64 C[64][64][64];          /* C[depth][row][col] */
static int chosen[64];
static long long leaves = 0, cands = 0;
static u64 pw(u64 b, u64 e) { u64 r = 1; b %= p; while (e) { if (e & 1) r = r * b % p; b = b * b % p; e >>= 1; } return r; }
static u64 dot(const u64 *a, const u64 *b) { u64 s = 0; for (int j = 0; j <= m; j++) { s += a[j] * b[j] % p; if (s >= p) s -= p; } return s; }
static void cand(int depth, int t, const char *why) {
    cands++; printf("CAND %s", why);
    for (int i = 0; i < depth; i++) printf(" %d", chosen[i]);
    printf(" %d\n", t); fflush(stdout);
}
/* complement at depth d has dimension m - d (depth d = number of P columns chosen); rows C[d][0..m-d-1] */
static void rec(int d, int start) {
    int dim = m - d;
    if (dim == 1) {                                   /* leaves */
        const u64 *n = C[d][0];
        for (int t = start; t <= T; t++) { leaves++; if (dot(n, P[t]) == 0) cand(d, t, "leaf"); }
        return;
    }
    int need = m - d;                                  /* columns still to choose, including this one */
    for (int t = start; t <= T - need + 1; t++) {
        u64 dv[64]; int piv = -1;
        for (int r = 0; r < dim; r++) { dv[r] = dot(C[d][r], P[t]); if (piv < 0 && dv[r]) piv = r; }
        chosen[d] = t;
        if (piv < 0) {                                 /* P_t in the span: every extension is singular mod p */
            cand(d, t, "span");
            continue;
        }
        u64 inv = pw(dv[piv], p - 2); int rr = 0;
        for (int r = 0; r < dim; r++) {
            if (r == piv) continue;
            u64 f = dv[r] * inv % p;
            for (int j = 0; j <= m; j++) {
                u64 x = C[d][r][j] + p - f * C[d][piv][j] % p; if (x >= p) x -= p;
                C[d + 1][rr][j] = x;
            }
            rr++;
        }
        rec(d + 1, t + 1);
    }
}
int main(int argc, char **argv) {
    if (argc < 4) { fprintf(stderr, "usage\n"); return 1; }
    FILE *f = fopen(argv[1], "r"); int W = atoi(argv[2]), NW = atoi(argv[3]);
    unsigned long long pp; if (fscanf(f, "%d %d %llu", &m, &T, &pp) != 3) return 2; p = pp;
    for (int j = 0; j <= m; j++) { unsigned long long x; if (fscanf(f, "%llu", &x) != 1) return 3; tau[j] = x; }
    for (int t = 0; t <= T; t++) for (int j = 0; j <= m; j++) { unsigned long long x; if (fscanf(f, "%llu", &x) != 1) return 4; P[t][j] = x; }
    fclose(f);
    /* complement of tau: tau[m] != 0 is checked by the driver; basis rows e_j - (tau_j / tau_m) e_m, j < m */
    u64 itm = pw(tau[m], p - 2);
    for (int j = 0; j < m; j++) {
        for (int c = 0; c <= m; c++) C[0][j][c] = 0;
        C[0][j][j] = 1; C[0][j][m] = (p - tau[j] * itm % p) % p;
    }
    if (m == 1) { rec(0, 0); printf("DONE leaves %lld cands %lld\n", leaves, cands); return 0; }
    /* split by (t1, t2): do depth 0 and 1 here */
    long long pair = 0; int dim0 = m;
    for (int t1 = 0; t1 <= T - m + 1; t1++) {
        u64 dv[64]; int piv = -1;
        for (int r = 0; r < dim0; r++) { dv[r] = dot(C[0][r], P[t1]); if (piv < 0 && dv[r]) piv = r; }
        chosen[0] = t1;
        if (piv < 0) { if (W == 0) cand(0, t1, "span"); continue; }
        u64 inv = pw(dv[piv], p - 2); int rr = 0;
        for (int r = 0; r < dim0; r++) {
            if (r == piv) continue;
            u64 fct = dv[r] * inv % p;
            for (int j = 0; j <= m; j++) { u64 x = C[0][r][j] + p - fct * C[0][piv][j] % p; if (x >= p) x -= p; C[1][rr][j] = x; }
            rr++;
        }
        if (m == 2) { if (W == 0) rec(1, t1 + 1); continue; }
        int dim1 = m - 1;
        for (int t2 = t1 + 1; t2 <= T - m + 2; t2++) {
            if (pair++ % NW != W) continue;
            int piv2 = -1;
            for (int r = 0; r < dim1; r++) { dv[r] = dot(C[1][r], P[t2]); if (piv2 < 0 && dv[r]) piv2 = r; }
            chosen[1] = t2;
            if (piv2 < 0) { cand(1, t2, "span"); continue; }
            u64 inv2 = pw(dv[piv2], p - 2); int r2 = 0;
            for (int r = 0; r < dim1; r++) {
                if (r == piv2) continue;
                u64 fct = dv[r] * inv2 % p;
                for (int j = 0; j <= m; j++) { u64 x = C[1][r][j] + p - fct * C[1][piv2][j] % p; if (x >= p) x -= p; C[2][r2][j] = x; }
                r2++;
            }
            rec(2, t2 + 1);
        }
    }
    printf("DONE leaves %lld cands %lld\n", leaves, cands);
    return 0;
}
