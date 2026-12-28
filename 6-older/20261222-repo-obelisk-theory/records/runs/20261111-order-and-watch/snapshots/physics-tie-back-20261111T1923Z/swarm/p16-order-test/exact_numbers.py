# Exact/closed-form numbers used in RESULT.md (no simulation).
import math
from scipy.optimize import brentq
from scipy.special import gammaln
import ordertest as O
def chain_prob_minkowski(n, D):
    # probability that n iid uniform points of a D-dim Minkowski diamond form a chain,
    # from <S_n> = N^n Gamma(D/2)Gamma(D)Gamma(D+1)^(n-1) / (2^(n-1) n Gamma(nD/2) Gamma((n+1)D/2))
    # (Clough & Evans 2014 eq. 2, large-N form) times n!/N^n.
    lg = gammaln(D/2)+gammaln(D)+(n-1)*gammaln(D+1)-(n-1)*math.log(2)-math.log(n)-gammaln(n*D/2)-gammaln((n+1)*D/2)
    return math.exp(lg + math.lgamma(n+1))
for D in (2,3,4):
    print(f"Minkowski D={D}: r(D)={O.mm_fraction(D):.5f}  p2={chain_prob_minkowski(2,D):.5f} p3={chain_prob_minkowski(3,D):.5f}  p3/p2^2={chain_prob_minkowski(3,D)/chain_prob_minkowski(2,D)**2:.4f}")
for k in (2,3,4):
    p2 = 2*(1/2)**k; p3 = math.factorial(3)*(1/6)**k
    Dmm = brentq(lambda D: O.mm_fraction(D)-p2, 1.0001, 20)
    print(f"{k}-cube product order: ordering fraction {p2:.5f} -> Myrheim-Meyer D={Dmm:.4f}; p3={p3:.5f} p3/p2^2={p3/p2**2:.4f}; midpoint (1/2,..,1/2) subvolume 2^-{k} -> midpoint D={k}")
