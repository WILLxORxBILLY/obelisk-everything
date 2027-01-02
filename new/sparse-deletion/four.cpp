#include <bits/stdc++.h>
using namespace std;
using L = uint64_t;
struct M {
  L a, b, c, d;
};
constexpr M A[] = {
    {21, 7, 13, 8}, {11, 2, 53, 29}, {5, 16, 9, 7}, {3, 9, 12, 41}};
constexpr int N = 12, U = 1 << N;
struct Pair {
  L v;
  int x;
};
vector<Pair> by[U];
L val[U], col[U];
vector<int> groups[N + 1][N + 1];
int main() {
  long long pairs = 0, coll = 0;
  for (int r = 0; r < 1; r++) {
    val[0] = 1;
    col[0] = 0;
    for (int t = N - 1; t >= 0; t--) {
      for (int j = (U >> (t + 1)) - 1; j >= 0; j--) {
        L a = val[j], c = col[j];
        for (int i = 0; i < 2; i++) {
          auto m = A[2 * ((r >> t) & 1) + i];
          val[2 * j + i] = m.a * a + m.b * c;
          col[2 * j + i] = m.c * a + m.d * c;
        }
      }
    }
    for (int x = 0; x < U; x++) {
      auto &H = groups[__builtin_popcount(x)][__builtin_popcount(x & r)];
      pairs += H.size();
      for (int y : H)
        by[x ^ y].push_back({val[x] + val[y], y});
      H.push_back(x);
    }
    for (auto &g : groups)
      for (auto &h : g)
        h.clear();
    for (int d = 1; d < U; d++) {
      auto &H = by[d];
      sort(H.begin(), H.end(), [](Pair a, Pair b) { return a.v < b.v; });
      for (int i = 0; i < H.size(); i++)
        for (int j = i + 1; j < H.size() && H[j].v == H[i].v; j++) {
          int x = H[i].x, y = H[j].x;
          if (((x ^ y) & ~d) == 0) {
            cout << r << " " << min(x, y) << " " << d << " " << (x ^ y) << "\n";
            coll++;
          }
        }
      H.clear();
    }
  }
  cerr << "four / equal sectors, tested pairs and candidates " << pairs << " "
       << coll << endl;
}
