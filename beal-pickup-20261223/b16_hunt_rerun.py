"""Rerun undecided B searches (time limit reached) with a longer limit.  Usage: b16_hunt_rerun.py Kmax secs"""
import sys, json, time, glob
from b16_hunt_fixedA import solve_B, check
Kmax, secs = int(sys.argv[1]), int(sys.argv[2])
todo = []
for m in (34, 33, 30, 26):
    for f in glob.glob(f'b16_hunt_undecided_m{m}.jsonl'):
        for l in open(f):
            d = json.loads(l)
            if d['K'] <= Kmax: todo.append((m, d['K'], d['A']))
log = open('b16_hunt_rerun.out', 'a')
def say(s): print(s, flush=True); log.write(s + "\n"); log.flush()
say(f"rerun of {len(todo)} undecided searches with K <= {Kmax}, {secs}s each, window 12 beyond the span")
for m, K, A in todo:
    t0 = time.time(); st, B = solve_B(A, m, min(A) - 12, max(A) + 12, secs)
    say(f"m={m} K={K} A={A}: {st} ({time.time()-t0:.0f}s)")
    if B and check(A, B):
        say(f"FOUND m={m}: A={A} B={B}"); json.dump({"m": m, "A": A, "B": B}, open(f"b16_hunt_found_m{m}.json", "w"))
