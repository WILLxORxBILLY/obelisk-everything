import itertools
P = range(4)
E = [(x, y) for x in P for y in P if x != y]
def closure(S):
    S = set(S)
    while True:
        new = {(x, z) for (x, y) in S for (y2, z) in S if y == y2 and x != z} - S
        if not new: return frozenset(S)
        S |= new
def comp(L, R): return (L[0], R[1]) if L[1] == R[0] and L[0] != R[1] else None
def classes(lines, rights=None, lefts=None):
    prof = {}
    for L in lines:
        key = (tuple(comp(L, R) is not None for R in rights) if rights is not None else (),
               tuple(comp(X, L) is not None for X in lefts) if lefts is not None else ())
        prof.setdefault(key, []).append(L)
    return len(prof)
# the stated example
A, B, C, D = 0, 1, 2, 3
orig = [(A, B), (B, A), (A, C), (C, D)]
F = sorted(closure(orig))
print("closure adds:", sorted(set(F) - set(orig)))
print("classes over the closure's lines:", classes(F, rights=orig), classes(F, rights=F), classes(F, lefts=F), classes(F, rights=F, lefts=F))
fams = set(); v = {}
for m in range(1 << len(E)):
    S = [E[i] for i in range(len(E)) if m >> i & 1]
    Fm = sorted(closure(S)); fams.add(frozenset(Fm))
    if not S: continue
    c_orig = classes(Fm, rights=S); c_right = classes(Fm, rights=Fm); c_both = classes(Fm, rights=Fm, lefts=Fm)
    c_orig_on_S = classes(S, rights=S); c_gen_on_S = classes(S, rights=Fm)
    for name, cond in (("orig<genright", c_orig < c_right), ("orig<both", c_orig < c_both), ("onS: orig<gen", c_orig_on_S < c_gen_on_S),
                       ("onS: orig<both", c_orig_on_S < classes(S, rights=Fm, lefts=Fm))):
        v[name] = v.get(name, 0) + cond
print("distinct closed families:", len(fams), "| candidate counts for 1,646:", v)
def classes2(lines, rights=(), lefts=(), result=False):
    prof = {}
    for L in lines:
        f = (lambda X: X) if result else (lambda X: X is not None)
        key = (tuple(f(comp(L, R)) for R in rights), tuple(f(comp(X, L)) for X in lefts))
        prof.setdefault(key, []).append(L)
    return len(prof)
w = {}
for m in range(1 << len(E)):
    S = [E[i] for i in range(len(E)) if m >> i & 1]
    if not S: continue
    Fm = sorted(closure(S))
    tests = {
        "S both sides: S vs F": classes2(S, S, S) < classes2(S, Fm, Fm),
        "S both, results": classes2(S, S, S, True) < classes2(S, Fm, Fm, True),
        "F both: S vs F": classes2(Fm, S, S) < classes2(Fm, Fm, Fm),
        "F right results": classes2(Fm, S, (), True) < classes2(Fm, Fm, (), True),
        "S right results": classes2(S, S, (), True) < classes2(S, Fm, (), True),
        "S left: S vs F": classes2(S, (), S) < classes2(S, (), Fm),
        "F left: S vs F": classes2(Fm, (), S) < classes2(Fm, (), Fm),
    }
    for k, val in tests.items(): w[k] = w.get(k, 0) + val
print(w)
print("example with results:", classes2(F, orig, (), True), classes2(F, F, (), True), classes2(F, (), F, True), classes2(F, F, F, True))
# iterative refinement agreement count: 6,390 comparisons?  (sum over graphs of number of lines in the closure?)
tot_lines = sum(len(closure([E[i] for i in range(len(E)) if m >> i & 1])) for m in range(1 << len(E)))
print("sum of closure sizes over all graphs:", tot_lines)
