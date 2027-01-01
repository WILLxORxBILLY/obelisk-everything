"""Section 42 pipeline: short lists A = 7*A', A' in {0..K} with 0 and K present (up to reflection);
filters: (1) class laws at 3 (cube root), 2 (parity, mod 64) and 5 (fifth root) admit some class
counts for B; (2) the local sampler of sections 40-41 finds exact 2-, 3- and 5-adic solutions within a
budget; (3) B-only HiGHS search in [min A - e, max A + e].  Usage: m K e secs_per_A [budget]"""
import sys, time, json, random, itertools
from b16_local3c import splits as split3
from b16_open_local import Sys, certify, hole_options, digits5
from b16_hunt_fixedA import solve_B, check

def classes(A, p): return tuple(sum(1 for a in A if a % p == r) for r in range(p))
def allowed_b(A, m, p):
    a = classes(A, p)
    if p == 3: return SPL3d.get(a, [])
    if p == 2: return [(be, m - be) for be in range(m + 1) if (m * a[0] - 7 * be) % 64 == 0] if 1 <= a[0] <= 6 else []
    if p == 5:
        return B5.get(digits5([m * x for x in a]), [])
def local_ok(A, m, p, budget, rng):
    S = Sys(m, A)
    structs = [(b, hs) for b in allowed_b(A, m, p) for hs in hole_options(b)[:2]]
    if not structs: return False
    R = p ** 10
    for t in range(budget):
        b, hs = structs[t % len(structs)]
        Bf = [p * rng.randrange(R) + c for c in range(p) for _ in range(b[c] - hs[c])]
        if certify(S, Bf, p): return True
    return False

if __name__ == "__main__":
    m, K, e, secs = map(int, sys.argv[1:5]); budget = int(sys.argv[5]) if len(sys.argv) > 5 else 3000
    start = int(sys.argv[6]) if len(sys.argv) > 6 else 0   # skip short lists already searched (the order is deterministic)
    SPL3 = split3(m, 7)
    def comps(n, k):
        if k == 1: yield (n,); return
        for i in range(n + 1):
            for rest in comps(n - i, k - 1): yield (i,) + rest
    B5 = {}
    for b in comps(m, 5): B5.setdefault(digits5([7 * x for x in b]), []).append(b)
    SPL3d = {}
    for aa, b in SPL3: SPL3d.setdefault(aa, []).append(b)
    seen = set(); cands = []
    for mid in itertools.combinations_with_replacement(range(K + 1), 5):
        u = (0,) + mid + (K,)
        r = tuple(sorted(K - x for x in u))
        key = min(u, r)
        if key in seen: continue
        seen.add(key); cands.append(key)
    log = open(f"b16_hunt_m{m}_K{K}.out" if start == 0 else f"b16_hunt_m{m}_K{K}_from{start}.out", "w")
    def say(s): print(s, flush=True); log.write(s + "\n"); log.flush()
    t0 = time.time()
    c1 = [u for u in cands if all(allowed_b([7 * x for x in u], m, p) for p in (2, 3, 5))]
    say(f"m={m} K={K}: {len(cands)} short lists; {len(c1)} pass the class laws at 2, 3, 5 ({time.time()-t0:.0f}s)")
    rng = random.Random(m * 100 + K); c2 = []
    for u in c1:
        A = [7 * x for x in u]
        if all(local_ok(A, m, p, budget, rng) for p in (3, 2, 5)): c2.append(u)
    say(f"m={m} K={K}: {len(c2)} pass the local sampler at 3, 2, 5 (budget {budget}) ({time.time()-t0:.0f}s)")
    found = []; tally = {}
    for i, u in enumerate(c2):
        if i < start: continue
        A = [7 * x for x in u]
        st, B = solve_B(A, m, min(A) - e, max(A) + e, secs)
        tally[st] = tally.get(st, 0) + 1
        if st not in ("found", "Infeasible"):
            with open(f"b16_hunt_undecided_m{m}.jsonl", "a") as fu: fu.write(json.dumps({"K": K, "A": A, "status": st}) + "\n")
        if B and check(A, B):
            say(f"FOUND m={m}: A={A} B={B}"); found.append((A, B))
            json.dump({"m": m, "A": A, "B": B}, open(f"b16_hunt_found_m{m}.json", "w"))
            break
        if (i + 1) % 20 == 0: say(f"  {i+1}/{len(c2)} searched, none yet ({time.time()-t0:.0f}s)")
    say(f"m={m} K={K}: B searched for short lists {start + 1} to {len(c2) if not found else i + 1} of {len(c2)}, window e={e}, {secs}s each: {'FOUND' if found else 'none'}; outcomes {tally} ({time.time()-t0:.0f}s)")
