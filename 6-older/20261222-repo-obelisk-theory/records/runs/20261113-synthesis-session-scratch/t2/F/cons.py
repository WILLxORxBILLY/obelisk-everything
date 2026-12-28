# Checker's script: conservation of the shared-out reply, row sums, per-unit-of-surface factors, under T,S,P,C.
import sys, random
sys.path.insert(0, '/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad/t2')
from trunk2 import weights
random.seed(1)
for n in (6, 12, 24):
    for rule in 'TSPC':
        P, a, om, M = weights(n, rule)
        N = len(P)
        reach = [sum(a[x]*M[x][k] for x in range(N)) for k in range(n)]
        rows = [sum(M[x]) for x in range(N)]
        lostfrac = 1 - sum(a[x]*rows[x] for x in range(N))/sum(a)
        worst = 0.0; worstbal = 0.0
        for t in range(5):
            e = [random.random() for _ in range(N)]; r = [random.random() for _ in range(n)]
            arr = [sum(M[x][k]*a[x]*e[x] for x in range(N))/om[k] for k in range(n)]
            back = [r[k]*arr[k]*om[k] for k in range(n)]            # what band k sends back, in units of what arrived
            s = [back[k]/reach[k] for k in range(n)]
            b = [sum(M[x][k]*s[k] for k in range(n)) for x in range(N)]
            heard = sum(a[x]*b[x] for x in range(N)); sent_back = sum(back)
            worst = max(worst, abs(heard-sent_back)/sent_back)
            sent = sum(a[x]*e[x] for x in range(N)); kept = sum((1-r[k])*arr[k]*om[k] for k in range(n))
            worstbal = max(worstbal, abs(sent - heard - kept)/sent)
        c = [reach[k]/om[k] for k in range(n)]
        print(f"n={n:2d} {rule}: heard vs sent back rel.err {worst:.1e}; sent - heard - kept (rel) {worstbal:.4f}; "
              f"place-weighted lost fraction {lostfrac:.4f}; row sums min {min(rows):.4f} max {max(rows):.4f}; "
              f"c_k band0 {c[0]:.3f} max {max(c):.3f} at {c.index(max(c))} min {min(c):.3f} at {c.index(min(c))}")
