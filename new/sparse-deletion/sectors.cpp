#include <bits/stdc++.h>
using namespace std;
using L = uint64_t;
struct M {
  L a, b, c, d;
};
constexpr M A[] = {
    {21, 7, 13, 8}, {11, 2, 53, 29}, {5, 16, 9, 7}, {3, 9, 12, 41}};
constexpr int N = 12, U = 1 << N;
L val[U], col[U];
int deg[U];
int main() {
  int p, q, a, b;
  vector<array<int, 3>> four;
  ifstream in("four.txt");
  int head;
  while (in >> head >> a >> p >> q)
    four.push_back({a, p, q});
  ofstream out("hits");
  vector<array<int, 8>> sets;
  while (cin >> p >> q >> a >> b)
    sets.push_back({a, a ^ p, a ^ q, a ^ p ^ q, b, b ^ p, b ^ q, b ^ p ^ q});
  for (int r = 0; r < 2048; r++) {
    val[0] = 1;
    col[0] = 0;
    for (int t = N - 1; t >= 0; t--)
      for (int j = (U >> (t + 1)) - 1; j >= 0; j--) {
        L a = val[j], c = col[j];
        for (int i = 0; i < 2; i++) {
          auto m = A[2 * ((r >> t) & 1) + i];
          val[2 * j + i] = m.a * a + m.b * c;
          col[2 * j + i] = m.c * a + m.d * c;
        }
      }
    for (int i = 0; i < U; i++)
      deg[i] = __builtin_popcount(r & i);
    for (auto [x, d, u] : four) {
      if (deg[x] == deg[x ^ d] && deg[x] == deg[x ^ u] &&
          deg[x] == deg[x ^ u ^ d] &&
          val[x] + val[x ^ d] == val[x ^ u] + val[x ^ u ^ d])
        out << r << " " << x << " " << d << " " << u << "\n";
    }
    for (int k = 0; k < sets.size(); k++) {
      auto &h = sets[k];
      int d = deg[h[0]];
      if (d != deg[h[1]] || d != deg[h[2]] || d != deg[h[3]] ||
          d != deg[h[4]] || d != deg[h[5]] || d != deg[h[6]] || d != deg[h[7]])
        continue;
      if (val[h[0]] + val[h[1]] + val[h[2]] + val[h[3]] ==
          val[h[4]] + val[h[5]] + val[h[6]] + val[h[7]])
        cout << r << " " << k << "\n";
    }
  }
}
