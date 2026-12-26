"""What a formulation adds (14p).  On the 4-profile model (one charge plane; items = the three
nonzero profiles; reading I: a performed pair adds a trace item with the sum profile):
 (A) a priority: a law with one third anchor w, built in the grammar.  Its value depends on the
     three comparisons B(u,v), B(w,u), B(w,v) (leaves at u, v, w reduce to these), so it is a
     Boolean function f of three bits with f(0,0,0) = 0 when no constant is used.
     Search every such f for one that meets F2 read as witnessed (performs some positive pair)
     and under which no trace item is ever performed: then the process stops.
 (B) a history-reading law: perform positive pairs of underived items only.  It meets F2 read
     as witnessed and stops after finitely many steps."""
from itertools import product
def B(x, y): return ((x & 1) & ((y >> 1) & 1)) ^ (((x >> 1) & 1) & (y & 1))
P = [1, 2, 3]
found = []
for w in P:
    for bits in product((0, 1), repeat=7):
        table = dict(zip([t for t in product((0, 1), repeat=3) if t != (0, 0, 0)], bits))
        f = lambda u, v: table.get((B(u, v), B(w, u), B(w, v)), 0)
        performed = [(u, v) for u in P for v in P if f(u, v)]
        if not any(B(u, v) for u, v in performed): continue          # F2 read as witnessed
        traces = {u ^ v for u, v in performed if u != v}            # profiles of trace items
        # a trace item enters a later performed pair if f holds with it on either side, against any item
        alive = any(f(k, t) or f(t, k) for t in traces for k in P + list(traces) if t)
        zero_trace = any(u == v for u, v in performed)              # a silent self-pair gives a zero-profile trace
        if not alive and not zero_trace:
            found.append((w, performed))
print(f"(A) laws with one third anchor that meet F2 read as witnessed and stop: {len(found)}")
for w, perf in found[:4]: print(f"    anchor w = {w}: performed pairs {perf}; no trace item is ever performed")
# (B) history-reading law
items = [(p, 0) for p in P]                                          # (profile, depth)
performed = [(i, j) for i in items for j in items if B(i[0], j[0]) and i[1] == 0 and j[1] == 0]
print(f"(B) history-reading law (underived items only): {len(performed)} steps, then none: "
      f"every trace has depth 1 and is never performed")
