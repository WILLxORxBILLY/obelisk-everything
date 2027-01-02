/* Exhaustive: every 5-turn word of fixed F18 actors that reproduces the clean transport x -> (Dx, Fx) on all 64 clean
   inputs. Its actors must form an ordered basis of U = im S (the displacement lies in their span and S has rank 5). */
#include <stdio.h>
#include "U.h"
static int JX[1024];
static int B(int a, int x) { return __builtin_popcount(JX[a] & x) & 1; }
int main(void) {
  for (int a = 0; a < 1024; a++) { int s = 0; for (int i = 0; i < 10; i++) if (a >> i & 1) s ^= COLS[i]; JX[a] = s; }
  long bases = 0, realize = 0, even_somewhere_fail = 0, all_even = 0, parity63 = 0;
  int w[5];
  for (int i0 = 1; i0 < 32; i0++) for (int i1 = 1; i1 < 32; i1++) for (int i2 = 1; i2 < 32; i2++) for (int i3 = 1; i3 < 32; i3++) for (int i4 = 1; i4 < 32; i4++) {
    int idx[5] = {i0, i1, i2, i3, i4};
    /* independence of U[idx] (span of 5 vectors has 32 elements) */
    int span[32], n = 1; span[0] = 0; int ok = 1;
    for (int k = 0; k < 5 && ok; k++) { int v = U[idx[k]]; for (int j = 0; j < n; j++) if (span[j] == v) { ok = 0; break; }
      if (ok) { for (int j = 0; j < n; j++) span[n + j] = span[j] ^ v; n *= 2; } }
    if (!ok) continue;
    bases++;
    for (int k = 0; k < 5; k++) w[k] = U[idx[k]];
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
  printf("ordered bases of U: %ld\nwords realizing the clean transport: %ld\nof them with even parity on every clean input: %ld\nof them with moved parity = mask 63: %ld\n", bases, realize, all_even, parity63);
  return 0;
}
