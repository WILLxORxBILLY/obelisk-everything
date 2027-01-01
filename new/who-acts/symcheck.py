# reconcile the framework's symmetry-law counts with round 57 (own code)
import sys, io, contextlib; sys.argv = ['x']
with contextlib.redirect_stdout(io.StringIO()):
    exec(open('mirror.py').read().split('# whole runs to the forced end')[0].split('res = {}')[0])
def grp(masks):
    G = []
    for pi in permutations(Q):
        for mask in masks:
            G.append((pi, [sum(((f >> q) & 1) << pi[q] for q in Q) ^ mask for f in range(16)]))
    return G
def stab(G, a, b, roles):
    S = [(0,) + g for g in G if act(g, a) == a and act(g, b) == b]
    if roles: S += [(1,) + g for g in G if act(g, a) == b and act(g, b) == a]
    return S
def mvs(g, s): return ((1 - s[0]) if g[0] else s[0], g[1][s[1]])
pop = [(a, b) for a, b in AG if prod_sends(a, b)]
inc = [(a, b) for a, b in pop if (K(a) - K(b)) and (K(b) - K(a))]
for name, masks, roles in (('96: 24 input perms x global flip x roles (theirs)', (0, 15), True), ('768: 24 perms x all 16 translations x roles', range(16), True), ('384 sides named (round 57)', range(16), False), ('48 sides named, global flip', (0, 15), False)):
    G = grp(masks); out = []
    for P_ in (pop, inc):
        c = [0, 0, 0]
        for a, b in P_:
            S = stab(G, a, b, roles); kept = [s for s in prod_sends(a, b) if all(mvs(g, s) == s for g in S)]
            c[0 if len(kept) == 1 else (1 if len(kept) > 1 else 2)] += 1
        out.append(c)
    print(f'{name:52s} | all {len(pop)} states with a productive send: forced {out[0][0]}, several kept {out[0][1]}, none {out[0][2]} | incomparable {len(inc)}: {out[1]}')
