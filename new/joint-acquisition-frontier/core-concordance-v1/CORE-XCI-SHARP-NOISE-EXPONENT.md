# Core XCI companion — The square-root robustness rate is optimal

2027-01-02. Independently replayed companion construction from the follow-up mathematical review. It closes the exponent question in [Core XCI Theorem 1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/77c252687031e2445b4957f48f45fc98ce557b77/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCI-ROBUST-EXCHANGEABILITY.md). For each 0<t<=1/10, an infinitely extendible source passes the original diagnostic menu with maximum error δ=t² yet is at total variation distance at least t/3 from every mixture of the twelve exact cycle laws, already on two whole tables. Combined with XCI's upper bound, this proves the fixed-horizon exponent 1/2 is sharp for every k>=2 in the infinite-extendibility regime. It is not a matching constant, finite-N lower bound, or a sharpness claim for Theorem 2's expanded tests.

Order the ten edges of K5 as 01,02,03,04,12,13,14,23,24,34. Let u=(+,-,-,+,+,-,-,+,-,+) and h=(0,1,0,1,0,-1,1,0,-1,-1). For each edge e, R_e is the row with entries u_e on the three vertices outside e and -u_e on e. (This choice is the complement orientation of the Report 03 convention; both cycles belong to the same twelve-law set.) Direct integer sums give Σ h_e=0, Σ h_e²=6, Σ R_e=0, Σ h_e R_e=0. Under uniform edge selection the coordinate pair moments are -1/5.

Choose a fair unobserved sign σ once for the source. Conditional on σ, draw each edge independently with pσ(e)=1/10+σ t h_e and output σ R_e. These probabilities are nonnegative and sum to one. This defines consistent exchangeable laws at all batch sizes.

The one-row edge law is uniform after averaging σ, so the within-row pair correlations are exactly -1/5. Both conditional coordinate means vanish by the displayed sums; hence cross-row same-address correlations are zero. Each valid row has exactly one monochromatic triple, the complement of its edge, and its majority sign is σ u_e. Thus the probability that both rows have this triple is .01+t²h_e², with opposite signs impossible. These are exactly the tests of XCI Theorem 1; maximum departure δ=t².

For two whole rows let e1,e2 be their complement-edge indices and m2 the second majority sign. Form the bounded statistic
  f=h[e2] u[e2] m2 (1{e1=e2}−1/10).
In every exact cycle design mixture, conditional on the design the first edge is uniform and independent of the second row. Therefore E f=0 for every mixture. In the tilted source u[e2]m2=σ, so conditional expectation and then sign averaging give
  E f = Σ_e h_e E_σ[σ pσ(e)(pσ(e)−1/10)]
      = t Σ_e h_e²/10 = 3t/5.
Since |f|<=9/10, TV >= (3t/5)/(2·9/10)=t/3. Any longer joint law has at least this distance by projection onto two rows. QED.

This is a particularly concrete higher-order signed diagnostic missed by all the original low-order calibration tests. More repetitions at the same population-test precision cannot change that square-root worst-case bound. It complements the V7 noisy-parity and original F09 signed-return result without identifying their different source models. The obstruction already holds for a mixture of conditionally independent draws, so it is not caused by finite exchangeability or sample error. Existing finite-exchangeability theory supplies the background coupling; no global novelty claim is made.

Independent exact replay checks all twelve exact cycle controls and five rational tilts (1/11,1/20,1/40,1/100,1/1000), first/second moments, triple probabilities and witness expectation. The algebra proves every tilt in the interval.

## Replay source
```python
from fractions import Fraction as F
from itertools import combinations,permutations,product
import json
E=list(combinations(range(5),2))
h=(0,1,0,1,0,-1,1,0,-1,-1)
u=(1,-1,-1,1,1,-1,-1,1,-1,1)
def table(e,sign):return tuple(-sign if i in e else sign for i in range(5))
R=[table(e,x) for e,x in zip(E,u)]
assert sum(h)==0 and sum(x*x for x in h)==6
assert all(sum(z[i] for z in R)==0 and sum(h[j]*z[i] for j,z in enumerate(R))==0 for i in range(5))
assert all(sum(z[i]*z[j] for z in R)==-2 for i,j in E)
def witness(a,b,ma):
 return h[b]*u[b]*ma*(int(a==b)-F(1,10))
cycles={frozenset(tuple(sorted((p[i],p[(i+1)%5]))) for i in range(5)) for p in permutations(range(5))}
assert len(cycles)==12
for C in cycles:
 signs=[1 if e in C else -1 for e in E]
 assert sum(F(1,100)*witness(a,b,signs[b]) for a,b in product(range(10),repeat=2))==0
rows=[]
for d in (11,20,40,100,1000):
 t=F(1,d);p={s:[F(1,10)+s*t*x for x in h] for s in (-1,1)}
 assert all(sum(p[s])==1 and min(p[s])>=0 for s in p)
 assert all(sum(p[s][j]*s*R[j][i] for j in range(10))==0 for s in p for i in range(5))
 assert all(sum(F(1,2)*p[s][j]*R[j][i]*R[j][k] for s in p for j in range(10))==-F(1,5) for i,k in E)
 for j in range(10):assert sum(F(1,2)*p[s][j]**2 for s in p)==F(1,100)+t*t*h[j]**2
 ans=sum(F(1,2)*p[s][a]*p[s][b]*witness(a,b,s*u[b]) for a,b in product(range(10),repeat=2) for s in p)
 assert ans==F(3,5)*t
 rows.append({'t':str(t),'delta':str(t*t),'witness':str(ans),'TV_lower':str(t/3)})
print(json.dumps({'exact_cycle_controls':len(cycles),'tilt_checks':rows},indent=2))

```

## Exact results
```json
{
  "exact_cycle_controls": 12,
  "tilt_checks": [
    {
      "t": "1/11",
      "delta": "1/121",
      "witness": "3/55",
      "TV_lower": "1/33"
    },
    {
      "t": "1/20",
      "delta": "1/400",
      "witness": "3/100",
      "TV_lower": "1/60"
    },
    {
      "t": "1/40",
      "delta": "1/1600",
      "witness": "3/200",
      "TV_lower": "1/120"
    },
    {
      "t": "1/100",
      "delta": "1/10000",
      "witness": "3/500",
      "TV_lower": "1/300"
    },
    {
      "t": "1/1000",
      "delta": "1/1000000",
      "witness": "3/5000",
      "TV_lower": "1/3000"
    }
  ]
}

```
