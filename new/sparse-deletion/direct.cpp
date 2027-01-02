// Direct verification up to the second split. The coordinates are chronological
// integers. Here a row encodes its RHS in the lowest bit.
#include <bits/stdc++.h>
using namespace std;
using Mask = bitset<4096>;
using L = uint64_t;
using Pair = array<int, 2>;
Mask eqn[8192], cube[4096];
struct V {
  Mask possible;
  map<int, int> next;
};
deque<V> v(1);
unordered_map<L, int> ids;
int get(int r, int a, int b, bool make = false) {
  L p = (L(r) << 26) + (a << 13) + b;
  auto t = ids.find(p);
  if (t != ids.end())
    return t->second;
  if (!make)
    return 0;
  ids[p] = v.size();
  v.emplace_back();
  return v.size() - 1;
}
void add(int r, int a, int b, Mask z) {
  if (b && a > b)
    swap(a, b);
  if (b) {
    int c = a ^ b;
    if (c < b) {
      if (c < a)
        b = a, a = c;
      else
        b = c;
    }
  }
  for (int d = 12; d >= 1; --d) {
    int shift = 12 - d;
    if ((a | b) & ((2 << shift) - 2))
      break;
    int i = get(r >> shift, a, b, true);
    v[i].possible |= z;
    if (b) {
      for (int x : {a, b, a ^ b}) {
        int j = get(r >> shift, x, 0, true);
        int t = min(a == x ? b : a, a ^ b == x ? b : a ^ b);
        v[j].next[t] = i;
      }
    } else if (a)
      v[get(r >> shift, 0, 0, true)].next[a] = i;
    int m = 1 << shift;
    z |= z >> m;
    z &= eqn[2 * m];
  }
}
unordered_map<L, bool> memo;
long long states[3];
bool go(int r, int mask, int e, int i) {
  int k = e == 0 ? 0 : 1;
  if (!i)
    return false;
  auto A = cube[mask] & eqn[e];
  if ((v[i].possible & A).count() * 2 < A.count())
    return false;
  if (r >= 4096)
    return true;
  L key = (L(i) << 12) + mask;
  auto it = memo.find(key);
  if (it != memo.end())
    return it->second;
  states[k]++;
  int n = 31 - __builtin_clz(r), both = mask | (1 << (11 - n));
  auto raw = [&](int j, int m) {
    return go(2 * r + j, m, e, get(2 * r + j, e, 0));
  };
  if (raw(0, mask) || raw(1, mask) || (raw(0, both) && raw(1, both)))
    return memo[key] = true;
  if (A.count() > 1)
    for (auto [a, l] : v[i].next) {
      if (a & 1)
        continue;
      auto t = v[i].next.find(a ^ 1);
      if (t == v[i].next.end())
        continue;
      int h = t->second;
      Mask low = A & eqn[a], high = A ^ low;
      if (!low.any() || !high.any())
        continue;
      if (!k) {
        if (go(r, mask, a, l) && go(r, mask, a ^ 1, h))
          return memo[key] = true;
        for (int j : {0, 1})
          if (go(2 * r + j, both, a, get(2 * r + j, a, 0)) &&
              go(2 * r + 1 - j, both, a ^ 1, get(2 * r + 1 - j, a ^ 1, 0)))
            return memo[key] = true;
      } else {
        // Grant success after a second split on reaching half, even
        // without imposing the report or the fresh bit on a raw split.
        states[2]++;
        if ((v[l].possible & low).count() * 2 >= low.count() &&
            (v[h].possible & high).count() * 2 >= high.count())
          return memo[key] = true;
      }
    }
  return memo[key] = false;
}
int main() {
  for (int i = 0; i < 4096; i++)
    for (int x = 0; x < 4096; x++) {
      eqn[2 * i + __builtin_parity(i & x)].set(x);
      if (!(x & ~i))
        cube[i].set(x);
    }
  int r, a, b, c;
  while (cin >> r >> a >> b >> c) {
    r += 4096;
    Mask z = eqn[a] & eqn[b] & eqn[c];
    add(r, 0, 0, z);
    set<int> eq{a, b, c, a ^ b, a ^ c, b ^ c, a ^ b ^ c};
    eq.erase(0);
    for (int x : eq)
      if (!(x & 2)) {
        add(r, x, 0, z);
        for (int y : eq)
          if (y > x && !(y & 2) && (x ^ y) > y)
            add(r, x, y, z);
      }
  }
  for (int m : {0, 2048}) {
    auto z = go(2, m, 0, get(2, 0, 0));
    cout << "direct " << m << " " << z << " " << states[0] << " " << states[1]
         << " " << states[2] << endl;
  }
}
