#include <bits/stdc++.h>
using namespace std;
constexpr int N = DEPTH, U = 1 << N, M = 4 * U, P = 65521;
using Z = bitset<M>;
using Arr = array<int, M>;
using Mat = vector<Arr>;
int inv[P];
Mat K[U];
Z parity[M];
Z spread(const Z &a) {
  Z v;
  for (int i = a._Find_first(); i < M; i = a._Find_next(i)) {
    v.set(2 * i);
    v.set(2 * i + 1);
  }
  return v;
}
struct Part {
  vector<int> col;
  vector<vector<int>> a;
  Z support;
};
vector<Part> parts[U];
void init(int r) {
  // Separate independent blocks of columns after reducing the basis.
  auto &H = K[r];
  int n = H.size();
  if (n == 0)
    return;
  vector<int> p(M);
  iota(p.begin(), p.end(), 0);
  function<int(int)> root = [&](int x) {
    return p[x] == x ? x : p[x] = root(p[x]);
  };
  map<int, Part> C;
  int k = 0;
  for (int i = 0; i < M && k < n; i++) {
    int u = k;
    while (u < n && !H[u][i])
      u++;
    if (u == n)
      continue;
    swap(H[u], H[k]);
    unsigned s = inv[H[k][i]];
    for (int j = 0; j < M; j++)
      H[k][j] = H[k][j] * s % P;
    for (int l = 0; l < n; l++)
      if (l != k && H[l][i]) {
        unsigned s = P - H[l][i];
        for (int j = 0; j < M; j++)
          H[l][j] = (H[l][j] + H[k][j] * s) % P;
      }
    k++;
  }
  assert(k == n);
  for (auto &v : H) {
    int x = -1;
    for (int i = 0; i < M; i++)
      if (v[i]) {
        if (x < 0)
          x = i;
        else
          p[root(i)] = root(x);
      }
  }
  for (int i = 0; i < M; i++)
    if (any_of(H.begin(), H.end(), [&](auto &v) { return v[i]; })) {
      auto &f = C[root(i)];
      f.col.push_back(i);
      f.support.set(i);
    }
  for (auto &[j, f] : C) {
    for (auto &v : H) {
      vector<int> b;
      for (int i : f.col)
        b.push_back(v[i]);
      if (any_of(b.begin(), b.end(), [](int x) { return x; }))
        f.a.push_back(move(b));
    }
    parts[r].push_back(move(f));
  }
}
unordered_map<Z, Z> cacheT[U];
// Eliminate basis directions until every row vanishes outside b.
Z possible(int r, const Z &b) {
  Z m;
  for (auto &h : parts[r]) {
    Z f = h.support & b;
    if (f.none())
      continue;
    if (h.support == f) {
      m |= f;
      continue;
    }
    if (h.a.size() == 1)
      continue;
    auto &d = cacheT[r];
    auto it = d.find(f);
    if (it != d.end()) {
      m |= it->second;
      continue;
    }
    auto a = h.a;
    int w = h.col.size(), n = a.size();
    for (int i = 0; i < w && n; i++)
      if (!f[h.col[i]]) {
        int j = 0;
        while (j < n && !a[j][i])
          j++;
        if (j == n)
          continue;
        swap(a[j], a[--n]);
        unsigned q = inv[a[n][i]];
        for (int l = 0; l < n; l++)
          if (a[l][i]) {
            unsigned s = P - a[l][i] * q % P;
            for (int k = 0; k < w; k++)
              a[l][k] = (a[l][k] + a[n][k] * s) % P;
          }
      }
    Z v;
    for (int j = 0; j < n; j++)
      for (int i = 0; i < w; i++)
        if (a[j][i])
          v.set(h.col[i]);
    d.emplace(f, v);
    m |= v;
  }
  return m;
}
Z full[2 * U];
long long calls[2 * U];
using State = pair<Z, Z>;
struct Hash {
  size_t operator()(const State &x) const {
    return hash<Z>()(x.first) + 1000003 * hash<Z>()(x.second);
  }
};
unordered_map<State, int, Hash> memo[U];
unordered_map<Z, Z> masks[U * 2];
// All prefix points with a potentially active descendant.
Z reach(int r, const Z &b) {
  if ((b & full[r]).none())
    return {};
  auto &d = masks[r];
  auto it = d.find(b);
  if (it != d.end())
    return it->second;
  Z m;
  if (r >= U)
    m = possible(r - U, b);
  else {
    Z k = spread(b);
    Z g = reach(2 * r, k) | reach(2 * r + 1, k);
    for (int i = g._Find_first(); i < M; i = g._Find_next(i))
      m.set(i / 2);
  }
  d.emplace(b, m);
  return m;
}
// The leading 1 stores depth. A nonzero answer is an escape.
bool go(int r, const Z &a, const Z &b) {
  if ((full[r] & a).count() * 2 < a.count())
    return false;
  if ((reach(r, b) & a).count() * 2 < a.count())
    return false;
  if (r >= U) {
    calls[r]++;
    return true;
  }
  auto &d = memo[r];
  auto it = d.find({a, b});
  if (it != d.end())
    return it->second;
  if (++calls[r] % 1000000 == 0)
    cerr << r << " " << calls[r] << endl;
  Z o = spread(a), f = o & parity[1], g = o ^ f, B = spread(b);
  // g appends zero
  int ans = 0;
  for (int j : {0, 1})
    if (go(2 * r + j, g, B)) {
      ans = 1 + j;
      break;
    }
  auto both = [&](int t, const Z &x, const Z &y, const Z &c, const Z &d) {
    if ((full[t] & x).count() * 2 < x.count() ||
        (full[t + 1] & y).count() * 2 < y.count())
      return false;
    return go(t, x, c) && go(t + 1, y, d);
  };
  if (!ans && both(2 * r, o, o, B, B))
    ans = 3;
  if (!ans && a.count() > 1) {
    unordered_set<Z> used;
    int lim = 4 * (1 << (31 - __builtin_clz(r)));
    for (int i = 1; i < lim; i++) {
      Z u = a & parity[i], v = a ^ u;
      if (u.none() || v.none())
        continue;
      Z l = b & parity[i], k = b ^ l;
      if (!used.insert(l).second)
        continue;
      Z L = spread(l), D = B ^ L, x = o & L, y = o ^ x;
      if (both(2 * r, x, y, L, D)) {
        ans = 4 * i;
        break;
      }
      if (both(2 * r, y, x, D, L)) {
        ans = 4 * i + 1;
        break;
      }
      if (go(r, u, l) && go(r, v, k)) {
        ans = 4 * i + 2;
        break;
      }
    }
  }
  d.emplace(State{a, b}, ans);
  return ans;
}
int main() {
  inv[1] = 1;
  for (int i = 2; i < P; i++)
    inv[i] = P - unsigned(P / i) * inv[P % i] % P;
  for (int i = 0; i < M; i++)
    for (int j = 0; j < M; j++)
      parity[i][j] = __builtin_parity(i & j);
  int r, total = 0;
  while (cin >> r) {
    assert(0 <= r && r < U);
    total++;
    Arr v;
    for (int &x : v) {
      cin >> x;
      assert(cin && 0 <= x && x < P);
    }
    K[r].push_back(v);
  }
  assert(total == (N == 6 ? 740 : 3848));
  cout << "suffix calls " << N << " kernel rows " << total << endl;
  for (int i = 0; i < U; i++) {
    init(i);
    for (auto &p : parts[i])
      full[U + i] |= p.support;
  }
  for (int i = U - 1; i > 0; i--) {
    auto g = full[2 * i] | full[2 * i + 1];
    for (int j = 0; j < M / 2; j++)
      if (g[2 * j] || g[2 * j + 1])
        full[i].set(j);
  }
  bool ok = go(1, 15, 15);
  cout << "escape " << ok << endl;
  assert(!ok);
  for (int j = 1; j <= U; j *= 2)
    cout << "calls " << j << " " << accumulate(calls + j, calls + 2 * j, 0LL)
         << endl;
}
