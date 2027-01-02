#include <bits/stdc++.h>
using namespace std;
using L = uint64_t;
struct M {
  L a, b, c, d;
};
constexpr M A[] = {{21, 7, 13, 8}, {11, 2, 53, 29}};
constexpr int N = 12, U = 1 << N;
L val[U];
vector<int> H[N + 1];
struct T {
  L s;
  int x;
};
int main() {
  for (int x = 0; x < U; x++) {
    L a = 1, c = 0;
    for (int j = N - 1; j >= 0; j--) {
      auto m = A[(x >> j) & 1];
      tie(a, c) = make_pair(m.a * a + m.b * c, m.c * a + m.d * c);
    }
    val[x] = a;
    H[__builtin_popcount(x)].push_back(x);
  }
  long long planes = 0, hits = 0;
  for (int w = 2; w <= N - 2; w++) {
    vector<vector<int>> pairs(U);
    for (int x : H[w])
      for (int y : H[w])
        if (x < y)
          pairs[x ^ y].push_back(x);
    for (int p = 1; p < U; p++) {
      auto &B = pairs[p];
      if (B.empty())
        continue;
      vector<vector<T>> table(U);
      for (int x : B)
        for (int y : B)
          if (x < y) {
            int q = x ^ y;
            if (q < p || (q ^ p) < q)
              continue;
            table[q].push_back({val[x] + val[x ^ p] + val[y] + val[y ^ p], x});
            planes++;
          }
      for (int q = p + 1; q < U; q++) {
        auto &v = table[q];
        if (v.size() < 2)
          continue;
        sort(v.begin(), v.end(), [](T a, T b) { return a.s < b.s; });
        for (int i = 0; i < v.size(); i++)
          for (int j = i + 1; j < v.size() && v[j].s == v[i].s; j++) {
            cout << p << " " << q << " " << v[i].x << " " << v[j].x << "\n";
            hits++;
          }
      }
    }
  }
  cerr << "eight / equal sectors, planes and candidates " << planes << " "
       << hits << endl;
}
