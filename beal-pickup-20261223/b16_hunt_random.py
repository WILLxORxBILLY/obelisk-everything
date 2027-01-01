"""Section 42, random mode: short lists A = 7*A' drawn at random with A' in {0..K}, 0 and K present
(not enumerated), the same filters (class laws at 3, 2, 5 and the local sampler), then the B-only
search in [min A - e, max A + e].  Reason: the expected number of partners per short list grows
roughly like K^(m - 21), so for m around 33 sampling at large K beats exhausting small K (heuristic).
Usage: b16_hunt_random.py m K e secs N seed"""
import sys, time, json, random
from b16_local3c import splits as split3
from b16_open_local import Sys, certify, hole_options, digits5
from b16_hunt_fixedA import solve_B, check

m, K, e, secs, N, seed = map(int, sys.argv[1:7])
SPL3d = {}
for aa, b in split3(m, 7): SPL3d.setdefault(aa, []).append(b)
def comps(n, k):
    if k == 1: yield (n,); return
    for i in range(n + 1):
        for rest in comps(n - i, k - 1): yield (i,) + rest
B5 = {}
for b in comps(m, 5): B5.setdefault(digits5([7 * x for x in b]), []).append(b)
def classes(A, p): return tuple(sum(1 for a in A if a % p == r) for r in range(p))
def allowed_b(A, p):
    a = classes(A, p)
    if p == 3: return SPL3d.get(a, [])
    if p == 2: return [(be, m - be) for be in range(m + 1) if (m * a[0] - 7 * be) % 64 == 0] if 1 <= a[0] <= 6 else []
    return B5.get(digits5([m * x for x in a]), [])
def local_ok(A, p, budget, rng):
    S = Sys(m, A); structs = [(b, hs) for b in allowed_b(A, p) for hs in hole_options(b)[:2]]
    if not structs: return False
    R = p ** 10
    for t in range(budget):
        b, hs = structs[t % len(structs)]
        if certify(S, [p * rng.randrange(R) + c for c in range(p) for _ in range(b[c] - hs[c])], p): return True
    return False
rng = random.Random(seed); log = open(f"b16_hunt_random_m{m}_K{K}_s{seed}.out", "w")
def say(s): print(s, flush=True); log.write(s + "\n"); log.flush()
t0 = time.time(); tried = passed = 0; tally = {}; seen = set()
while passed < N:
    u = tuple(sorted([0, K] + [rng.randint(0, K) for _ in range(5)]))
    u = min(u, tuple(sorted(K - x for x in u)))
    if u in seen: continue
    seen.add(u); tried += 1
    A = [7 * x for x in u]
    if not all(allowed_b(A, p) for p in (2, 3, 5)): continue
    if not all(local_ok(A, p, 3000, rng) for p in (3, 2, 5)): continue
    passed += 1
    st, B = solve_B(A, m, min(A) - e, max(A) + e, secs)
    tally[st] = tally.get(st, 0) + 1
    if B and check(A, B):
        say(f"FOUND m={m}: A={A} B={B}")
        json.dump({"m": m, "A": A, "B": B}, open(f"b16_hunt_found_m{m}.json", "w")); break
    if st not in ("Infeasible",):
        with open(f"b16_hunt_undecided_m{m}.jsonl", "a") as fu: fu.write(json.dumps({"K": K, "A": A, "status": st}) + "\n")
    if passed % 10 == 0: say(f"  m={m} K={K}: {passed} short lists searched ({tried} drawn), outcomes {tally} ({time.time()-t0:.0f}s)")
say(f"m={m} K={K} random: {tried} drawn, {passed} passed the filters and were searched; outcomes {tally}; {'FOUND' if 'found' in tally else 'none'} ({time.time()-t0:.0f}s)")
