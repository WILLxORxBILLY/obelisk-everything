/* My code, Jan 1 2027. Report 19, common audit section 3: is seven the least number of fixed F18 turns for a word that
   equals the five-turn transport A = T_884 T_708 T_553 T_538 T_140 on all 1,024 inputs of the ten-column form AND has
   even moved parity on every input?
   Reduction used (elementary): fixed turns are linear maps, so a word's moved bits H(x) are linear in x, and its
   displacement is sum_t H_t(x) b_t. Length <= 4 is impossible (rank of A - I is 5). A five-turn word must use an ordered
   basis of U = im(A - I). For a six-turn word with even parity, H has image in the even hyperplane of F2^6 and rank >= 5,
   so its image is the whole even hyperplane; hence b_i + b_j lies in U for all i, j, i.e. every actor lies in b_6 + U.
   The six-turn search then runs over b_6 in V and a_1..a_5 in b_6 + U, splitting T_a5 T_a4 T_a3 T_a2 T_a1 = T_b6 A as
   T_a2 T_a1 = T_a3 T_a4 T_a5 T_b6 A (meet in the middle). Prints counts. */
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
static const int COLS[10] = {36, 20, 11, 4, 2, 1, 128, 64, 512, 256};
static int JX[1024];
static int B(int a, int x) { return __builtin_popcount(JX[a] & x) & 1; }
static int T(int a, int x) { return B(a, x) ? x ^ a : x; }
typedef struct { unsigned short c[10]; } Mat;          /* columns: images of the basis vectors */
static void applyT(Mat *m, int a) { for (int i = 0; i < 10; i++) m->c[i] = (unsigned short)T(a, m->c[i]); }
static int cmp(const void *p, const void *q) { return memcmp(p, q, sizeof(Mat)); }
typedef struct { Mat m; int a1, a2; } Entry;
static int cmpE(const void *p, const void *q) { return memcmp(&((const Entry *)p)->m, &((const Entry *)q)->m, sizeof(Mat)); }
static const int ACTS[5] = {140, 538, 553, 708, 884};
static int word_ok(const int *w, int n, const Mat *A, int *even) {
  /* does the word (applied w[0] first) equal A on the basis, and is its (linear) moved parity zero on the basis? */
  int ok = 1; *even = 1;
  for (int i = 0; i < 10; i++) { int y = 1 << i, par = 0; for (int t = 0; t < n; t++) { if (B(w[t], y)) { y ^= w[t]; par ^= 1; } }
    if (y != A->c[i]) ok = 0; if (par) *even = 0; }
  return ok;
}
int main(void) {
  for (int a = 0; a < 1024; a++) { int s = 0; for (int i = 0; i < 10; i++) if (a >> i & 1) s ^= COLS[i]; JX[a] = s; }
  Mat A; for (int i = 0; i < 10; i++) { int y = 1 << i; for (int k = 0; k < 5; k++) y = T(ACTS[k], y); A.c[i] = (unsigned short)y; }
  /* U = im(A - I) */
  int U[1024], nu = 1; U[0] = 0;
  for (int i = 0; i < 10; i++) { int v = A.c[i] ^ (1 << i), in = 0; for (int j = 0; j < nu; j++) if (U[j] == v) { in = 1; break; }
    if (!in) { for (int j = 0; j < nu; j++) U[nu + j] = U[j] ^ v; nu *= 2; } }
  /* parity of A's own hits (chi) is nonzero? and U totally isotropic? */
  int iso = 1; for (int i = 0; i < nu; i++) for (int j = 0; j < nu; j++) if (B(U[i], U[j])) iso = 0;
  int chi_nonzero = 0; for (int x = 0; x < 1024; x++) { int y = x, p = 0; for (int k = 0; k < 5; k++) if (B(ACTS[k], y)) { y ^= ACTS[k]; p ^= 1; } if (p) chi_nonzero = 1; }
  /* five-turn words: ordered bases of U */
  long r5 = 0, e5 = 0; int w[6];
  for (int i0 = 0; i0 < nu; i0++) for (int i1 = 0; i1 < nu; i1++) for (int i2 = 0; i2 < nu; i2++) for (int i3 = 0; i3 < nu; i3++) for (int i4 = 0; i4 < nu; i4++) {
    int idx[5] = {i0, i1, i2, i3, i4}, span[32], n = 1, ok = 1; span[0] = 0;
    for (int k = 0; k < 5 && ok; k++) { int v = U[idx[k]]; for (int j = 0; j < n; j++) if (span[j] == v) { ok = 0; break; } if (ok) { for (int j = 0; j < n; j++) span[n + j] = span[j] ^ v; n *= 2; } }
    if (!ok) continue;
    for (int k = 0; k < 5; k++) w[k] = U[idx[k]];
    int even; if (word_ok(w, 5, &A, &even)) { r5++; if (even) e5++; }
  }
  /* six-turn even words */
  long cand6 = 0, even6 = 0;
  Entry *left = malloc(sizeof(Entry) * 1024);
  for (int b6 = 1; b6 < 1024; b6++) {
    int coset[32]; for (int j = 0; j < 32; j++) coset[j] = b6 ^ U[j];
    int nl = 0;
    for (int p = 0; p < 32; p++) for (int q = 0; q < 32; q++) {
      Mat m; for (int i = 0; i < 10; i++) m.c[i] = (unsigned short)(1 << i);
      applyT(&m, coset[p]); applyT(&m, coset[q]);          /* T_a2 T_a1 with a1 = coset[p], a2 = coset[q] */
      left[nl].m = m; left[nl].a1 = coset[p]; left[nl].a2 = coset[q]; nl++;
    }
    qsort(left, nl, sizeof(Entry), cmpE);
    Mat g = A; applyT(&g, b6);                                /* T_b6 A */
    for (int r = 0; r < 32; r++) for (int s = 0; s < 32; s++) for (int t = 0; t < 32; t++) {
      Mat m = g; applyT(&m, coset[t]); applyT(&m, coset[s]); applyT(&m, coset[r]);   /* T_a3 T_a4 T_a5 T_b6 A, with a3 = r, a4 = s, a5 = t */
      Entry key; key.m = m;
      Entry *hit = bsearch(&key, left, nl, sizeof(Entry), cmpE);
      if (!hit) continue;
      /* walk all equal entries */
      Entry *lo = hit, *hi = hit;
      while (lo > left && !cmp(&(lo - 1)->m, &m)) lo--;
      while (hi < left + nl - 1 && !cmp(&(hi + 1)->m, &m)) hi++;
      for (Entry *e = lo; e <= hi; e++) {
        int ww[6] = {e->a1, e->a2, coset[r], coset[s], coset[t], b6}, even;
        if (!word_ok(ww, 6, &A, &even)) { printf("inconsistent candidate\n"); return 1; }
        cand6++; if (even) even6++;
      }
    }
  }
  printf("%d %d %d %ld %ld %ld %ld\n", nu, iso, chi_nonzero, r5, e5, cand6, even6);
  return 0;
}
