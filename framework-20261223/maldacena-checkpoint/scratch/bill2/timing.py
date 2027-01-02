import time, random
from xag import synth, tt_of
rng = random.Random(1)
for N, k in ((7, 6), (7, 7), (8, 7), (8, 8)):
    f = lambda r: int(r == (1 << N) - 1) if k == N - 1 else 0
    tt = tt_of(N, lambda r: int(r == (1 << N) - 1))
    t = time.time(); c = synth(N, tt, k); print(f"AND{N} with {k} gates:", "found" if c else "none", f"{time.time()-t:.1f}s")
