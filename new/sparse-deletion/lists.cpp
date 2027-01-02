#include <bits/stdc++.h>
using namespace std;
map<pair<int, int>, vector<int>> planes[2048];
using Q = array<int, 3>;
set<Q> all[2048];
Q reduced(int x, int y, int z) {
  // 12-bit mask, rhs in bit 0
  Q a{x, y, z};
  int k = 0;
  for (int i = 12; i > 0; i--) {
    int h = k;
    while (h < 3 && !(a[h] >> i & 1))
      h++;
    if (h == 3)
      continue;
    swap(a[k], a[h]);
    for (int j = 0; j < 3; j++)
      if (j != k && (a[j] >> i & 1))
        a[j] ^= a[k];
    k++;
  }
  return a;
}
int main() {
  int r, x, d, p, q, a, b;
  ifstream f("hits");
  while (f >> r >> x >> d >> p)
    planes[r][{p, p ^ d}].push_back(x);
  for (r = 0; r < 2048; r++)
    for (auto &[uv, v] : planes[r]) {
      auto [u, w] = uv;
      all[r].insert(reduced(2 * u + 1, 2 * w + 1, 0));
      for (int i = 0; i < v.size(); i++)
        for (int j = 0; j < i; j++)
          for (int c : {0, 1})
            all[r].insert(reduced(2 * u + 1, 2 * w + 1, 2 * (v[i] ^ v[j]) + c));
    }
  vector<Q> bases;
  ifstream g("eight.txt");
  while (g >> p >> q >> a >> b)
    bases.push_back(reduced(2 * p, 2 * q, 2 * (a ^ b) + 1));
  ifstream h("sec");
  while (h >> r >> x)
    all[r].insert(bases[x]);
  long long n = 0;
  for (int i = 0; i < 2048; i++) {
    for (auto [x, y, z] : all[i])
      cout << i << " " << x << " " << y << " " << z << "\n";
    n += all[i].size();
  }
  cerr << "affine supports " << n << endl;
}
