"""The Obelisk algorithm, run literally (section 15).  The six steps, from the 18 December statement
(Grand150/src/28, lines 10706 to 10711):
  1. Specify what is admissible.  2. Specify what survives observation.  3. Find two possibilities
  that collide.  4. Determine whether they disagree on something required.  5. Derive the least
  additional distinction that separates them.  6. Repeat after composition.
Geometry: profiles are vectors over GF(2); the comparison B is alternating and symmetric (F2, F8);
composition is `other` (F4/F7) and the turn (F18).  Start: F2 read as witnessed, one performed
positive comparison, so two items u, v with B(u,v) = 1.  Requirement: erase nothing (F15,
invariant 5): every two admissible items with different meaning stay distinguishable; under
reading I (decision 2, invariants 13 and 14) also every two distinct items.
Observation (step 2): readings available in the frame are comparisons with admissible items (F3);
a record is a list of readings.  Step 5 searches the readings for the least addition; if no
comparison separates the pair, the frame has no such distinction and the pass says so.
Each pass is written as a native .obl program (pass_N.obl) and judged by ../rooted/obl_native.py."""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "rooted"))
import obl_native as O
OUT = os.path.dirname(os.path.abspath(__file__))

def B(x, y):                                   # profiles as (anchor-u bit, anchor-v bit); B(u,v) = 1
    return ((x[0] & y[1]) ^ (x[1] & y[0]))
def add(x, y): return (x[0] ^ y[0], x[1] ^ y[1])
U, Vv, Z = (1, 0), (0, 1), (0, 0)
NAME = {U: "u", Vv: "v", add(U, Vv): "other(u,v)", Z: "other(u,u)"}

def obl_program(n, items, record, pair, required, note):
    """items: list of (label, profile); record: list of (label, anchor profile)"""
    lines = [f"// Pass {n}. {note}", "model Pass {", "  port [u,v]", "  compare = [[0,1],[1,0]]", "}"]
    lines.append("case X = [" + ",".join(NAME[p] for _, p in items) + "]")
    for lab, a in record:
        lines.append(f"read r_{lab} = compare({NAME[a]},X)")
    lines.append("read which = [" + ",".join(str(i) for i in range(len(items))) + "]".replace("[", "["))
    return lines

def run():
    log = []
    # ---- Pass 1: steps 1 to 5 on the witnessed pair
    X = [("u", U), ("v", Vv)]                  # step 1: admissible
    R = []                                     # step 2: nothing observed yet
    def rec(p): return tuple(B(a, p) for _, a in R)
    passes = []
    for n in range(1, 6):
        # step 3: a colliding pair under the current record
        col = next(((x, y) for i, x in enumerate(X) for y in X[i+1:] if rec(x[1]) == rec(y[1])), None)
        if col is None:
            # step 6: repeat after composition: close under other and the turn
            newX = list(X)
            for _, p in X:
                for _, q in X:
                    for r in (add(p, q), add(q, p) if B(p, q) else q):
                        if r != Z and r not in [s for _, s in newX]:
                            newX.append((NAME[r], r))
            if len(newX) == len(X):
                log.append(f"pass {n}: no collision, and composition (other, turn) adds no new profile: "
                           f"fixed point with {len(X)} nonzero profiles and record {[l for l, _ in R]}")
                passes.append((n, list(X), list(R), None, "fixed point"))
                break
            log.append(f"pass {n}: no collision; step 6, composition adds {[l for l, _ in newX[len(X):]]}")
            X = newX
            continue
        (lx, px), (ly, py) = col
        # step 4: do they disagree on something required?  (different meaning: different profile)
        required = px != py
        # step 5: least additional distinction: one reading (a comparison with an admissible item)
        cands = [(l, a) for l, a in X if B(a, px) != B(a, py)]
        if not required:
            log.append(f"pass {n}: {lx} and {ly} collide but agree on everything required"); break
        lab, a = cands[0]
        R.append((lab, a))
        log.append(f"pass {n}: step 3 collision {lx} ~ {ly}; step 4 required (meanings differ); "
                   f"step 5 least addition: one reading, compare with {lab} "
                   f"(any separating reading is this one or its complement on the pair: Boundary.oneBit)")
        passes.append((n, list(X), list(R), (lx, ly), "separated"))
    return X, R, log, passes

X, R, log, passes = run()
for l in log: print(l)

# the resulting record and geometry
rows = {NAME[p]: tuple(B(a, p) for _, a in R) for p in [Z, U, Vv, add(U, Vv)]}
print("\nrecord over the four profiles (readings:", [l for l, _ in R], "):")
for k, v in rows.items(): print(f"  {k:12s} -> {v}")
print("  F5's four distinctions: neither (0,0), is, isn't, both: all four readings pairs distinct:",
      len(set(rows.values())) == 4)
perms = set()
for a in [U, Vv, add(U, Vv)]:
    perms.add(tuple(add(x, a) if B(a, x) else x for x in [U, Vv, add(U, Vv)]))
print("  the turns act on the three nonzero profiles as", len(perms), "distinct swaps, generating S3 = Sp(2,2) (F18)")

# native .obl check of the final pass: the record covers the identity of every profile
prog = """// The algorithm's fixed point from the witnessed pair: the record (compare with u, compare with v)
// separates the four profiles of the charge plane (F5).  Before the second reading, v and other(u,v) collide.
model Charge {
  port [u,v]
  compare = [[0,1],[1,0]]
}
neither = other(u,u)
both = other(u,v)
case X = [neither,u,v,both]
read r1 = compare(u,X)
read r2 = compare(v,X)
read which = [0,1,1,0]
read which2 = [0,0,1,1]
read id_a = [0,1,0,1]
read id_b = [0,0,1,1]
refute covers(r1,id_a)
prove covers([r1,r2],id_a)
prove covers([r1,r2],id_b)
case pair = [v,both]
read p1 = compare(u,pair)
read p2 = compare(v,pair)
read pwhich = [0,1]
refute covers(p1,pwhich)
prove covers([p1,p2],pwhich)
"""
open(os.path.join(OUT, "Charge.obl"), "w").write(prog)
print("\nnative .obl:", O.run(os.path.join(OUT, "Charge.obl")))

# ---- Pass 5 and on: reading I (decision 2).  Performances add trace items.  Requirement: erase
# nothing, now for items (invariant 13: equal behaviour cannot merge distinct participants).
print("\nreading I: performances add trace items (profile of the turned target, 14v)")
items = [("u", U, 0), ("v", Vv, 0), ("both", add(U, Vv), 0)]      # (label, profile, depth)
from math import ceil, log2
from collections import Counter
fired = set()          # each ordered positive pair (actor, target) is performed once (corrected Dec 31, section 38)
for rnd in range(1, 4):
    new = []
    for la, pa, da in items:
        for lb, pb, db in items:
            if B(pa, pb) and (la, lb) not in fired:               # every positive comparison not yet performed
                fired.add((la, lb))
                new.append((f"t{rnd}.{len(new)}", add(pb, pa), max(da, db) + 1))
    # step 3: each trace item collides with the existing items of its profile (same record)
    collide = all(any(n[1] == o[1] for o in items) for n in new)
    # step 5: comparisons read profiles only (F3, F8), so no comparison separates two items of one
    # profile; this is a theorem, shown natively for the first trace in Witness.obl below
    items += new
    classes = Counter(p for _, p, _ in items)
    # comparisons already separate the profile classes, so one added record can reuse its labels in
    # every class: the least width is set by the largest class (corrected Dec 31, section 38)
    least = ceil(log2(max(classes.values())))
    profiles = set(classes)
    print(f" round {rnd}: {len(new)} trace items, each colliding with an item of its profile: {collide}; "
          f"least record beyond comparisons that separates every "
          f"item: {least} bits (classes {sorted(classes.values())}); profiles stay in the charge plane: "
          f"{profiles <= {U, Vv, add(U, Vv)}}")

prog5 = """// Pass 5 (reading I).  The trace t of performing u against v has the profile of both.  No comparison
// separates t from both (step 5 finds none); one record bit (performed or not: the witness, F20) does.
model Witness {
  port [u,v]
  compare = [[0,1],[1,0]]
}
both = other(u,v)
t = turn(u,v)
case pair = [t,both]
read by_u = compare(u,pair)
read by_v = compare(v,pair)
read by_both = compare(both,pair)
read by_t = compare(t,pair)
read witness = [1,0]
read which = [0,1]
refute covers([by_u,by_v,by_both,by_t],which)
prove covers(witness,which)
prove covers([by_u,by_v,witness],which)
"""
open(os.path.join(OUT, "Witness.obl"), "w").write(prog5)
print("\nnative .obl:", O.run(os.path.join(OUT, "Witness.obl")))
