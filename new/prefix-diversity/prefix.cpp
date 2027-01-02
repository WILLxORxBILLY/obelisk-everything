#include "base.hpp"
Z valid[2048];
int stop;
struct Case {
  int wild;
  unordered_map<int, unordered_set<Z>> arms, forced;
  unordered_map<int, unordered_map<Z, bool>> memo2;
  // Remaining slots on the granted prefix use unrestricted low-weight masks.
  // The affine cuts on a depend only on a. Every past mask m contains its
  // support.
  unordered_map<int, unordered_map<Z, bool>> cache;
  bool tail(int n, int r, int m, Z a) {
    if (n == 12)
      return (a & valid[r]).count() * 2 >= a.count();
    auto &C = cache[(1 << n) + r];
    if (C.count(a))
      return C[a];
    return C[a] = work(n, r, m, a);
  }
  bool work(int n, int r, int m, Z a) {
    if (n == 12)
      return (a & valid[r]).count() * 2 >= a.count();
    int t = 2048 >> n;
    if (tail(n + 1, 2 * r, m, a) || tail(n + 1, 2 * r + 1, m, a))
      return true;
    Z both = a | (a << t);
    if (tail(n + 1, 2 * r, m + t, both) && tail(n + 1, 2 * r + 1, m + t, both))
      return true;
    if (a.count() == 1)
      return false;
    unordered_set<Z> used;
    for (int i = m; i; i = (i - 1) & m) {
      Z u = a & dotp[2 * i];
      if (!u.any() || u == a || !used.insert(u).second)
        continue;
      Z v = a ^ u;
      if (tail(n, r, m, u) && tail(n, r, m, v))
        return true;
      for (int j : {0, 1})
        if (tail(n + 1, 2 * r + j, m + t, u | (u << t)) &&
            tail(n + 1, 2 * r + 1 - j, m + t, v | (v << t)))
          return true;
    }
    return false;
  }
  bool play(int n, int m, Z a) {
    if (n == stop)
      return tail(n, wild >> (12 - stop), m, a);

    int t = 2048 >> n, r = (wild + 4096) / t, idx = m + t;
    auto &M = memo2[idx];
    if (M.count(a))
      return M[a];
    // A forced outcome can either follow the prefix or leave it.
    if (play(n + 1, m, a))
      return M[a] = true;
    auto &G = arms[idx];
    if (G.empty()) {
      // Allow any sibling equation system inducing the correct sampled half.
      for (auto &[eq, id] : ids[r ^ 1]) {
        if ((eq[0] | eq[1] | eq[2]) & (2 * t))
          continue;
        int k = nodes[id].k;
        if (k > __builtin_popcount(m))
          continue;
        Z b = sub[m];
        for (int j = 0; j < k; j++)
          b &= dotp[eq[j]];
        if (b.count() != (1 << (__builtin_popcount(m) - k)))
          continue;
        if (!G.count(b) && go(id, m + t))
          G.insert(b);
        if (go(id, m))
          forced[idx].insert(b);
      }
      G.insert(Z{});
    }
    if (forced[idx].count(a))
      return M[a] = true;
    if (G.count(a) && play(n + 1, m + t, a | (a << t)))
      return M[a] = true;
    if (a.count() == 1)
      return M[a] = false;
    unordered_set<Z> seen;
    for (int i = m; i; i = (i - 1) & m) {
      Z u = a & dotp[2 * i];
      if (!u.any() || u == a || !seen.insert(u).second)
        continue;
      Z v = a ^ u;
      if (G.count(u) && play(n + 1, m + t, v | (v << t)))
        return M[a] = true;
      if (G.count(v) && play(n + 1, m + t, u | (u << t)))
        return M[a] = true;
      if (play(n, m, u) && play(n, m, v))
        return M[a] = true;
    }
    return M[a] = false;
  }
};
int main() {
  build();
  for (int j = 1; j <= 12; j++) {
    int count = 0;
    for (int r = 1 << j; r < (3 << (j - 1)); r++) {
      auto it = ids[r].find({});
      if (it != ids[r].end())
        count += go(it->second, 4096 >> j);
    }
    cout << "base " << j << " " << count << endl;
    assert(!count);
  }
  for (int r = 0; r < 2048; r++)
    for (int x = 0; x < 4096; x++)
      valid[r][x] = __builtin_popcount(x) > 3;
  int a, b;
  ifstream f("low");
  assert(f);
  int num = 0;
  while (f >> a >> b) {
    assert(__builtin_popcount(b) >= 2 && __builtin_popcount(b) <= 3);
    valid[a][b] = true;
    num++;
  }
  assert(num == 72581);
  for (stop = 10; stop >= 6; stop--) {
    int hits = 0;
    for (int r = 0; r < (1 << (stop - 1)); r++) {
      Case u;
      if (u.tail(stop, r, 0, sub[0]))
        hits++;
    }
    cout << "late " << stop << " " << hits << endl;
    if (stop < 9)
      continue;
    for (int i = 1; i <= stop; i++) {
      int wins = 0;
      for (int w = 0; w < 2048; w += 1 << (12 - stop)) {
        Case u;
        u.wild = w;
        if (u.play(i, 4096 >> i, sub[4096 >> i])) {
          wins++;
          cout << "survivor " << stop << " " << i << " " << (w >> (12 - stop))
               << endl;
        }
      }
      cout << "row " << stop << " " << i << " " << wins << endl;
    }
  }
}
