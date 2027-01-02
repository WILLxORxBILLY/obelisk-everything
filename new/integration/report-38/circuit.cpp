#include <cassert>
#include <cstdlib>
// Enumerate ordered rank-five axis lists. One bit per initial character y.
#include <cstdint>
#include <cstdio>
using U = uint32_t;
int parity(int x) { return __builtin_parity(x); }
int ctr(int x) { return __builtin_ctz(x); }
U bit(U x) { return x & -x; }
U lin[32];
int axis[8], sum[256], omega[32], relation[7];
long long census = 0, mergeable = 0, imag = 0, signs = 0, forcedCount = 0,
          dominated = 0;
bool first = true;
int total = 0, left = 0;
using L = uint64_t;
struct Bit {
  L u, v, w;
};
Bit vector[1024];
int rejects = 0;
// Each Bit holds the 175 nonconstant monomials, then the constant in w bit
// zero.
Bit rows[176];
bool rm(U *unique) {
  for (auto &v : rows)
    v = {};
  for (int b = 0; b < 256; b++)
    for (U u = unique[b] & ~1u; u; u -= bit(u)) {
      Bit r = vector[sum[b] * 32 + ctr(u)];
      while (true) {
        if (!r.u && !r.v && r.w <= 1) {
          if (r.w)
            return true;
          break;
        }
        int idx = r.u   ? __builtin_ctzll(r.u)
                  : r.v ? 64 + __builtin_ctzll(r.v)
                        : 127 + 64 - __builtin_clzll(r.w);
        Bit p = rows[idx];
        if (!p.u && !p.v && !p.w) {
          rows[idx] = r;
          break;
        }
        r.u ^= p.u;
        r.v ^= p.v;
        r.w ^= p.w;
      }
    }
  return false;
}
int hit = 0;
// Reduction against the current space of required zeros.
bool forced(Bit r) {
  while (true) {
    if (!r.u && !r.v && r.w <= 1)
      return r.w;
    int idx = r.u   ? __builtin_ctzll(r.u)
              : r.v ? 64 + __builtin_ctzll(r.v)
                    : 127 + 64 - __builtin_clzll(r.w);
    Bit p = rows[idx];
    if (!p.u && !p.v && !p.w)
      return false;
    r.u ^= p.u;
    r.v ^= p.v;
    r.w ^= p.w;
  }
}
#include <algorithm>
#include <set>
#include <vector>
struct Path {
  int b;
  int live;
  int sign;
};
using Vec = std::vector<Path>;
unsigned diff(Path a, Path b) {
  int p = a.b & ~b.b, q = b.b & ~a.b, s = a.live ^ a.b, t = b.live ^ b.b;
  return std::min(p + 256u * q + 65536u * (s & ~t) + 16777216u * (t & ~s),
                  q + 256u * p + 65536u * (t & ~s) + 16777216u * (s & ~t));
}
// A forced two-path cancellation yields a monomial ratio equality.
// Use that equality in every other row before rerunning cubic elimination.
bool prop(U *v, int *neg, int *mask, int *row, U *valid) {
  std::set<unsigned> known;
  Vec group[1024];
  for (int b = 0; b < 256; b++)
    for (U u = valid[b] & ~1u; u; u -= bit(u)) {
      int y = ctr(u), h = sum[b], live = 0;
      Vec &l = group[y + 32 * h];
      int z = 0;
      if (l.size()) {
        int r = l[0].b ^ b;
        int j = 0;
        while (j < 7 && relation[j] != r)
          j++;
        assert(j < 7);
        z = neg[j] ^ parity(b & mask[j]);
      }
      for (int j = 0; j < 8; j++)
        live |= (parity(y & axis[j]) ^ parity(b & row[j])) << j;
      l.push_back({b, live, z});
    }
  for (;;) {
    if (rm(v))
      return true;
    bool change = false;
    for (int i = 1; i < 1024; i++)
      if (group[i].size() && forced(vector[i])) {
        auto &l = group[i];
        if (l.size() == 2) {
          if (l[0].sign == l[1].sign)
            return true;
          change |= known.insert(diff(l[0], l[1])).second;
        }
      }
    if (!change)
      return false;
    for (int i = 1; i < 1024; i++) {
      auto &l = group[i];
      for (int a = 0; a < int(l.size()); a++)
        for (int b = a + 1; b < int(l.size()); b++)
          if (l[a].sign != l[b].sign && known.count(diff(l[a], l[b]))) {
            l.erase(l.begin() + b);
            l.erase(l.begin() + a);
            a--;
            break;
          }
      if (l.size() && std::all_of(l.begin(), l.end(),
                                  [&](Path r) { return r.sign == l[0].sign; }))
        for (int b = 0; b < 256; b++)
          if (sum[b] == (i >> 5) && (valid[b] >> (i % 32) & 1)) {
            v[b] |= 1u << (i % 32);
            break;
          }
    }
  }
}

// Only for the original gauge. cos >= sin > 0. An opposing path
// with no lost switch has ratio at most 2^(-diff/2).
bool extra(U *unique, int *neg, int *mask, int *row, U *valid) {
  U v[256];
  for (int i = 0; i < 256; i++)
    v[i] = unique[i];
  for (int y = 1; y < 32; y++) {
    int live = 0;
    for (int i = 0; i < 8; i++)
      live |= parity(axis[i] & y) << i;
    for (int b = 0; b < 256; b++)
      if ((valid[b] >> y & 1) && !(v[b] >> y & 1)) {
        int cost = 0, w = live;
        for (int i = 0; i < 8; i++)
          w ^= parity(row[i] & b) << i;
        for (int j = 0; j < 7; j++) {
          int c = relation[j];
          if ((neg[j] ^ parity(b & mask[j])) && (valid[b ^ c] >> y & 1)) {
            if (b & c) {
              cost = 99999;
              break;
            }
            int diff = __builtin_popcount(c & ~w) -
                       __builtin_popcount(w & ~c & mask[j]);
            if (diff <= 0) {
              cost = 99999;
              break;
            }
            int price[] = {10000, 7072, 5000, 3536, 2500, 1768, 1250, 884, 625};
            cost += price[diff];
          }
        }
        if (cost < 10000)
          v[b] |= 1u << y;
      }
  }
  if (rm(v)) {
    dominated++;
    return true;
  }
  if (prop(v, neg, mask, row, valid)) {
    hit++;
    return true;
  }
  return false;
}
int test() {
  U unique[256], valid[256];
  int row[8] = {};
  for (int k = 0; k < 8; k++)
    for (int j = 0; j < k; j++)
      row[k] |= parity(axis[j] & omega[axis[k]]) << j;
  for (int b = 0; b < 256; b++) {
    if (!b)
      valid[b] = ~0u;
    else {
      int i = 31 - __builtin_clz(b);
      valid[b] = valid[b ^ (1 << i)] &
                 (parity(row[i] & b) ? ~lin[axis[i]] : lin[axis[i]]);
    }
  }

  int mask[7] = {};
  for (int j = 0; j < 7; j++) {
    int c = relation[j];
    mask[j] = c;
    for (int i = 0; i < 8; i++)
      if (parity(row[i] & c))
        mask[j] ^= 1 << i;
    if (parity(mask[j] & c)) {
      imag++;
      return 0;
    }
  }
  // Sorted relations are the image of the binary numbers in echelon order.
  for (int a = 0; a < 8; a++) {
    signs++;
    int neg[7] = {};
    for (int k = 1; k < 8; k++) {
      int low = bit(k);
      neg[k - 1] = !!(a & low);
      if (k != low)
        neg[k - 1] ^=
            neg[k - low - 1] ^ parity(relation[k - low - 1] & mask[low - 1]);
    }
    for (int b = 0; b < 256; b++) {
      unique[b] = valid[b];
      for (int j = 0; j < 7; j++)
        if (neg[j] ^ parity(b & mask[j]))
          unique[b] &= ~valid[b ^ relation[j]];
    }

    // Quick degree obstruction on a linear graph over a four-space.
    for (int s = 0; s <= 128; s = (s == 0 ? 1 : s * 2)) {
      int coeff[8] = {};
      for (int i = 0; i < 8; i++)
        if (s >> i & 1) {
          coeff[i] = axis[i];
          for (int mask = row[i]; mask; mask -= bit(mask))
            coeff[i] ^= coeff[ctr(mask)];
        }
      int b[32] = {};
      for (int i = 0; i < 8; i++)
        for (U m = lin[coeff[i]]; m; m -= bit(m))
          b[ctr(m)] |= 1 << i;
      U bad = 0;
      for (int y = 1; y < 32; y++)
        if (!(unique[b[y]] >> y & 1))
          bad |= 1u << y;
      for (int h = 1; h < 32; h++)
        if (!(bad & ~lin[h]))
          goto next;
    }
    rejects++;
    if (!rm(unique)) {
      forcedCount++;
      if (!(first ? extra(unique, neg, mask, row, valid)
                  : prop(unique, neg, mask, row, valid)))
        return 1;
    }
  next:;
  }
  return 0;
}
int part = 0, parts = 1;
void sweep() {
  int nr = 0;
  for (int b = 1; b < 256; b++) {
    sum[b] = sum[b ^ bit(b)] ^ axis[ctr(b)];
    if (!sum[b]) {
      assert(nr < 7);
      relation[nr++] = b;
    }
  }
  assert(nr == 7);
  for (int k = 1; k < 8; k++)
    if (k != int(bit(k)))
      assert(relation[k - 1] ==
             (relation[bit(k) - 1] ^ relation[k - bit(k) - 1]));
  for (int o = part; o < 1024; o += parts) {
    int pos = 0;
    for (int i = 0; i < 5; i++)
      omega[1 << i] = 0;
    for (int i = 0; i < 5; i++)
      for (int j = i + 1; j < 5; j++)
        if (o >> (pos++) & 1) {
          omega[1 << i] |= 1 << j;
          omega[1 << j] |= 1 << i;
        }
    for (int i = 1; i < 32; i++)
      omega[i] = omega[i ^ bit(i)] ^ omega[bit(i)];
    // remove axes which combine
    bool ok = true;
    for (int i = 0; i < 8; i++)
      for (int j = i + 1; j < 8; j++)
        if (axis[i] == axis[j]) {
          bool block = false;
          for (int k = i + 1; k < j; k++)
            if (parity(omega[axis[k]] & axis[i]))
              block = true;
          if (!block)
            ok = false;
        }
    census++;
    if (!ok) {
      mergeable++;
      continue;
    }
    total++;
    if (test()) {
      left++;
      if (first) {
        for (int i : axis)
          printf("%d ", i);
        printf("%d\n", o);
      }
    }
  }
}
void generate(int s, int r) {
  if (s == 8) {
    if (r == 5)
      sweep();
    return;
  }
  if (r + 8 - s > 5)
    for (int v = 1; v < (1 << r); v++) {
      axis[s] = v;
      generate(s + 1, r);
    }
  if (r < 5) {
    axis[s] = 1 << r;
    generate(s + 1, r + 1);
  }
}
int main(int argc, char **argv) {
  assert(argc == 1 || argc == 3);
  first = argc == 3;
  if (first) {
    part = atoi(argv[1]);
    parts = atoi(argv[2]);
    assert(parts > 0 && part >= 0 && part < parts);
  }
  for (int i = 1; i < 32; i++)
    for (int j = 1; j < 32; j++)
      if (parity(i & j))
        lin[i] |= 1u << j;
  for (int i = 0; i < 1024; i++) {
    int n = 0;
    vector[i].w = 1;
    for (int j = 1; j < 1024; j++)
      if (__builtin_popcount(j) <= 3) {
        if ((i & j) == j) {
          if (n < 64)
            vector[i].u |= 1ull << n;
          else if (n < 128)
            vector[i].v |= 1ull << (n - 64);
          else
            vector[i].w |= 1ull << (n - 127);
        }
        n++;
      }
  }
  if (first) {
    generate(0, 0);
    printf("counts %lld %lld %d %lld %lld %d %lld %lld %d %d\n", census,
           mergeable, total, imag, signs, rejects, forcedCount, dominated, hit,
           left);
  } else {
    parts = 1024;
    while (scanf("%d", &axis[0]) == 1) {
      for (int i = 1; i < 8; i++) {
        int n = scanf("%d", &axis[i]);
        assert(n == 1);
      }
      int n = scanf("%d", &part);
      assert(n == 1 && part >= 0 && part < 1024);
      for (auto a : axis)
        assert(a > 0 && a < 32);
      int last = left;
      sweep();
      printf("%d\n", left - last);
    }
  }
}