#!/usr/bin/env python3
"""Step 272 (Maldacena session, Jan 1, 2027). The framework session's symmetry law of selection (closure/symmetry/SYMMETRY-LAW.md),
tested against hard problem 2: one source, one set of continuations, one bill.
A. The runtime, rebuilt here from the midnight premises P1 to P5 (no code shared with closure/): do the 768 maps keep the
   rules, and is a law that singles out nothing unique wherever it exists, over all 6,561 states?
B. The register (hard problem 2's own source and acts), one act at a time: how many acts does every symmetry of the state keep?
C. The register's round ends: which single acts, and which sets, does every symmetry keep?
D. The bill: do laws that single out nothing agree on what is spent before a reading first exists?
Symmetries of the register (declared, as the law declares its S): the relabelings of the start that keep every comparison,
with and without the reversal of every word; an act is the word it makes. Prints OK lines; exits 1 on any failure."""
import itertools, json, os, sys
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
DUMP = {}
# ---------------- A. the runtime ----------------
X = range(16); ask = lambda q, f: (f >> q) & 1
sup = lambda prof: frozenset(f for f in X if all(p is None or ask(q, f) == p for q, p in enumerate(prof)))
SUP = sorted({sup(p) for p in itertools.product([None, 0, 1], repeat=4)}, key=sorted)
check(len(SUP) == 81, "81 supports")
def forced(U, q):
    v = {ask(q, f) for f in U}; return v.pop() if len(v) == 1 else None
def sends(A, B):     # P4, P5: the sender forces q to v, the receiver accepts v; productive: the receiver did not force q already
    out = []
    for d, S, R in (("AB", A, B), ("BA", B, A)):
        for q in range(4):
            v = forced(S, q)
            if v is not None and any(ask(q, f) == v for f in R) and forced(R, q) != v: out.append((d, q, v))
    return out
MAPS = []
for p in itertools.permutations(range(4)):
    for msk in range(16):
        for r in (0, 1): MAPS.append((p, msk, r, [sum(((f >> i) & 1) << p[i] for i in range(4)) ^ msk for f in X]))
def st(g, s):
    A, B = frozenset(g[3][f] for f in s[0]), frozenset(g[3][f] for f in s[1]); return (B, A) if g[2] else (A, B)
def sd(g, x):
    d, q, v = x; return ({"AB": "BA", "BA": "AB"}[d] if g[2] else d, g[0][q], v ^ ((g[1] >> g[0][q]) & 1))
GENS = [g for g in MAPS if (g[0], g[1], g[2]) in {((1, 0, 2, 3), 0, 0), ((1, 2, 3, 0), 0, 0), ((0, 1, 2, 3), 1, 0), ((0, 1, 2, 3), 0, 1)}]
broken = sum(1 for A in SUP for B in SUP for g in GENS if {sd(g, x) for x in sends(A, B)} != set(sends(*st(g, (A, B)))))
rep = lambda g: tuple(g[3]) + (g[2],)
comp = lambda a, b: tuple(a[b[f]] for f in range(16)) + (a[16] ^ b[16],)
grp = {tuple(range(16)) + (0,)}; fr = list(grp)
while fr:
    fr = [c for c in {comp(rep(g), e) for e in fr for g in GENS} if c not in grp]; grp |= set(fr)
check(broken == 0 and len(grp) == 768 and {rep(g) for g in MAPS} == grp, "the 768 maps are the group the rule-keeping generators make")
cnt = {"agree": [0, 0, 0], "disagree": [0, 0, 0]}
for A in SUP:
    for B in SUP:
        s = (A, B); pr = sends(A, B)
        if not pr: continue
        H = [g for g in MAPS if st(g, s) == s]
        kept = [x for x in pr if all(sd(g, x) == x for g in H)]
        cnt["agree" if A & B else "disagree"][min(len(kept), 2)] += 1
check(cnt["agree"] == [1184, 1136, 0], "agreeing states: the law's counts"); check(cnt["disagree"][2] == 0, "disagreeing states: never two kept")
DUMP["A"] = cnt
print(f"OK A: the runtime rebuilt from P1 to P5. The 768 maps keep every rule (generators checked on all 6,561 pairs; they make"
      f" exactly the 768). States with a productive send, by kept sends [none, one, two or more]: agreeing {cnt['agree']} (the law's"
      f" 1,184 and 1,136), disagreeing {cnt['disagree']}. So in the runtime a law that singles out nothing is unique wherever it"
      " exists, over all 6,561 states, not only the agreeing ones")
# ---------------- the register ----------------
def Bform(m):
    lo = int("01" * m, 2)
    return lambda u, v: bin(u & (((v & lo) << 1) | ((v >> 1) & lo))).count("1") & 1
def mean(w): return w if isinstance(w, int) else mean(w[0]) ^ mean(w[1])
def relabel(w, pi): return pi[w] if isinstance(w, int) else (relabel(w[0], pi), relabel(w[1], pi))
def rev(w): return w if isinstance(w, int) else (rev(w[1]), rev(w[0]))
def gw(g, w):
    x = relabel(w, g[0]); return rev(x) if g[1] else x
def symmetries(m, start, with_rev):
    B = Bform(m)
    auts = [dict(zip(start, p)) for p in itertools.permutations(start)
            if all(B(a, b) == B(p[i], p[j]) for i, a in enumerate(start) for j, b in enumerate(start))]
    return B, [(pi, r) for pi in auts for r in ((0, 1) if with_rev else (0,))]
def ready(s, B): return [(u, v) for u in s for v in s if B(mean(u), mean(v)) and (u, v) not in s]
def stab(s, G): return [g for g in G if frozenset(gw(g, w) for w in s) == s]
def kept_acts(s, G, B):
    H = stab(s, G); return [a for a in ready(s, B) if all(gw(g, a) == a for g in H)], H
def orbits(acts, H):
    seen, out = set(), []
    for a in acts:
        if a in seen: continue
        o = frozenset(gw(g, a) for g in H); seen |= o; out.append(o)
    return out
WORLDS = [("bare frame (x, y)", 1, [1, 2], 5), ("two pairs alone", 2, [1, 2, 4, 8], 3),
          ("two pairs and one link", 2, [1, 2, 4, 8, 5], 3), ("three pairs and two links", 3, [1, 2, 4, 8, 16, 32, 5, 20], 2)]
# ---------------- B. one act at a time ----------------
linesB = []; DUMP["B"] = {}
for name, m, start, K in WORLDS:
    for wr in (True, False):
        B, G = symmetries(m, start, wr)
        key = lambda s: min(tuple(sorted(map(repr, (gw(g, w) for w in s)))) for g in G)
        layer = {key(frozenset(start)): frozenset(start)}; seen = set(layer); tally = []; trivial = 0; last = 0
        for k in range(K + 1):
            c = [0, 0, 0]; nxt = {}
            for s in layer.values():
                kept, H = kept_acts(s, G, B)
                c[min(len(kept), 2)] += 1
                if k == K: last += 1; trivial += len(H) == 1
                if k < K:
                    for a in ready(s, B):
                        t = s | {a}; kt = key(t)
                        if kt not in seen: seen.add(kt); nxt[kt] = t
            tally.append(c); layer = nxt
        DUMP["B"][f"{name}|{'rev' if wr else 'norev'}"] = tally
        if wr:
            check(any(c[2] for c in tally[:3]), f"{name}: two or more kept acts within two acts")
            linesB.append(f"{name} ({len(G)} symmetries): " + ", ".join(f"{k} acts {c}" for k, c in enumerate(tally))
                          + f"; at {K} acts {trivial} of {last} states are kept by no symmetry but the identity")
        else:
            check(all(c[1] == 0 for c in tally), f"{name}, no reversal: never exactly one kept act")
bare_B, bare_G = symmetries(1, [1, 2], True)
s1 = frozenset([1, 2, (1, 2)]); k1, _ = kept_acts(s1, bare_G, bare_B)
check(k1 == [(2, 1)], "bare frame: after [x, y] the only kept act is its twin (the law's part 9)")
lB, lG = symmetries(2, [1, 2, 4, 8, 5], True); sl = frozenset([1, 2, 4, 8, 5, (1, 2)]); kl, Hl = kept_acts(sl, lG, lB)
check(len(Hl) == 1 and len(kl) == len(ready(sl, lB)) == 13, "linked world after [1, 2]: no symmetry but the identity; all 13 ready acts kept")
DUMP["linked_after_12"] = {"ready": len(kl), "stab": len(Hl)}
print("OK B: the register, one act at a time, states up to the symmetry, by kept acts [none, one, two or more]. " + "; ".join(linesB)
      + ". Bare frame: after [x, y] the only kept act is its twin (the law's part 9). Two pairs and one link: after [1, 2] no symmetry"
      " but the identity keeps the state, so all 13 ready acts are kept, and laws that single out nothing may pick any of them."
      " Without the reversal there is never exactly one kept act. So the runtime's uniqueness does not carry to the register")
# ---------------- C. round ends ----------------
def rounds(B, start, R):
    s = frozenset(start); out = [s]
    for _ in range(R): s = s | frozenset(ready(s, B)); out.append(s)
    return out
linesC = []; DUMP["C"] = {}
for name, m, start, _ in WORLDS:
    B, G = symmetries(m, start, True); B0, G0 = symmetries(m, start, False); row = []
    for d, s in enumerate(rounds(B, start, 2)):
        kept, H = kept_acts(s, G, B); kept0, _ = kept_acts(s, G0, B0); orb = orbits(ready(s, B), H)
        check(len(H) == len(G), f"{name}: round end {d} kept by every symmetry"); check(not kept, f"{name}: round end {d}: no act kept")
        row.append([d, len(s), len(ready(s, B)), len(orb), len(kept0)])
    DUMP["C"][name] = row
    linesC.append(f"{name}: " + ", ".join(f"round end {d}: {n} things, {r} ready acts in {o} orbits ({k0} kept without the reversal)" for d, n, r, o, k0 in row))
print("OK C: every round end is kept by every symmetry, and with the reversal no single act is kept there: a law that singles out"
      " nothing and makes one act cannot start a round. It may make any union of orbits at once (the law's part 3); the register"
      " never refuses a set of acts, so every such step works. " + "; ".join(linesC))
# ---------------- D. the bill ----------------
def run(law, m, start, steps):
    B, G = symmetries(m, start, True); s = frozenset(start); spent = 0; first = {mean(w): 0 for w in start}
    for _ in range(steps):
        rd = ready(s, B)
        if not rd: break
        orb = orbits(rd, stab(s, G))
        others = lambda w: sum(1 for x in s if B(mean(w), mean(x)))        # read from comparisons only, so it keeps every symmetry
        score = {o: min(others(next(iter(o))[0]), others(next(iter(o))[1])) for o in orb}
        lo, hi = min(score.values()), max(score.values())
        pick = {"all of it": orb, "fewest others first": [o for o in orb if score[o] == lo], "most others first": [o for o in orb if score[o] == hi]}[law]
        step = frozenset().union(*pick); spent += len(step); s = s | step
        for w in step: first.setdefault(mean(w), spent)
    first["spent"] = spent
    return first
D = {law: run(law, 2, [1, 2, 4, 8, 5], 3) for law in ("all of it", "fewest others first", "most others first")}
check(D["fewest others first"][3] == 4 and D["all of it"][3] == 8 and 3 not in D["most others first"], "the meaning 3: after 4 acts, 8, or not in three steps")
B, G = symmetries(2, [1, 2, 4, 8, 5], True); orb0 = orbits(ready(frozenset([1, 2, 4, 8, 5]), B), G)
check(sorted(len(o) for o in orb0) == [4, 4], "the linked start: two orbits of four acts")
o12 = next(o for o in orb0 if (1, 2) in o); o25 = next(o for o in orb0 if (2, 5) in o)
check({mean(a) for a in o12} == {3, 12} and {mean(a) for a in o25} == {7, 13}, "what each orbit makes")
diff = sorted(mn for mn in range(1, 16) if len({D[l].get(mn) for l in D}) > 1)
check(len(diff) >= 2, "the three laws part on several meanings")
DUMP["D"] = {law: sorted((k, v2) for k, v2 in v.items() if k != "spent") for law, v in D.items()}
print("OK D: on the start that links its pairs, the ready acts are two orbits of four: {[1, 2], [2, 1], [4, 8], [8, 4]} makes 3 and 12,"
      " {[2, 5], [5, 2], [8, 5], [5, 8]} makes 7 and 13. A law that singles out nothing may make either orbit first, or both. Three such laws, run three steps (all of it; first the orbits whose acts join a thing with the fewest others present; first those"
      f" with the most; the last two read comparisons only), spend differently before the first thing of meaning {', '.join(map(str, diff))}. The meaning 3 first exists after"
      f" {D['fewest others first'][3]} acts, after {D['all of it'][3]}, or not within three steps ({D['most others first']['spent']} acts spent). So a law that singles out nothing fixes"
      " neither one continuation nor one bill in the register")
# ---------------- E. the narrow reading: each pair alone, from the present ----------------
B, G = symmetries(2, [1, 2, 4, 8, 5], True)
def pair_law_step(s, decide): return frozenset(a for a in ready(s, B) if decide(a))
leaves_only = lambda a: isinstance(a[0], int) and isinstance(a[1], int)       # reads the pair's own content; keeps every symmetry
s = frozenset([1, 2, 4, 8, 5]); n_steps = 0
while True:
    st_ = pair_law_step(s, leaves_only)
    if not st_: break
    s |= st_; n_steps += 1
check(n_steps == 1 and len(ready(s, B)) > 0, "a pair-local law that singles out nothing and is not all of it: it stops with acts left")
print("OK E: a law that decides each pair alone, from the present, and singles out nothing, need not be all of it: 'act on two start"
      f" things only' keeps every symmetry, acts once ({len(s) - 5} acts), and stops with {len(ready(s, B))} acts left. A decision that reads"
      " only the pair and the present does not change with time, so a pair acts at its first chance or never; if every permitted act"
      " is to happen (it goes on), each acts at its first chance: all of it, in rounds")
if os.environ.get("NONAMES_DUMP"): json.dump(DUMP, open(os.environ["NONAMES_DUMP"], "w"), sort_keys=True)
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)
