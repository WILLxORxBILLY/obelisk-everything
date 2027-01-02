#include <bits/stdc++.h>
using namespace std;
using Q = array<int, 3>;
using Z = bitset<4096>;
struct Node {
  int r, n, k;
  Q eq;
  int ch[2] = {};
  vector<array<int, 2>> fork;
  Z possible;
};
struct Hash {
  size_t operator()(Q x) const {
    return ((size_t(x[0]) << 26) + (x[1] << 13) + x[2]) * 0x9e3779b97f4a7c15;
  }
};
unordered_map<Q, int, Hash> ids[8192];
deque<Node> nodes(1);
Z dotp[8192], sub[4096];
int node(int r, Q e) {
  auto &tmp = ids[r][e];
  if (tmp)
    return tmp;
  tmp = nodes.size();
  int n = 31 - __builtin_clz(r);
  nodes.push_back({r, n, int(!!e[0] + !!e[1] + !!e[2]), e});
  int i = tmp;
  if (n > 1 && !((e[0] | e[1] | e[2]) & (1 << (13 - n)))) {
    int f = node(r / 2, e);
    nodes[f].ch[r % 2] = i;
  }
  return i;
}
// One node for each equation system inherited from a terminal candidate.
// A terminal pattern contributes to all subspaces of its equations.
void build() {
  for (int i = 0; i < 4096; i++) {
    for (int j = 0; j < 4096; j++)
      dotp[2 * i][j] = !__builtin_parity(i & j);
    dotp[2 * i + 1] = ~dotp[2 * i];
    sub[i].set(0);
    for (int t = i; t; t = i & (t - 1))
      sub[i].set(t);
  }
  int r;
  Q e;
  while (cin >> r >> e[0] >> e[1] >> e[2]) {
    assert(0 <= r && r < 2048);
    for (int v : e)
      assert(0 <= v && v < 8192);
    Z a = dotp[e[0]] & dotp[e[1]] & dotp[e[2]];
    int v = r + 4096; // leading sentinel

    nodes[node(v, {})].possible |= a;
    for (int j = 1; j < 8; j++) {
      Q u = {};
      int w = 0;
      for (int t = 0; t < 3; t++)
        if (j >> t & 1)
          w ^= e[t];
      if (!w || (w & 2))
        continue;
      u[0] = w;
      nodes[node(v, u)].possible |= a;
    }
    for (int j = 0; j < 3; j++)
      if (e[j])
        for (int z = 0; z < (1 << j); z++) {
          Q u = {};
          int p = 0;
          for (int t = 0; t < 3; t++)
            if (t != j && e[t])
              u[p++] = e[t] ^ (z >> t & 1 ? e[j] : 0);
          if (!((u[0] | u[1]) & 2))
            nodes[node(v, u)].possible |= a;
        }
    if (!((e[0] | e[1] | e[2]) & 2))
      nodes[node(v, e)].possible |= a;
  }
  cerr << "nodes " << nodes.size() << endl;
  long long fg[4] = {};
  for (int r = 6143; r >= 2; r--)
    for (auto [e, id] : ids[r]) {
      Node &x = nodes[id];
      if (x.n == 12)
        continue;
      auto &a = nodes[x.ch[0]].possible, &b = nodes[x.ch[1]].possible;
      int bit = 1 << (11 - x.n);
      x.possible = a | b;
      x.possible |= x.possible >> bit;
      x.possible &= dotp[2 * bit];
      int k = x.k;
      // Pair RHS vectors differing by a nonzero vector. Its last set
      // position j identifies the removed pivot in the common parent.
      for (int j = 0; j < k; j++)
        if (!(e[j] & 1))
          for (int z = 0; z < (1 << j); z++) {
            Q f = e, u = {};
            f[j] ^= 1;
            int p = 0;
            for (int t = 0; t < k; t++)
              if (t != j) {
                u[p] = e[t];
                if (z >> t & 1) {
                  u[p] ^= e[j];
                  f[t] ^= 1;
                }
                p++;
              }
            auto it = ids[r].find(f);
            if (it == ids[r].end())
              continue;
            auto h = ids[r].at(u);
            nodes[h].fork.push_back({id, it->second});
            fg[k]++;
          }
    }
  for (int i = 1; i <= 3; i++)
    cerr << i << " forks " << fg[i] << endl;
}
long long tests[4], miss[4];
unordered_map<long long, int> memo;
bool go(int id, int mask) {
  if (!id)
    return false;
  Node &x = nodes[id];
  int k = x.k;
  tests[k]++;
  Z a = sub[mask];
  for (int j = 0; j < k; j++)
    a &= dotp[x.eq[j]];
  assert(__builtin_popcount(mask) >= k);
  int size = 1 << (__builtin_popcount(mask) - k);
  assert(a.count() == size);
  if ((x.possible & a).count() * 2 < size)
    return false;
  if (x.n == 12)
    return true;
#ifdef EARLY
  if (k >= 2)
    return true;
#endif
  long long key = 4096LL * id + mask;
  auto it = memo.find(key);
  if (it != memo.end())
    return it->second;
  miss[k]++;

  int newm = mask | (1 << (11 - x.n));
  for (int j = 0; j <= 1; j++)
    if (go(x.ch[j], mask))
      return memo[key] = 1 + j;
  int c = x.ch[0], d = x.ch[1];
  if (nodes[c].fork.size() > nodes[d].fork.size())
    swap(c, d);
  if (go(c, newm) && go(d, newm))
    return memo[key] = 3;
  if (size > 1)
    for (int i = 0; i < x.fork.size(); i++) {
      auto [l, h] = x.fork[i];
      Node &y = nodes[l];
      Z f = a;
      for (int j = 0; j <= k; j++)
        f &= dotp[y.eq[j]];
      if (f.none() || f == a)
        continue;
      if (go(l, mask) && go(h, mask))
        return memo[key] = 4 + i * 3;
      for (int j = 0; j <= 1; j++)
        if (go(y.ch[j], newm) && go(nodes[h].ch[j ^ 1], newm))
          return memo[key] = 5 + j + i * 3;
    }
  return memo[key] = 0;
}
int main() {
  build();
  for (int mask : {0, 2048}) {
    bool t = go(ids[2].at({}), mask);
    cout << "initial mask " << mask << " escape " << t << endl;
    assert(!t);
    for (int i = 0; i < 4; i++)
      cout << i << " " << tests[i] << " " << miss[i] << endl;
  }
}
