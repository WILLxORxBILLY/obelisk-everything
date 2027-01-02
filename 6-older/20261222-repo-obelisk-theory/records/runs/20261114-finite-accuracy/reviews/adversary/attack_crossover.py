"""Adversary, tracker #226 (third part).  RESULTS: "A forecast table is far cheaper than its computed numbers suggest";
STATEMENTS section 2: the mean-square-best encoding is not the least "for boards large enough" "by F3".  Where does the
proved F3 (b) bound (plus one for the total) fall below 2.4 sqrt(N), the computed growth of table A at 5 per cent,
if that growth continued?  Exact integer arithmetic for the bound, K = 2N + 1 depths.  Run: python -B attack_crossover.py"""
import math
def bound(K, eps):
    L = math.ceil(math.log2(K))
    return math.floor(2 * L * L * (L + 1) ** 2 * math.log(2 * K * K) / eps ** 2) + 2
for eps in (0.05, 0.01):
    for e in range(10, 200):
        N = 2 ** e
        if bound(2 * N + 1, eps) < 2.4 * math.sqrt(N):
            print(f"eps {eps}: the F3 (b) bound first falls below 2.4 sqrt(N) at N = 2^{e} depths per side "
                  f"(bound {bound(2*N+1, eps):.3g}, 2.4 sqrt(N) = {2.4*math.sqrt(N):.3g})")
            break
