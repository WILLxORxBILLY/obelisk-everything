#include <bits/stdc++.h>
using namespace std;
int B(int x, int y) {
  int a[] = {22, 41, 73, 134, 97, 146, 148, 104}, s = 0;
  for (int i = 0; i < 8; i++)
    if (x >> i & 1)
      s += __builtin_popcount(a[i] & y);
  return s % 2;
}
int q(int x) {
  int s = 0;
  for (int i = 1; i <= 128; i *= 2)
    if (i & x)
      s += 1 + B(i, x % (i));
  return s % 2;
}
int e[135], id[256], T[135][8];
struct Node {
  unsigned char a, b, c, ty;
  int adj[8];
  unsigned char flip[8];
};
vector<Node> g;
int ix[135][135][135];
vector<array<int, 3>> sets;
void init() {
  int n = 0;
  for (int i = 1; i < 256; i++)
    if (!q(i)) {
      e[n] = i;
      id[i] = n++;
    }
  for (int i = 0; i < n; i++)
    for (int j = 0; j < 8; j++)
      T[i][j] = id[e[i] ^ (B(e[i], 1 << j) << j)];
  for (int i = 0; i < n; i++)
    for (int j = 0; j <= i; j++)
      for (int k = 0; k <= ((i == j) ? j : j - 1); k++) {
        if (i == j && k == j)
          continue;
        int a = e[i], b = e[j], c = e[k],
            t = (i == j         ? 5 + B(a, c)
                 : !(a ^ b ^ c) ? 4
                                : B(a, b) + B(b, c) + B(a, c));
        ix[i][j][k] = g.size();
        g.push_back({(unsigned char)i,
                     (unsigned char)j,
                     (unsigned char)k,
                     (unsigned char)t,
                     {},
                     {}});
      }
  for (auto &u : g)
    for (int l = 0; l < 8; l++) {
      int a = T[u.a][l], b = T[u.b][l], c = T[u.c][l];
      u.flip[l] = ((a < b) + (a < c) + (b < c)) % 2;
      if (u.a == u.b) {
        if (c > a)
          swap(a, c);
        b = a;
      }
      if (a < b)
        swap(a, b);
      if (b < c)
        swap(b, c);
      if (a < b)
        swap(a, b);
      u.adj[l] = ix[a][b][c];
    }
  int p[8] = {0, 1, 2, 3, 4, 5, 6, 7};
  vector<array<int, 135>> aut;
  do {
    bool ok = 1;
    for (int i = 0; i < 8; i++)
      for (int j = 0; j < i; j++)
        if (B(1 << p[i], 1 << p[j]) != B(1 << i, 1 << j))
          ok = 0;
    if (ok) {
      array<int, 135> m;
      for (int i = 0; i < 135; i++) {
        int y = 0;
        for (int j = 0; j < 8; j++)
          if (e[i] >> j & 1)
            y |= 1 << p[j];
        m[i] = id[y];
      }
      aut.push_back(m);
    }
  } while (next_permutation(p, p + 8));
  for (int i = 0; i < 135; i++)
    for (int j = i + 1; j < 135; j++)
      for (int k = j + 1; k < 135; k++) {
        array<int, 3> h = {i, j, k};
        bool ok = 1;
        for (auto &m : aut) {
          array<int, 3> z = {m[i], m[j], m[k]};
          sort(z.begin(), z.end());
          if (z < h) {
            ok = 0;
            break;
          }
        }
        if (ok)
          sets.push_back(h);
      }
  assert(aut.size() == 48 && sets.size() == 9962 && g.size() == 410040);
}
void test(int t) {
  auto s = sets[t];
  bool bad[135] = {};
  for (int x : s)
    bad[x] = 1;
  int n = g.size();
  vector<char> v(n), par(n);
  vector<int> q(n);
  for (int i = 0; i < n; i++) {
    auto &z = g[i];
    v[i] = bad[z.a] | bad[z.b] | bad[z.c];
  }
  vector<int> sizes[7];
  bool odd[7] = {};
  for (int i = 0; i < n; i++)
    if (v[i] != 2) {
      int r = 0;
      int k = g[i].ty;
      if (v[i])
        continue;
      q[r++] = i;
      v[i] = 2;
      for (int l = 0; l < r; l++) {
        auto &x = g[q[l]];
        bool d = bad[x.a] | bad[x.b] | bad[x.c];
        for (int m = 0; m < 8; m++) {
          int j = x.adj[m];
          int f = par[q[l]] ^ x.flip[m];
          if (v[j] == 2) {
            if (!d && par[j] != f)
              odd[k] = true;
          } else if (!(d && v[j])) {
            q[r++] = j;
            v[j] = 2;
            par[j] = f;
          }
        }
      }
      sizes[k].push_back(r);
    }
  for (int i = 0; i < 7; i++)
    if (sizes[i].size() != 1 || (i < 5 && !odd[i])) {
      cerr << "failure type " << i << " ";
      cerr << t << " S ";
      for (int x : s)
        cerr << e[x] << " ";
      for (auto &l : sizes) {
        cerr << "[";
        for (int x : l)
          cerr << x << ",";
        cerr << "]";
      }
      cerr << "\n";
      abort();
    }
}
int main() {
  init();
#pragma omp parallel for schedule(dynamic)
  for (int j = 0; j < (int)sets.size(); j++)
    test(j);
  cout << "9962 masks. Pair and oriented triangle connectivity passed." << endl;
}
