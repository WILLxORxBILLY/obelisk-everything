import sys
from fractions import Fraction as F
from pathlib import Path
W = str(Path(__file__).resolve().parents[4])
sys.path.insert(0, W+"/arena")
import hosts as H, evaluate as EV
mm, mv, rank = EV.mm, EV.mv, EV.rank
def lump(n):
    c, t = H.Cone3D(n), H.WeightedTable(n)
    ci = {s: a for a, s in enumerate(c.sites)}; ti = {s: a for a, s in enumerate(t.sites)}
    key = lambda s: (max(s[1], s[2]), min(s[1], s[2]))
    S = [[F(0)]*len(ci) for _ in ti]; E = [[F(0)]*len(ti) for _ in ci]
    for s in c.sites:
        S[ti[key(s)]][ci[s]] = F(1); E[ci[s]][ti[key(s)]] = c.vol[s]/(c.vol[s]+c.vol[c.partner[s]])
    return c, t, S, E
for n in (4, 8):
    c, t, S, E = lump(n)
    Lt = EV.generator(t); Qc, Qt = EV.pooled(c), EV.pooled(t)
    print(f"--- n={n}")
    for g in (F(0), F(1), F(4), F(1000)):
        Lc = EV.generator(c, g)
        LE, ELt = mm(Lc, E), mm(E, Lt)
        bad = sum(1 for a in range(len(LE)) for b in range(len(LE[0])) if LE[a][b] != ELt[a][b])
        # is image(E) invariant?  rank([E | LcE]) == rank(E)
        Et = [list(r) for r in zip(*E)]; LEt = [list(r) for r in zip(*LE)]
        inv = rank(Et + LEt) == rank(Et)
        print(f"g={g}: S Lc E == Lt: {mm(S, LE) == Lt};  Lc E == E Lt: {LE == ELt} ({bad} entries differ);  image(E) invariant under Lc: {inv}  (rank E={rank(Et)}, rank[E,LcE]={rank(Et+LEt)})")
    # consequence: start the cone AT equal partner density from the table preparation, compare readings exactly
    dt = [a-b for a, b in zip(EV.prepare(t, EV.PREP_I), EV.prepare(t, EV.PREP_II))]
    for g in (F(0), F(1), F(4), F(1000)):
        Lc = EV.generator(c, g)
        vc, vt = mv(E, dt), dt[:]
        for k in range(6):
            qc, qt = mv(Qc, vc), mv(Qt, vt)
            if qc != qt:
                print(f"   g={g}: cone started at equal partner density vs table: derivative {k} of the reading differs: cone {[str(x) for x in qc]} table {[str(x) for x in qt]}"); break
            vc, vt = mv(Lc, vc), mv(Lt, vt)
        else: print(f"   g={g}: equal through order 5")
    # the cone preparation used in the arena is NOT at equal partner density
    pc = EV.prepare(c, EV.PREP_I)
    print("   arena cone preparation I in image(E) (E S p == p)?", mv(E, mv(S, pc)) == pc, "; interior amount:", sum(x for x, s in zip(pc, c.sites) if s[0]=="I"))
    # Q L1 = 0 identity (partner exchange never changes the reading) -> g enters only through L0 L1 cross terms
    L0 = EV.generator(c, F(0)); L1 = [[a-b for a, b in zip(r1, r0)] for r1, r0 in zip(EV.generator(c, F(1)), L0)]
    print("   Q L1 == 0 on Cone3D:", not any(any(r) for r in mm(Qc, L1)))
    fm = H.FlatMeridian(n); Qf = EV.pooled(fm); F0 = EV.generator(fm, F(0)); F1 = [[a-b for a, b in zip(r1, r0)] for r1, r0 in zip(EV.generator(fm, F(1)), F0)]
    print("   FlatMeridian: Q L1 == 0:", not any(any(r) for r in mm(Qf, F1)), "; rank[Q;QL0]==rank Q:", rank(Qf + mm(Qf, F0)) == rank(Qf))
    # linearity check that generator(g) = L0 + g L1
    g = F(7, 3); print("   generator(g)==L0+g L1:", EV.generator(c, g) == [[a+g*b for a, b in zip(r0, r1)] for r0, r1 in zip(L0, L1)])
    # cone separates for every g: Q L(g)^2 d = Q L0^2 d + g Q L0 L1 d
    d = [a-b for a, b in zip(EV.prepare(c, EV.PREP_I), EV.prepare(c, EV.PREP_II))]
    print("   Q L0 d:", [str(x) for x in mv(Qc, mv(L0, d))], " Q L0^2 d:", [str(x) for x in mv(Qc, mv(L0, mv(L0, d)))], " Q L0 L1 d:", [str(x) for x in mv(Qc, mv(L0, mv(L1, d)))])
