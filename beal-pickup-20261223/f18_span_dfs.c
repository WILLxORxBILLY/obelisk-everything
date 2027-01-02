/* Section 53: spread sets of span m + j.  If the counts of an exact W lie in [k, k+m+j] then W = x^k (V_k + N H),
   deg H <= j-1.  W has at most m counts only if, for some (j+1)-set Z of positions in 0..m+j, the (j+1)x(j+1) matrix
   with rows z in Z and columns V_k, N, xN, ..., x^(j-1) N is singular.  We check every Z for every k = 0..m-j by
   depth-first search (complement update), modulo a prime p < 2^62.  A non-zero determinant mod p is non-zero over Q.
   Input: m j p K, then for each k: (m+j+1) x (j+1) matrix rows (positions), entries mod p.
   Output: CAND k z1 .. z_{j+1} for each determinant zero mod p; DONE leaves.                                      */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static int m, j, R, D; static u64 p;
static u64 M[512][16];
static u64 C[16][16][16];
static int ch[16]; static long long leaves = 0;
static u64 mm(u64 a, u64 b) { return (u64)((u128)a * b % p); }
static u64 pw(u64 b, u64 e) { u64 r = 1; while (e) { if (e & 1) r = mm(r, b); b = mm(b, b); e >>= 1; } return r; }
static u64 dot(const u64 *a, const u64 *b) { u64 s = 0; for (int c = 0; c < D; c++) { s += mm(a[c], b[c]); if (s >= p) s -= p; } return s; }
static int curk;
static void rec(int d, int start) {
    int dim = D - d;                 /* complement dimension after choosing d rows */
    if (dim == 1) {
        for (int z = start; z < R; z++) {
            leaves++;
            if (dot(C[d][0], M[z]) == 0) { printf("CAND %d", curk); for (int i = 0; i < d; i++) printf(" %d", ch[i]); printf(" %d\n", z); }
        }
        return;
    }
    for (int z = start; z <= R - dim; z++) {
        u64 dv[16]; int piv = -1;
        for (int r = 0; r < dim; r++) { dv[r] = dot(C[d][r], M[z]); if (piv < 0 && dv[r]) piv = r; }
        ch[d] = z;
        if (piv < 0) { printf("CAND %d", curk); for (int i = 0; i <= d; i++) printf(" %d", ch[i]); printf(" span\n"); continue; }
        u64 inv = pw(dv[piv], p - 2); int rr = 0;
        for (int r = 0; r < dim; r++) {
            if (r == piv) continue;
            u64 f = mm(dv[r], inv);
            for (int c = 0; c < D; c++) { u64 x = C[d][r][c] + p - mm(f, C[d][piv][c]); if (x >= p) x -= p; C[d + 1][rr][c] = x; }
            rr++;
        }
        rec(d + 1, z + 1);
    }
}
int main(int argc, char **argv) {
    FILE *f = fopen(argv[1], "r"); int K; unsigned long long pp;
    if (fscanf(f, "%d %d %llu %d", &m, &j, &pp, &K) != 4) return 2; p = pp; R = m + j + 1; D = j + 1;
    for (int k = 0; k < K; k++) {
        for (int z = 0; z < R; z++) for (int c = 0; c < D; c++) { unsigned long long x; if (fscanf(f, "%llu", &x) != 1) return 3; M[z][c] = x; }
        curk = k;
        for (int r = 0; r < D; r++) for (int c = 0; c < D; c++) C[0][r][c] = (r == c);
        rec(0, 0);
    }
    printf("DONE %lld\n", leaves); return 0;
}
