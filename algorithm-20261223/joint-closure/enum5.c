/* My code, Jan 1 2027. Report 19, section 7.3 and common audit section 3: every word of five fixed F18 turns that
   reproduces the clean transport x -> (Dx, Fx) on all 64 clean inputs of the ten-column form. Its actors must form an
   ordered basis of U = im S, S x = ((D+I)x, Fx): the displacement lies in the span of the actors and S has rank 5.
   Prints how many ordered bases realize the transport, and their moved parities. */
#include <stdio.h>
static const int COLS[10] = {36, 20, 11, 4, 2, 1, 128, 64, 512, 256};
static const int DC[6] = {32, 16, 8, 52, 10, 9}, FC[6] = {1, 1, 2, 4, 8, 8};
static int JX[1024], U[32], TGT[64];
static int lin(const int *c, int x) { int s = 0; for (int i = 0; i < 6; i++) if (x >> i & 1) s ^= c[i]; return s; }
static int B(int a, int x) { return __builtin_popcount(JX[a] & x) & 1; }
int main(void) {
  for (int a = 0; a < 1024; a++) { int s = 0; for (int i = 0; i < 10; i++) if (a >> i & 1) s ^= COLS[i]; JX[a] = s; }
  int seen[1024] = {0}, nu = 0;
  for (int x = 0; x < 64; x++) { TGT[x] = lin(DC, x) | lin(FC, x) << 6; int s = (lin(DC, x) ^ x) | lin(FC, x) << 6; if (!seen[s]) { seen[s] = 1; U[nu++] = s; } }
  if (nu != 32) { printf("unexpected |U| = %d\n", nu); return 1; }
  long bases = 0, realize = 0, all_even = 0, parity63 = 0; int w[5];
  for (int i0 = 0; i0 < 32; i0++) for (int i1 = 0; i1 < 32; i1++) for (int i2 = 0; i2 < 32; i2++) for (int i3 = 0; i3 < 32; i3++) for (int i4 = 0; i4 < 32; i4++) {
    int idx[5] = {i0, i1, i2, i3, i4}, span[32], n = 1, ok = 1; span[0] = 0;
    for (int k = 0; k < 5 && ok; k++) { int v = U[idx[k]]; for (int j = 0; j < n; j++) if (span[j] == v) { ok = 0; break; }
      if (ok) { for (int j = 0; j < n; j++) span[n + j] = span[j] ^ v; n *= 2; } }
    if (!ok) continue;
    bases++; for (int k = 0; k < 5; k++) w[k] = U[idx[k]];
    int good = 1, evenall = 1, par63 = 1;
    for (int x = 0; x < 64 && good; x++) {
      int y = x, cnt = 0;
      for (int k = 0; k < 5; k++) if (B(w[k], y)) { y ^= w[k]; cnt++; }
      if (y != TGT[x]) good = 0;
      if (cnt & 1) evenall = 0;
      if ((cnt & 1) != (__builtin_popcount(63 & x) & 1)) par63 = 0;
    }
    if (!good) continue;
    realize++; if (evenall) all_even++; if (par63) parity63++;
  }
  printf("%ld %ld %ld %ld\n", bases, realize, all_even, parity63);
  return 0;
}
