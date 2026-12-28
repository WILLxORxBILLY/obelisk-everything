"""Section 20 scan, parallel and resumable: (length, short list) cases searched four at a time, one
solver thread each, every result appended to a log as it finishes.  A restart skips logged cases.
Short lists: 7*u, largest u = K in KMIN..KMAX, passing the root-of-unity filters at that length.
Usage: b16_pool.py KMIN KMAX secs log.jsonl m1,m2,..."""
import sys, json, itertools, math, os
from multiprocessing import Pool
from b16_filters import passes

def shapes(K):
    s = set()
    for u in itertools.combinations_with_replacement(range(K + 1), 7):
        if u[0] != 0 or u[-1] != K or len(set(u)) < 4 or math.gcd(*u) != 1: continue
        s.add(min(u, tuple(sorted(K - x for x in u))))
    return sorted(s)

def work(args):
    m, A, secs = args
    from b16_lattice_general import solve, check
    st, B = solve(A, m, secs, workers=1)
    if B: assert len(B) == m and check(A, B)
    return {"m": m, "A": A, "status": "found" if B else st, "B": B}

if __name__ == "__main__":
    KMIN, KMAX, secs = map(int, sys.argv[1:4]); log = sys.argv[4]; MS = [int(t) for t in sys.argv[5].split(",")]
    done = set()
    if os.path.exists(log):
        for line in open(log):
            r = json.loads(line); done.add((r["m"], tuple(r["A"])))
    todo = [(m, [7 * x for x in u], secs) for m in MS for K in range(KMIN, KMAX + 1) for u in shapes(K)
            if passes([7 * x for x in u], m) and (m, tuple(7 * x for x in u)) not in done]
    print(f"{len(todo)} cases to do ({len(done)} already logged)", flush=True)
    with Pool(4) as pool, open(log, "a") as f:
        for r in pool.imap(work, todo):
            f.write(json.dumps(r) + "\n"); f.flush()
            if r["status"] == "found": print(f"FOUND m={r['m']} ({r['m'] % 7} mod 7) A={r['A']}", flush=True)
