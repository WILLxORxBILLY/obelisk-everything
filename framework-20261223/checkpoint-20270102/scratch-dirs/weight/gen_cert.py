# Writes the E6 certificate part of ReaderWeight.lean: for each charged meaning, a word of turns from start item 0.
import sys
sys.path.insert(0, '.')
from weight_scan import Start
E6 = Start(6, [(0, 1), (1, 2), (2, 3), (3, 4), (2, 5)])
par = {1: None}; order = [1]; i = 0
while i < len(order):
    u = order[i]; i += 1
    for t in range(6):
        w = u ^ (1 << t) if E6.B(u, 1 << t) else u
        if w not in par: par[w] = (u, t); order.append(w)
def word(v):
    out = []
    while par[v] is not None:
        u, t = par[v]; out.append(t); v = u
    return list(reversed(out))
cert = [(v, word(v)) for v in sorted(par)]
assert len(cert) == 36 and all(E6.q(v) == 1 for v, _ in cert)
print("def cert : List (Nat × List Nat) := [" + ", ".join(f"({v}, {w})" for v, w in cert) + "]")
