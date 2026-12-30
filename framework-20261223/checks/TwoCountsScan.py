"""How common are the kinds? It depends on what one counts by. Agent-written, Dec 30, 2026 (Maldacena session). Steps 162 and 176.
The same things, from one each of some start items, counted in two ways that are both read off the things:
- by depth: all things at most n deep (rounds, step 162);
- by size: all things made of at most n start items.
Both put each thing after its makers. Printed: number of the commonest kind over that of the rarest."""
import numpy as np
def frame(items):
    h = (max(i.bit_length() for i in items) + 1) // 2
    B = lambda a, b: sum(((a >> 2 * i) & 1) * ((b >> 2 * i + 1) & 1) + ((a >> 2 * i + 1) & 1) * ((b >> 2 * i) & 1) for i in range(h)) % 2
    K = set(items); t = list(K)
    while t:
        a = t.pop()
        for b in list(K):
            if B(a, b) and a ^ b not in K: K.add(a ^ b); t.append(a ^ b)
    K = sorted(K); ix = {k: i for i, k in enumerate(K)}
    return K, ix, np.array([(ix[a ^ b], ix[a], ix[b]) for a in K for b in K if B(a, b)]).T
def depth(K, ix, pr, s, n):
    v = s.copy(); big = 0.; out = []
    for _ in range(n):
        w = np.zeros(len(K)); np.add.at(w, pr[0], v[pr[1]] * v[pr[2]]); w += s * np.exp(-2 * min(big, 300)); k = w.sum(); big = min(2 * big + np.log(k), 300.); v = w / k
        out.append(v.max() / v.min() if v.min() > 0 else np.inf)
    return out
def size(K, ix, pr, s, n, r):
    N = np.zeros((n + 1, len(K))); N[1] = s / r
    for j in range(2, n + 1): np.add.at(N[j], pr[0], (N[1:j][:, pr[1]] * N[1:j][::-1][:, pr[2]]).sum(0))
    out = []
    for m in (n - 1, n):                                            # all things of size at most m, on the scale r^m
        c = (N[1:m + 1] * r ** (np.arange(1, m + 1) - m)[:, None]).sum(0); out.append((c.max() / c.min(), N[m]))
    return out
ok = True
for name, items, r in (("one pair", [1, 2], 5.), ("four in a row", [1, 2, 5, 8], 8.), ("five in a row", [1, 2, 5, 8, 20], 9.)):
    K, ix, pr = frame(items); s = np.zeros(len(K)); s[[ix[i] for i in items]] = 1
    d = depth(K, ix, pr, s, 60); z = size(K, ix, pr, s, 200, r)
    none = [int((a[1] == 0).sum()) for a in z]; ok &= z[0][0] > 1.5 and z[1][0] > 1.5 and all(a > 0 for a in none) and (len(K) == 3 or abs(d[-1] - 1) < 1e-9)
    print(f"{name}, {len(K)} kinds. By depth, after 59 and 60 beats: {d[-2]:.4f}, {d[-1]:.4f}. By size, up to 199 and 200 start items: {z[0][0]:.4f}, {z[1][0]:.4f}. Kinds with no thing at all of size just 199, just 200: {none[0]}, {none[1]}")
print("as said: the even mix belongs to the count by depth" if ok else "NOT as said")
