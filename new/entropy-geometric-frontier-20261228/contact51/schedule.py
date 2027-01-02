"""One identified 36-call renewal. Exact integer counts, no path probabilities.
Run in the directory containing wires.json. Only Python 3.10+ stdlib is used.
"""
import json
from itertools import combinations, product
from math import factorial, comb
from pathlib import Path

assert __debug__
gates = json.loads(Path("wires.json").read_text())["gates"]
assert len(gates) == 36
N = len(gates)
ALL = (1 << N) - 1
D = [sum(1 << x for x in g["deps"]) for g in gates]
assert D == [m << k for k in (0, 12, 24)
             for m in (0, 0, 0, 6, 8, 17, 0, 64, 128, 256, 0, 1536)]
pairs = [(x, y) for x, y in combinations(range(N), 2)
         if gates[x]["value"] == gates[y]["value"]]
assert pairs == [(0, 13), (1, 24), (2, 30), (6, 14), (12, 25), (18, 26)]
mate = [0]*N
for x, y in pairs:
    mate[x], mate[y] = 1 << y, 1 << x
parents = [sum(1 << j for j in range(N) if D[j] >> i & 1) for i in range(N)]
assert all(m.bit_count() <= 1 for m in parents)
# Tables by 12-call block. 143 dependency ideals per block, not 2**36.
def block(k):
    table = {}
    for b in range(4096):
        s = b << k
        enabled = blocked = live = 0
        for i in range(k, k+12):
            if s >> i & 1:
                if D[i] & ~s:
                    break
                if not parents[i] & s:
                    blocked |= mate[i]
                    live |= 1 << i
            elif not D[i] & ~s:
                enabled |= 1 << i
        else:
            table[b] = (enabled, blocked, live)
    assert len(table) == 143
    return table

A, B, C = map(block, (0, 12, 24))
def options(s):
    a, b, u = A[s & 4095]
    c, d, v = B[(s >> 12) & 4095]
    e, f, w = C[s >> 24]
    return (a | c | e) & ~(b | d | f), u | v | w

trap = sum(1 << i for i in (0, 12, 24))
ended = trap << 3
def doomed(s):
    return s & trap == trap and not s & ended

def tabulate():
    # Count safe prefix orders by forward induction. Independently confirm the
    # trap formula by one-step backwards induction on every reachable cut.
    layer = {0: 1}
    rows = []
    dead = []
    for k in range(N+1):
        nex = {}
        cuts = steps = exits = keeps = stops = weight = edges_to_bad = 0
        for s, count in layer.items():
            moves, _ = options(s)
            good = not doomed(s)
            cuts += good
            steps += moves.bit_count()
            if not moves and s != ALL:
                dead.append(s)
                stops += 1
                weight += count
            # A viable step iff the successor can finish. In particular there
            # must be at least one such step exactly at each viable nonfinal cut.
            # States 0,1,2 count x calls until the first u, then state 3.
            # This invariant is computed here only to audit a streaming guard.
            mode = 3 if s & ended else (s & trap).bit_count()
            children = 0
            while moves:
                bit = moves & -moves
                moves ^= bit
                t = s | bit
                nex[t] = nex.get(t, 0) + count
                if good:
                    veto = mode == 2 and bool(bit & trap)
                    assert veto == doomed(t)
                    bal = ((s & trap).bit_count() - (s & ended).bit_count()) % 6
                    assert veto == (bal == 2 and bool(bit & trap))
                    if not veto:
                        after = 3 if mode == 3 or bit & ended else mode + bool(bit & trap)
                        assert after == (3 if t & ended else (t & trap).bit_count())
                if not doomed(t):
                    children += 1
                elif good:
                    exits += 1
                    edges_to_bad += count
            assert good == bool(children or s == ALL)
            keeps += children
        rows.append(dict(k=k, cuts=len(layer), viable=cuts, steps=steps,
                         viable_steps=keeps, trap_entries=exits, deadlocks=stops,
                         prefixes=str(sum(layer.values())), trapped_prefixes=str(edges_to_bad),
                         deadlock_prefixes=str(weight)))
        layer = nex
    assert len(dead) == 8 and len(rows) == N+1
    return rows, sorted(dead)

def verify():
    rows, stuck = tabulate()
    sums = {key:sum(int(row[key]) for row in rows)
            for key in ("cuts", "viable", "steps", "viable_steps", "trap_entries", "deadlocks",
                        "trapped_prefixes", "deadlock_prefixes")}
    # Independent census of local-exclusion cuts by product of the three blocks.
    count = 0
    for _, a, u in A.values():
        for _, b, v in B.values():
            if (a | b) & (u | v):
                continue
            for _, c, w in C.values():
                count += not ((a | b | c) & (u | v | w))
    assert count == sums["cuts"]
    # Second independent check: the two-state ring transfer of Schedule.md.
    M = [[sum((11 - 2 * bool(live & 4)) for s, (_, _, live) in A.items()
              if s < 64 and (live & 1) == b and not (a and live & 2))
          for b in (0, 1)] for a in (0, 1)]
    assert M == [[73, 62], [53, 42]]
    assert count == sum(M[i][j]*M[j][k]*M[k][i] for i,j,k in product((0,1), repeat=3))
    assert count - sums["viable"] == 20**3 and sums["trap_entries"] == 3*20**3
    assert stuck == sorted(sum(b << k for k, b in zip((0, 12, 24), q)) for q in product((0x405, 0xfc5), repeat=3))
    dead = stuck[0]
    assert sums["deadlock_prefixes"] == sum(comb(3,h)*factorial(9+5*h)*23**h // factorial(7)**h for h in range(4))
    # Reconstruct the least choice in each of the two candidate sets.
    for target in (dead, ALL):
        s = 0
        while s != target:
            bit = (target ^ s) & -(target ^ s)
            assert options(s)[0] & bit
            s |= bit
        assert options(s)[0] == 0
    order = [0,13] + [i for i in range(N) if i not in (0,13)]
    s = 0
    for i in order:
        assert not D[i] & ~s
        s |= 1 << i
    assert not options(1)[0] & (1 << 13)
    total = factorial(36) // (72*144)**3
    safe = int(rows[-1]["prefixes"])
    assert 0 < safe < total
    assert (safe, sums["steps"], sums["viable_steps"]) == (
        1502833856124750597215124480, 11218545, 11156145)
    assert options((1 << 12) | (1 << 24))[0] & 1
    assert doomed(trap) and not doomed(1)
    assert sums["trapped_prefixes"] == 19687487784259110
    # Four pairwise distinguishable prefix states, using only proposals
    # simultaneously possible under local exclusion in both histories.
    examples = [[], [0], [0,12], [1,2,3]]
    for i,j in combinations(range(4), 2):
        u, v = [sum(1 << g for g in examples[k]) for k in (i,j)]
        for g in ([0,12,24][i if j == 3 else j:]):
            bit = 1 << g
            assert options(u)[0] & options(v)[0] & bit
            assert not doomed(u) and not doomed(v)
            u |= bit
            v |= bit
        assert doomed(u) != doomed(v)
    for key in ("trapped_prefixes", "deadlock_prefixes"):
        sums[key] = str(sums[key])
    data = dict(pairs=pairs, all_cuts=143**3, **sums,
                unrestricted=str(total), safe=str(safe), unsafe=str(total-safe),
                safe_order=list(range(N)), unsafe_order=order,
                stuck_order=[i for i in range(N) if dead >> i & 1],
                first_bad_choices=[0,12,24], by_completed=rows)
    print(json.dumps({k:v for k,v in data.items() if not isinstance(v, list)}))
    Path("schedule.json").write_text(json.dumps(data, separators=(",", ":")) + "\n")

if __name__ == "__main__":
    verify()
