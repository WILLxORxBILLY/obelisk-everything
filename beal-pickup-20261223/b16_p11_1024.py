"""Section 21e: the parity splits at p = 11, m = 1024 that survive K = 5, rerun at higher precision."""
import sys
from b16_local2c import test_split
K, secs = int(sys.argv[1]), int(sys.argv[2])
surv = [(0, 1024), (1, 0), (2, 1024), (3, 0), (3, 1024), (4, 1024), (5, 0), (6, 1024), (7, 0), (8, 0), (8, 1024), (9, 0), (10, 1024), (11, 0)]
for kA, kB in surv:
    st, P = test_split(1024, kA, kB, K, secs, 11)
    print(f"split (odd in A {kA}, odd in B {kB}) at K={K}: {st}", flush=True)
