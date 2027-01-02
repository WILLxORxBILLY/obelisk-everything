#include <bits/stdc++.h>
using namespace std;
using u = uint64_t;
constexpr int N = 11, M = 1 << N, P = 65521;
using row = vector<pair<u, int>>;
using Mat = vector<row>;
int inv[P];
row elim(const row &a, const row &b, int s, int p) {
  row ans;
  ans.reserve(a.size() + b.size());
  auto j = b.begin();
  for (auto [x, y] : a) {
    while (j != b.end() && j->first < x) {
      ans.emplace_back(j->first, (unsigned(j->second) * s) % p);
      j++;
    }
    if (j != b.end() && j->first == x) {
      y = (unsigned(j->second) * s + y) % p;
      j++;
    }
    if (y)
      ans.emplace_back(x, y);
  }
  for (; j != b.end(); ++j)
    ans.emplace_back(j->first, (unsigned(j->second) * s) % p);
  return ans;
}
void paths(u *x, int &k, u word, int b, int j, int w, int r) {
  if (j == N) {
    x[k++] = word;
    return;
  }
  int a = ((w >> j) & 1) + 2 * ((r >> j) & 1);
  for (int h = 0; h <= 1; h++)
    if (a || h == b)
      paths(x, k, word + (u(1) << (16 * a + 4 * b + 8 * h)), h, j + 1, w, r);
}
Mat kernel(int r, int p) {
  vector<int> groups[N + 1][N + 1];
  for (int w = 0; w < M; w++)
    groups[__builtin_popcount(w)][__builtin_popcount(w & r)].push_back(w);
  Mat K;
  for (auto &g : groups)
    for (auto &H : g)
      if (H.size() > 1) {
        unordered_map<u, pair<row, row>> piv;
        for (int w : H) {
          u x[M];
          int k = 0;
          paths(x, k, 0, 0, 0, w, r);
          sort(x, x + k);
          row A, B{{u(w), 1}};
          for (int j = 0; j < k;) {
            int l = j + 1;
            while (l < k && x[l] == x[j])
              l++;
            if ((l - j) % p)
              A.emplace_back(x[j], (l - j) % p);
            j = l;
          }
          while (!A.empty()) {
            auto [t, y] = A[0];
            auto it = piv.find(t);
            if (it == piv.end())
              break;
            auto &[C, D] = it->second;
            int s = p - (unsigned(y) * inv[C[0].second]) % p;
            A = elim(A, C, s, p);
            B = elim(B, D, s, p);
          }
          if (A.empty())
            K.push_back(move(B));
          else {
            u z = A[0].first;
            piv.emplace(z, make_pair(move(A), move(B)));
          }
        }
      }
  return K;
}
int main(int argc, char **argv) {
  inv[1] = 1;
  for (int i = 2; i < P; i++)
    inv[i] = P - (unsigned(P / i) * inv[P % i]) % P;
  for (int r = atoi(argv[1]); r < atoi(argv[2]); r += atoi(argv[3])) {
    ofstream f("mod/" + to_string(r) + ".tmp");
    for (int p : {P, 2}) {
      auto K = kernel(__builtin_popcount(r) > 5 ? (r ^ 2047) : r, p);
      f << K.size() << "\n";
      for (auto &v : K) {
        for (auto [x, y] : v)
          f << x << " " << y << " ";
        f << "\n";
      }
      if (K.empty()) {
        f << "0\n";
        break;
      }
    }
    f.close();
    string name = "mod/" + to_string(r);
    rename((name + ".tmp").c_str(), name.c_str());
    if (r % 10 == 0)
      cerr << r << " " << clock() / 1e6 << "\n";
  }
}
