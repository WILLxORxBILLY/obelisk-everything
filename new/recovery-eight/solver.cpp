#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;
constexpr int N = DEPTH, U = 1 << N, M = 4 * U, P = 2;
using Z = bitset<M>;
using Arr = array<int, M>;
using Mat = vector<Arr>;
int inv[P];
Mat K[U];
Z parity[M];
Z spread(const Z &a) {
  uint32_t from[M / 32];
  memcpy(from, &a, sizeof(a));
  uint64_t to[M / 64];
  for (int i = 0; i < M / 64; i++)
    to[i] = _pdep_u64(from[i], 0x5555555555555555ULL) * 3;
  Z result;
  memcpy(&result, to, sizeof(to));
  return result;
}
using V = __uint128_t;
using L = uint64_t;
int lsb(V x) {
  assert(x);
  return L(x) ? __builtin_ctzll(L(x)) : 64 + __builtin_ctzll(L(x >> 64));
}
struct Slice {
  L mask;
  int word, shift;
};
struct Cell {
  V key, value;
};
struct Part {
  vector<int> col;
  vector<vector<int>> a;
  Z support;
  vector<Slice> ext;
  vector<V> paritycheck;
  vector<Cell> table;
  void prepare() {
    int w = col.size();
    assert(w <= 128);
    int acc = 0;
    L arr[M / 64];
    memcpy(arr, &support, sizeof(arr));
    for (int i = 0; i < M / 64; i++)
      if (arr[i]) {
        ext.push_back({arr[i], i, acc});
        acc += __builtin_popcountll(arr[i]);
      }
    assert(acc == w);
    vector<int> piv;
    for (auto &r : a) {
      int j = 0;
      while (!r[j])
        j++;
      piv.push_back(j);
    }
    paritycheck.resize(w);
    int k = 0;
    for (int i = 0; i < w; i++)
      if (find(piv.begin(), piv.end(), i) == piv.end()) {
        V t = V(1) << k++;
        paritycheck[i] = t;
        for (int j = 0; j < a.size(); j++)
          if (a[j][i])
            paritycheck[piv[j]] |= t;
      }
    if (a.size() > 1)
      table.resize(1 << min(w, 11));
  }
  V permitted(V f) {
    if (!(f & (f - 1)))
      return 0;
    int idx =
        ((L(f) * 0x9e3779b97f4a7c15ULL + L(f >> 64) * 0x6a09e667f3bcc909ULL) >>
         40) &
        (table.size() - 1);
    auto &cell = table[idx];
    if (cell.key == f)
      return cell.value;
    V available = 0, cols[128], combos[128], used = 0;
    for (V t = f; t; t &= t - 1) {
      int i = lsb(t);
      V y = paritycheck[i], w = V(1) << i;
      while (y) {
        int j = lsb(y);
        V mask = V(1) << j;
        if (!(used & mask)) {
          cols[j] = y;
          combos[j] = w;
          used |= mask;
          break;
        }
        y ^= cols[j];
        w ^= combos[j];
      }
      if (!y)
        available |= w;
    }
    cell = {f, available};
    return available;
  }
};
vector<Part> parts[U];
void init(int r) {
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
    f.prepare();
    parts[r].push_back(move(f));
  }
}
Z possible(int r, const Z &b) {
  L src[M / 64], dst[M / 64] = {};
  memcpy(src, &b, sizeof(src));
  for (auto &h : parts[r]) {
    if (h.a.size() == 1) {
      bool ok = true;
      for (auto &t : h.ext)
        if ((src[t.word] & t.mask) != t.mask) {
          ok = false;
          break;
        }
      if (ok)
        for (auto &t : h.ext)
          dst[t.word] |= t.mask;
      continue;
    }
    V f = 0;
    for (auto &t : h.ext)
      f |= V(_pext_u64(src[t.word], t.mask)) << t.shift;
    V v = h.permitted(f);
    if (v)
      for (auto &t : h.ext)
        dst[t.word] |= _pdep_u64(L(v >> t.shift), t.mask);
  }
  Z m;
  memcpy(&m, dst, sizeof(dst));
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
// cap the caches. Entries are independently recomputable.
struct Potential {
  Z lo, hi;
  int coverage(const Z &a) const { return (lo & a).count() + (hi & a).count(); }
};
long long tests;
unordered_map<Z, Potential> masks[2 * U];
Z extract(const Z &a, int p) {
  L from[M / 64];
  memcpy(from, &a, sizeof(from));
  uint32_t to[M / 32] = {};
  for (int i = 0; i < M / 64; i++)
    to[i] = _pext_u64(from[i], 0x5555555555555555ULL << p);
  Z result;
  memcpy(&result, to, sizeof(to));
  return result;
}
// Two bit planes mean positive capacity and full capacity.
Potential potential(int r, const Z &b) {
  if ((b & full[r]).none())
    return {};
  auto &d = masks[r];
  auto it = d.find(b);
  if (it != d.end())
    return it->second;
  Potential p;
  if (r >= U)
    p.lo = p.hi = possible(r - U, b);
  else {
    Z k = spread(b);
    for (int t : {2 * r, 2 * r + 1}) {
      auto v = potential(t, k);
      Z a = extract(v.lo, 0), c = extract(v.lo, 1);
      p.lo |= a | c;
      p.hi |= extract(v.hi, 0) | (a & extract(v.hi, 1));
    }
  }
  if (d.size() >= 24000)
    d.clear();
  d.emplace(b, p);
  return p;
}
Z reach(int r, const Z &b) { return potential(r, b).lo; }
bool W[2 * U][M];
void setup() {
  for (int r = U; r < 2 * U; r++) {
    for (int i = 0; i < M; i++) {
      W[r][i] = !full[r][i];
      for (int j = i; j; j &= j - 1)
        W[r][i] &= W[r][i ^ (j & -j)];
    }
  }
  for (int r = U - 1; r; r--) {
    for (int i = 0; i < M / 2; i++)
      W[r][i] = W[2 * r][2 * i] && W[2 * r + 1][2 * i] &&
                (W[2 * r][2 * i + 1] || W[2 * r + 1][2 * i + 1]);
  }
}
bool shortcut(int r, const Z &a) {
  int m = 0;
  for (int j = a._Find_first(); j < M; j = a._Find_next(j))
    m |= j;
  return W[r][m];
}

unordered_map<Z, bool> old[U];
Z cube[M];
using E = bitset<M / 2>;
E universe = E().set(), match[U][M], crossing[M], valid[2 * U];
// Pack one column per even functional, with all unused future coefficients zero
// for valid equations.
void prep() {
  for (int x = 0; x < M; x++)
    for (int j = 0; j < M / 2; j++)
      crossing[x][j] = __builtin_parity(x & (2 * j));
  for (int j = 0; j < M / 2; j++) {
    Z l = parity[2 * j];
    for (int r = 0; r < U; r++) {
      Z z = possible(r, l) | possible(r, ~l);
      for (int x = z._Find_first(); x < M; x = z._Find_next(x))
        match[r][x].set(j);
    }
  }
  for (int r = 1; r < U; r++) {
    int top = 1 << (31 - __builtin_clz(r));
    for (int i = 0; i < 4 * top; i++)
      valid[r].set(i * U / top / 2);
  }
}
E credit[2 * U][M][4];
// credit[r][v][l] stores upper bounds of at least l+1 quarters.
void fillCredit() {
  for (int i = U; i < 2 * U; i++)
    for (int v = 0; v < M; v++)
      for (auto &x : credit[i][v])
        x = match[i - U][v];
  for (int r = U - 1; r; r--) {
    for (int v = 0; v < M / 2; v++)
      for (int t : {2 * r, 2 * r + 1}) {
        E *x = credit[t][2 * v], *y = credit[t][2 * v + 1];
        for (int l = 0; l < 4; l++) {
          E h = x[l];
          for (int i = 0; i <= l; i++)
            if (2 * l + 1 - i <= 4)
              h |= (i ? x[i - 1] : universe) & y[2 * l - i];
          credit[r][v][l] |= h;
        }
      }
  }
}
E survive[2 * U][M];
// Weak necessary survival for the down-set of a bit mask.
void layer() {
  for (int r = U; r < 2 * U; r++)
    for (int i = 0; i < M; i++) {
      E h = match[r - U][i];
      for (int j = i; j; j &= j - 1)
        h |= survive[r][i ^ (j & -j)];
      survive[r][i] = h;
    }
  for (int r = U - 1; r; r--)
    for (int i = 0; i < M / 2; i++) {
      auto x = survive[2 * r], y = survive[2 * r + 1];
      survive[r][i] = x[2 * i] | y[2 * i] | (x[2 * i + 1] & y[2 * i + 1]);
    }
}
unordered_map<Z, E> memoEdge[2 * U];
// Simultaneously test every candidate inherited parity on the sampled set.
E edge(int r, const Z &a) {
  int m = 0;
  for (int x = a._Find_first(); x < M; x = a._Find_next(x))
    m |= x;
  if (W[r][m] || (full[r] & a).count() * 2 < a.count())
    return {};
  auto &d = memoEdge[r];
  auto it = d.find(a);
  if (it != d.end())
    return it->second;
  E ans;
  if (r >= U) {
    Z y = reach(r, a | ~cube[m]) & a;
    int w = (a.count() + 1) / 2;
    if (y.count() >= w) {
      if (y.count() == w) {
        ans = universe;
        for (int x = y._Find_first(); x < M; x = y._Find_next(x))
          ans &= match[r - U][x];
      } else {
        E sums[16];
        for (int x = y._Find_first(); x < M; x = y._Find_next(x)) {
          E c = match[r - U][x];
          for (int j = 0; c.any(); j++) {
            E t = c & sums[j];
            sums[j] ^= c;
            c = t;
          }
        }
        for (int j = __builtin_ctz(w); j < 16; j++)
          ans |= sums[j];
      }
    }
  } else {
    E sums[16];
    for (int x = a._Find_first(); x < M; x = a._Find_next(x)) {
      for (int l = 0; l < 4; l++) {
        E c = credit[r][x][l];
        for (int j = 0; c.any(); j++) {
          E t = c & sums[j];
          sums[j] ^= c;
          c = t;
        }
      }
    }
    for (int j = __builtin_ctz(a.count() * 2); j < 16; j++)
      ans |= sums[j];
    ans &= survive[r][m];
  }
  if (d.size() >= 18000)
    d.clear();
  d.emplace(a, ans);
  return ans;
}
// Search on A alone. Large unresolved sets pass this preliminary test.
bool cheap(int r, const Z &a) {
  int m = 0;
  for (int x = a._Find_first(); x < M; x = a._Find_next(x))
    m |= x;
  if (W[r][m] || (full[r] & a).count() * 2 < a.count())
    return false;
  if (r >= U) {
    Z b = a | ~cube[m];
    return (reach(r, b) & a).count() * 2 >= a.count();
  }
  if (a.count() > 16)
    return true;
  auto &d = old[r];
  auto it = d.find(a);
  if (it != d.end())
    return it->second;
  Z o = spread(a), g = o & ~parity[1];
  int j = full[2 * r].count() > full[2 * r + 1].count();
  bool raw = !(W[2 * r][2 * m + 1] || W[2 * r + 1][2 * m + 1]);
  bool ans = cheap(2 * r + 1 - j, g) || cheap(2 * r + j, g) ||
             (raw && cheap(2 * r + j, o) && cheap(2 * r + 1 - j, o));
  if (!ans && a.count() > 1) {
    // enumerate dual space using pivot bits
    int axes = 0;
    unsigned k = 0;
    for (int x = a._Find_first(); x < M; x = a._Find_next(x), k++)
      if (k && !(k & (k - 1)))
        axes |= 1 << (31 - __builtin_clz(unsigned(x ^ a._Find_first())));
    assert((1 << __builtin_popcount(axes)) == a.count());
    for (int e = axes; e; e = (e - 1) & axes) {
      Z u = a & parity[e], v = a ^ u;
      int base = u._Find_first(), scale = U >> (31 - __builtin_clz(r));
      E h = valid[r];
      for (int x = a._Find_first(); x < M; x = a._Find_next(x)) {
        E c = crossing[(base ^ x) * scale];
        h &= u[x] ? ~c : c;
      }
      auto pass = [&](int t, const Z &x, int k, const Z &y) {
        if ((h & edge(t, x) & edge(k, y)).none())
          return false;
        return cheap(t, x) && cheap(k, y);
      };
      if (pass(r, u, r, v)) {
        ans = true;
        break;
      }
      if (raw) {
        Z l = spread(u), right = o ^ l;
        if (pass(2 * r + j, l, 2 * r + 1 - j, right) ||
            pass(2 * r + j, right, 2 * r + 1 - j, l)) {
          ans = true;
          break;
        }
      }
    }
  }
  d.emplace(a, ans);
  return ans;
}
// Each parity already fixed on B must be admissible.
bool enough(int r, const Z &a, const Z &b) {
  if (r >= U)
    return (full[r] & a).count() * 2 >= a.count();
  if (!cheap(r, a))
    return false;
  E possible = edge(r, a);
  if (possible.none())
    return false;
  if (possible.all())
    return true;
  E missing = valid[r] & ~possible;
  int base = b._Find_first(), scale = U >> (31 - __builtin_clz(r));
  for (int x = b._Find_first(); x < M && missing.any(); x = b._Find_next(x))
    missing &= ~crossing[(base ^ x) * scale];
  return missing.none();
}
// Full search. Trim impossible translates before memoization.
bool go(int r, const Z &a, Z b) {
  if (r >= U)
    return 2 * (reach(r, b) & a).count() >= a.count();
  if (!enough(r, a, b))
    return false;
  if ((full[r] & a).count() * 2 < a.count())
    return false;
  ++tests;
  for (;;) {
    auto pay = potential(r, b);
    Z z = pay.hi;
    if (pay.coverage(a) < a.count())
      return false;
    if (b == a || (b & ~z).count() * 2 <= a.count())
      break;
    Z diff = b & ~z;
    bool change = false;
    while (diff.any()) {
      int u = diff._Find_first() ^ a._Find_first();
      Z c;
      for (int j = a._Find_first(); j < M; j = a._Find_next(j))
        c.set(j ^ u);
      diff &= ~c;
      if (pay.coverage(c) < a.count()) {
        b &= ~c;
        change = true;
      }
    }
    if (!change)
      break;
  }

  auto &d = memo[r];
  auto it = d.find({a, b});
  if (it != d.end())
    return it->second;
  ++calls[r];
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
    if (!enough(t + 1, y, d) || !enough(t, x, c))
      return false;
    if (potential(t + 1, d).coverage(y) < y.count())
      return false;
    if (potential(t, c).coverage(x) < x.count())
      return false;
    if (full[t].count() > full[t + 1].count())
      return go(t + 1, y, d) && go(t, x, c);
    return go(t, x, c) && go(t + 1, y, d);
  };
  bool raw = !shortcut(2 * r, o) && !shortcut(2 * r + 1, o);
  if (!ans && raw && both(2 * r, o, o, B, B))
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
      int bit = i * (U >> (31 - __builtin_clz(r))) / 2;
      Z L = spread(l), D = B ^ L, x = o & L, y = o ^ x;
      if (raw && edge(2 * r, x)[bit] && edge(2 * r + 1, y)[bit] &&
          both(2 * r, x, y, L, D)) {
        ans = 4 * i;
        break;
      }
      if (raw && edge(2 * r, y)[bit] && edge(2 * r + 1, x)[bit] &&
          both(2 * r, y, x, D, L)) {
        ans = 4 * i + 1;
        break;
      }
      if (edge(r, v)[bit] && edge(r, u)[bit] && cheap(r, v) && cheap(r, u) &&
          potential(r, k).coverage(v) >= v.count() && go(r, u, l) &&
          go(r, v, k)) {
        ans = 4 * i + 2;
        break;
      }
    }
  }
  if (d.size() >= 100000)
    d.clear();
  d.emplace(State{a, b}, ans);
  return ans;
}

// Independent primal restriction. Eliminate rows against every excluded
// coordinate, then take the union of the surviving basis supports.
Z direct(int r, Z b) {
  vector<Z> rows;
  for (auto &a : K[r]) {
    Z u;
    for (int i = 0; i < M; i++)
      u[i] = a[i];
    rows.push_back(u);
  }
  for (int j = 0; j < M; j++)
    if (!b[j]) {
      int h = 0;
      while (h < rows.size() && !rows[h][j])
        ++h;
      if (h == rows.size())
        continue;
      swap(rows[h], rows.back());
      Z t = rows.back();
      rows.pop_back();
      for (auto &v : rows)
        if (v[j])
          v ^= t;
    }
  Z u;
  for (auto &v : rows)
    u |= v;
  return u;
}
void audit() {
  static_assert((N == 7 || N == 8) && sizeof(Z) == M / 8);
  mt19937 gen(1948);
  int n = 0;
  for (int i = 0; i < M / 2; i++) {
    Z x = Z().set(i);
    Z y = spread(x);
    assert(y.count() == 2 && y[2 * i] && y[2 * i + 1]);
    for (int j : {0, 1})
      assert(extract(y, j) == x);
  }
  for (int r = 0; r < U; r++) {
    n += K[r].size();
    for (int t = 0; t <= 8; t++) {
      Z b;
      for (int j = 0; j < M; j++)
        if (gen() % 8 < t)
          b.set(j);
      assert(possible(r, b) == direct(r, b));
    }
    for (auto &p : parts[r])
      for (auto c : p.paritycheck)
        assert(c);
  }
  assert(n == (N == 7 ? 3848 : 19155));
  cout << "depth " << N << " rows " << n << " primal checks " << 9 * U << endl;
}
int main() {
  inv[1] = 1;
  for (int i = 2; i < P; i++)
    inv[i] = P - unsigned(P / i) * inv[P % i] % P;
  for (int i = 0; i < M; i++)
    for (int j = 0; j < M; j++)
      parity[i][j] = __builtin_parity(i & j);
  int r;
  while (cin >> r) {
    assert(0 <= r && r < U);
    Arr v;
    for (int &x : v) {
      cin >> x;
      assert(cin && (x == 0 || x == 1));
    }
    K[r].push_back(v);
  }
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
  for (int m = 0; m < M; m++) {
    cube[m].set(0);
    for (int j = m; j; j = (j - 1) & m)
      cube[m].set(j);
  }
  audit();
  setup();
  prep();
  layer();
  fillCredit();
  cheap(1, 15);
  bool ok = go(1, 15, 15);
  cout << "escape " << ok << endl;
  cout << "tests " << tests << endl;
  for (int j = 1; j < U; j *= 2)
    cout << "calls " << j << " " << accumulate(calls + j, calls + 2 * j, 0LL)
         << endl;
}
