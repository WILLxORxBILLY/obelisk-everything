"""Independent replay of Common_10's reads from replay.json, by F2 formulas and the reordering sign, no charge-word algebra.
Also counts, for piece A without the kept start, whether the sign difference is a change of names by some t in the span of
the four parents (step 286 needs a nondegenerate ambient; where the span is degenerate a t outside it is needed)."""
import json, itertools
D = json.load(open('replay.json')); R = D['reads']; names = D['cases']; bad = 0; inspan = outspan = 0
pairs = {'abc': 'cba', 'acb': 'bca', 'bac': 'cab'}
for i, nm in enumerate(names):
    if nm[0] == 'a':
        held = int(nm[1]); c = list(map(int, nm[2:8])); run = nm.split('_')[1]
        Bm = {}
        for (a, b), v in zip([(0, 1), (0, 2), (0, 3), (1, 2), (2, 3), (1, 3)], c): Bm[a, b] = Bm[b, a] = v
        def go(r):
            T = {0}; ok = 1; ks = []
            for l in r:
                k = ' abc'.index(l); cr = sum(Bm.get((m, k), 0) for m in T) % 2; ks.append(cr)
                if cr: T = T ^ {k}
                else: ok = 0
            return T, ok, ks
        (T1, o1, k1), (T2, o2, k2) = go(run), go(pairs[run])
        same = int(o1 and o2 and T1 == T2); lam = int(same and (c[3] + c[4] + c[5]) % 2)
        seen = held * lam
        got = (same, lam, seen, tuple(k1 + k2)); want = (R['same'][i], R['lam'][i], R['seen'][i], tuple(R[f'k{j}'][i] for j in range(1, 7)))
        if not held and lam:
            # a change of names: t with B(t,a)=B(t,b)=B(t,c)=0 and B(t,x)=1, t in the span of x, a, b, c
            ok = any(all(sum(t[m] * Bm.get((m, j), 0) for m in range(4)) % 2 == (1 if j == 0 else 0) for j in range(4))
                     for t in itertools.product((0, 1), repeat=4))
            inspan += ok; outspan += not ok
    else:
        caT = int(nm[1]); tag = nm[2:]
        third = int(tag != 'n'); dep = int(tag == 'd'); cac = 1 if dep and caT else (0 if dep else (int(tag[0]) if third else 0))
        seen = third * caT * cac
        got = (seen, third, dep, caT); want = (R['seen'][i], R['third'][i], R['dep'][i], R['kw'][i])
    if got != want: bad += 1; print('MISMATCH', nm, got, want)
print('cases', len(names), 'mismatches', bad)
print('piece A, no kept start, opposite signs:', inspan, 'a change of names inside the span;', outspan, 'need a t outside the span (degenerate span)')
