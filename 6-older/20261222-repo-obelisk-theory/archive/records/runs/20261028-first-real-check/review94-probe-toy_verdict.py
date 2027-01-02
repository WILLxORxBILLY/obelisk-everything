"""tracker #94 review probe (starscream): rebuild predictions94 S4's toy model on made-up counts only.
M ~ round(Normal(mu, 5)) clipped to 0..60; against share p ~ Normal(0.62, 0.1) clipped to 0..1; V either
Binomial(M, p) or round(M p). The frozen verdict at W = 60: NO COUNT if M < 8; AGAINST if V >= M/2 and
P(X >= V; 60, 0.1) <= 0.01; WITH if C/M >= 0.75 and P(X >= C; M, 0.5) <= 0.05; else UNDECIDED."""
import random, math
def sf(k, n, p): return sum(math.comb(n, i) * p**i * (1-p)**(n-i) for i in range(k, n+1))
def verdict(M, V, W=60):
    C = M - V
    if M < 8: return 'NO COUNT'
    if V >= M/2 and sf(V, W, 0.1) <= 0.01: return 'AGAINST'
    if C/M >= 0.75 and sf(C, M, 0.5) <= 0.05: return 'WITH'
    return 'UNDECIDED'
for mode in ('binomial', 'rounded'):
    for mu in (15, 17, 19):
        rng = random.Random(7); cnt = {}
        for _ in range(40000):
            M = min(60, max(0, round(rng.gauss(mu, 5)))); p = min(1, max(0, rng.gauss(0.62, 0.1)))
            V = sum(rng.random() < p for _ in range(M)) if mode == 'binomial' else round(M * p)
            v = verdict(M, V); cnt[v] = cnt.get(v, 0) + 1
        print(mode, mu, {k: round(v/40000, 3) for k, v in sorted(cnt.items())})
