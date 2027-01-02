#include <bits/stdc++.h>
using namespace std;
// Sorted phase set. The two sectors are normalized by a leading zero.
using A = u16string;
bool forget = false;
int lab[1024][2048];
bitset<2048> blocked[1024][2048];
string bad[1024];
using Z = bitset<2048>;
Z ex[12][2048];
Z sub[2048];
bool maskw[12][1024][2048];
int pref[12][1024];
long long calls[12], countn[12];
unordered_map<A, bool> memo[11][1024];
unordered_map<Z, int> ids;
int zid(const Z &z) {
  if (z.none())
    return 0;
  auto t = ids.emplace(z, ids.size() + 1);
  assert(t.first->second < 65536);
  return t.first->second;
}
using State = tuple<int, int, A>;
vector<State> fail(int, int, const A &, Z);
// A single suffix policy works simultaneously for all phases in a.
bool uniformly(int n, int r, const A &a, const Z &z, int suffix = 0,
               int bits = 0) {
  if (n == 11) {
    for (int x : a)
      for (int j = suffix;; j = (j - 1) & suffix) {
        int h = (x << bits) | j;
        if (bad[r][h] == '1' && (blocked[r][h] & z).none())
          return false;
        if (!j)
          break;
      }
    return true;
  }
  int m = suffix;
  for (int x : a)
    m |= x << bits;
  if (maskw[n][r][m])
    return true;
  for (int t : {0, 1})
    if (!uniformly(n + 1, 2 * r + t, a, z, 2 * suffix, bits + 1))
      return false;
  for (int t : {0, 1})
    if (uniformly(n + 1, 2 * r + t, a, z, 2 * suffix + 1, bits + 1))
      return true;
  return false;
}
// True excludes every exact controller at this state.
bool W(int n, int r, const A &a, Z z = {}) {
  calls[n]++;
  int m = 0;
  for (int x : a)
    m |= x;
  if (maskw[n][r][m])
    return true;
  if (n == 11) {
    if (a.size() < (1 << __builtin_popcount(m))) {
      Z add = sub[m];
      for (auto x : a)
        add.reset(x);
      z |= add;
    }
    int k = 0;
    for (int x : a)
      if (bad[r][x] == '0' || (blocked[r][x] & z).any())
        k++;
    return 2 * k > a.size();
  }
  if (uniformly(n, r, a, z))
    return true;

  A key = a;
  key += char16_t(zid(z));
  auto &M = memo[n][r];
  auto it = M.find(key);
  if (it != M.end())
    return it->second;
  countn[n]++;
  return M[key] = fail(n, r, a, z).empty();
}
A push(const A &a, int t) {
  A b;
  b.reserve(a.size() * (1 + t));
  for (int x : a) {
    b += 2 * x;
    if (t)
      b += 2 * x + 1;
  }
  return b;
}
using E = bitset<1024>;
E dotp[2048], allowed[12], compatible[1024][2048];
E universe = E().set();
unordered_map<A, E> ememo[11][1024];
// Bit j represents a hypothetical earlier functional e=2j.
// Retain a superset of the functionals compatible with a successful
// continuation.
E lose(int n, int r, const A &a, Z z) {
  if (forget) return universe;
  if (W(n, r, a, z))
    return {};
  if (n == 11) {
    int m = 0;
    for (int x : a)
      m |= x;
    Z add = sub[m];
    for (auto x : a)
      add.reset(x);
    z |= add;
    vector<int> v;
    for (int x : a)
      if (bad[r][x] == '1' && (blocked[r][x] & z).none())
        v.push_back(x);
    int threshold = (a.size() + 1) / 2;
    if (v.size() == threshold) {
      E e = universe;
      for (int x : v)
        e &= compatible[r][x];
      return e;
    }
    // Parallel binary addition over all functionals. Threshold is a power of
    // two.
    E b[12];
    for (int x : v) {
      E c = compatible[r][x];
      for (int i = 0; c.any(); i++) {
        E q = b[i] & c;
        b[i] ^= c;
        c = q;
      }
    }
    int d = __builtin_ctz(threshold);
    E e;
    for (int i = d; i < 12; i++)
      e |= b[i];
    return e;
  }

  A key = a;
  key += char16_t(zid(z));
  auto &M = ememo[n][r];
  auto it = M.find(key);
  if (it != M.end())
    return it->second;
  auto f = push(a, 0), o = push(a, 1);
  E res = lose(n + 1, 2 * r, f, z) | lose(n + 1, 2 * r + 1, f, z);
  if (!res.all())
    res |= lose(n + 1, 2 * r, o, z) & lose(n + 1, 2 * r + 1, o, z);
  for (int j = 1; j < a.size() && !res.all(); j++) {
    A u, v;
    for (int k = 0; k < a.size(); k++)
      (__builtin_parity(j & k) ? u : v) += a[k];
    Z zu = z, zv = z;
    if (z.none()) {
      for (int x : u)
        zv |= ex[n][x];
      for (int x : v)
        zu |= ex[n][x];
    }
    res |= lose(n, r, u, zu) & lose(n, r, v, zv);
    auto U = push(u, 1), V = push(v, 1);
    res |= lose(n + 1, 2 * r, U, zu) & lose(n + 1, 2 * r + 1, V, zv);
    res |= lose(n + 1, 2 * r, V, zv) & lose(n + 1, 2 * r + 1, U, zu);
  }
  return M[key] = res;
}
// Restrict to functionals supported on the prefix and realizing this split.
E choose(int n, const A &u, const A &v) {
  if (forget) return universe;
  E ans = allowed[n];
  for (int x : u)
    ans &= ~dotp[(x ^ u[0]) << (11 - n)];
  for (int x : v)
    ans &= dotp[(x ^ u[0]) << (11 - n)];
  return ans;
}
vector<State> fail(int n, int r, const A &a, Z z = {}) {
  assert(n < 11);
  auto f = push(a, 0), o = push(a, 1);
  for (int t : {0, 1})
    if (!W(n + 1, 2 * r + t, f, z))
      return {{n + 1, 2 * r + t, f}};
  int m = 0;
  for (auto x : o)
    m |= x;
  bool g = maskw[n + 1][2 * r][m] || maskw[n + 1][2 * r + 1][m];
  if (!g &&
      (uniformly(n + 1, 2 * r, o, z) || uniformly(n + 1, 2 * r + 1, o, z)))
    g = true;
  // Visit the report with fewer nonzero terminal classes first. Both labels are
  // tested.
  int fav = pref[n + 1][2 * r + 1] < pref[n + 1][2 * r];
  if (!g && !W(n + 1, 2 * r + fav, o, z) && !W(n + 1, 2 * r + 1 - fav, o, z))
    return {{n + 1, 2 * r, o}, {n + 1, 2 * r + 1, o}};
  for (int j = 1; j < a.size(); j++) {
    A u, v;
    for (int k = 0; k < a.size(); k++)
      (__builtin_parity(j & k) ? u : v) += a[k];
    Z zu = z, zv = z;
    if (z.none()) {
      for (int x : u)
        zv |= ex[n][x];
      for (int x : v)
        zu |= ex[n][x];
    }
    if (!W(n, r, v, zv) && !W(n, r, u, zu) &&
        (choose(n, u, v) & lose(n, r, u, zu) & lose(n, r, v, zv)).any())
      return {{n, r, u}, {n, r, v}};
    if (!g) {
      auto U = push(u, 1), V = push(v, 1);
      for (int t : {0, 1}) {
        if (!W(n + 1, 2 * r + fav, fav ? V : U, fav ? zv : zu) &&
            !W(n + 1, 2 * r + 1 - fav, fav ? U : V, fav ? zu : zv) &&
            (choose(n, u, v) & lose(n + 1, 2 * r, U, zu) &
             lose(n + 1, 2 * r + 1, V, zv))
                .any())
          return {{n + 1, 2 * r, U}, {n + 1, 2 * r + 1, V}};
        U.swap(V);
        swap(zu, zv);
      }
    }
  }
  return {};
}
int main(int argc, char **argv) {
  if (argc==2) {assert(string(argv[1])=="forget"); forget=true;}
  for (int e = 0; e < 1024; e++) {
    for (int x = 0; x < 2048; x++)
      if (__builtin_parity(x & (2 * e)))
        dotp[x].set(e);
    for (int n = 0; n <= 10; n++)
      if ((e & ((1 << (10 - n)) - 1)) == 0)
        allowed[n].set(e);
  }
  for (int x = 0; x < 2048; x++) {
    sub[x].set(0);
    for (int h = x; h; h = (h - 1) & x)
      sub[x].set(h);
  }
  for (int n = 0; n <= 11; n++)
    for (int i = 0; i < 2048; i++)
      ex[n][i >> (11 - n)].set(i);
  for (int i = 0; i < 1024; i++) {
    int id, d, e;
    cin >> id >> d >> e;
    assert(id == i);
    for (int j = 0; j < 2048; j++) {
      cin >> lab[i][j];
      assert(cin);
      bad[i] += lab[i][j] ? '1' : '0';
    }
    assert(lab[i][0] == 0);
    for (int t : lab[i])
      assert(0 <= t && t < 2048);
    E possible[2048];
    int first[2048] = {};
    for (int j = 0; j < 2048; j++) {
      int t = lab[i][j];
      if (!first[t]) {
        first[t] = j + 1;
        possible[t] = universe;
      }
      possible[t] &= ~dotp[j ^ (first[t] - 1)];
    }
    for (int j = 0; j < 2048; j++)
      compatible[i][j] = possible[lab[i][j]];
    Z classes[2048];
    for (int j = 0; j < 2048; j++)
      classes[lab[i][j]].set(j);
    for (int j = 0; j < 2048; j++)
      blocked[i][j] = classes[lab[i][j]];
    for (int j = 0; j < 2048; j++) {
      bool ok = bad[i][j] == '0';
      pref[11][i] += !ok;
      for (int h = j; h; h &= h - 1)
        ok &= maskw[11][i][j ^ (h & -h)];
      maskw[11][i][j] = ok;
    }
  }
  for (int n = 10; n >= 1; n--)
    for (int r = 0; r < (1 << (n - 1)); r++)
      for (int m = 0; m < (1 << n); m++) {
        pref[n][r] = pref[n + 1][2 * r] + pref[n + 1][2 * r + 1];
        auto *x = maskw[n + 1][2 * r], *y = maskw[n + 1][2 * r + 1];
        maskw[n][r][m] = x[2 * m] && y[2 * m] && (x[2 * m + 1] || y[2 * m + 1]);
      }
  for (A a : {A{0}, A{0, 1}}) {

    bool win = W(1, 0, a);
    cout << "initial phases " << a.size() << " win " << win << "\n";
    if (forget) return win ? 1 : 0;
    if (!win)
      return 1;
    for (int i = 1; i <= 11; i++)
      cout << i << " " << calls[i] << " " << countn[i] << "\n";
  }
}
