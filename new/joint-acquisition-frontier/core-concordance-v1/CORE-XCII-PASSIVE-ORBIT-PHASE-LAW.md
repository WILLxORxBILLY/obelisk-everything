# Core XCII — Sharp symmetry-breaking transition in the passive native reader's state cost

2027-01-02. Composes the original native F18 exchange menu, Observer Report 01's exact all-size orbit-cost formula, the entropy/geometry programme and the physical distinction between potential and actual acquisition. This establishes a previously unresolved asymptotic constant and its transition, not a new claim of universal computational complexity or physical quantum advantage.

## 1. The precise task, and its two different costs

Use the exact contract of [Observer Report 01 §§1–2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d505bd48c4/new/observer-composition/REPORT-01.md): n>=5 addresses, supplied silent permutations generating A_n from pairs of native F18 exchanges, all positive words available for the experiment, one passive deterministic sign reader leaving hidden state unchanged, fair means and constant pair correlation r at different addresses, exact repeat agreement. Hidden transition permutations need not satisfy the public address relations. The source proves that every realized response table brings its whole A_n orbit into the device. A layer with k positive signs has b_k=binom(n,k) reachable states and signed mean m_k=(2k-n)/n. The exact passive minimum M_n(r) is the least sum of b_k for layers whose convex hull contains the prescribed first and second moments. Let

  t = (1+(n-1)r)/n = E[m²].

Thus the target moment vector is (0,t) for the points (m_k,m_k²). t is the normalized squared total of signs; do not identify it with the separate historical cone-radius coordinate. Initial support may be much smaller than the complete orbit state count. The same source constructs reversible writing readers with <=2n+4 states and covariant quantum readers with dimension <=2n for their stated feasible r. The result below quantifies the passive cost much more precisely.

## 2. Additive-two exact reduction

Define P_n(t) as the minimum of:

- b_(n/2) if n is even (zero-mean layer);
- b_i+b_j over m_i<0<m_j with |m_i|m_j<=t.

For feasibility, assume t is between the smallest squared bias and 1. Then

  P_n(t) <= M_n(r) <= P_n(t)+2.

This is a uniform additive-two bound, not a multiplicative approximation. It reduces the asymptotic and near-exact minimum to a two-layer arithmetic search.

Proof. If the realized layers contain zero, their cost is at least the central binomial. Otherwise fairness forces both signs. Let -a<0 and b>0 be the supported biases closest to zero on each side. Every supported m has (m+a)(m-b)>=0. Taking expectation and using zero mean gives t>=ab. Their two orbit costs alone are therefore at least P_n(t). Conversely the pair -a,b realizes exactly mean zero and second moment ab using weights b/(a+b), a/(a+b). A zero layer realizes mean and second moment zero. Mix either with the fair constant pair (two singleton states) to reach any t from that lower moment through 1. All these orbits together are a valid passive device, proving the upper bound. If t=ab (or zero for a zero layer), the lower-pair construction is already exact whenever it is minimizing. QED.

The exact answer can also be computed without subset enumeration: Carathéodory in the two moment coordinates leaves at most three layers, hence O(n³) candidate subsets with rational interval tests. For each fixed i, choose the largest positive bias permitted in the pair search (binomial cost decreases as the positive magnitude increases), yielding a linear number of candidate pairs after binomial preprocessing. Arithmetic bit complexity remains polynomial in n and input-rational bit length. This counts an exponentially large state space succinctly, not a polynomial physical state construction.

## 3. Sharp all-size critical transition near the entropy centre

Fix c>0 and choose a feasible sequence with n t_n → c (equivalently r_n=(nt_n-1)/(n-1)≈(c-1)/n). Put B_n=binom(n,floor(n/2)). The exact passive state minimum obeys

  M_n(r_n)/B_n → F(c).

For c>=2:
  F(c)=2 exp(-c/2).

For 0<c<2 there is a unique z>0 with
  c=2z/sinh(z).
Set x=2z/(exp(2z)-1), y=x+2z. Then
  F(c)=exp(-x)+exp(-y).

Moreover, for c>=2 the minimizing rescaled positive and negative bias magnitudes are equal asymptotically, sqrt(c). For 0<c<2 there are exactly two minima, exchanging the two magnitudes sqrt(2x),sqrt(2y). A symmetric choice is strictly suboptimal. At c=2 they merge. This is a symmetry-breaking resource transition in a native permutation reader; no Euclidean state space was postulated to obtain it. The negative/positive sign of r_n itself crosses zero near c=1, not c=2.

Proof of the scaling. For bounded u=√n |m_k|, the central-binomial ratio tends uniformly on compact u intervals to exp(-u²/2); this follows by the product ratio or Stirling expansion. In any candidate pair |m_i|m_j<=t_n, the rescaled magnitudes A,B satisfy AB<=nt_n, hence at least one is bounded. If the other is unbounded, the bounded one tends to zero and the liminf cost ratio is at least 1. A zero layer also costs ratio 1. Otherwise a convergent subsequence gives limit at least min over A,B>=0 with AB<=c of exp(-A²/2)+exp(-B²/2). Conversely any finite positive A,B with AB<c is approximated by the bias grid (spacing 2/√n); continuity reaches the boundary by a limit from below. The cost of the two singleton constants divided by B_n vanishes. A positive finite pair can always give cost strictly below 1: set x=A²/2 very small and y=c²/(4x); exp(-x)+exp(-y)<1 for sufficiently small x. Thus unbounded or zero-layer alternatives cannot minimize. The minimum has AB=c because the objective strictly decreases in either positive variable. This proves the variational formula and compactness of optimal scaled pairs.

To solve it let x=A²/2, y=B²/2, xy=c²/4. Differentiating with respect to log A yields the stationarity equation x exp(-x)=y exp(-y). The symmetric stationary point has x=y=c/2. If y>x, set z=(log(y/x))/2>0; the equation gives y-x=2z and hence x=2z/(exp(2z)-1), y=x+2z, sqrt(xy)=z/sinh(z). The function 2z/sinh(z) is strictly decreasing from 2 to 0, because sinh z - z cosh z<0. Thus asymmetric stationary points exist precisely for c<2 and form one swapped pair. At the symmetric point the second derivative has the sign of c-2, so it is a strict local maximum for c<2. The boundary limits are 1, and there are lower interior values. Hence the asymmetric points are both global minima for c<2; for c>=2 the unique stationary point is the global minimum, including the merged point c=2. QED.

For the fixed r∈(0,1) regime, the simpler implication is log2 M_n(r)=n h2((1-√r)/2)-.5 log2 n+O(1): at least one layer has |m|<=√t, giving the binomial lower bound, and the symmetrized nearest such layer plus constants gives the factor-two upper bound. For near-centre t~c/n, the sharp new constant is F(c) and the cost is asymptotic to F(c) sqrt(2/(π n)) 2^n. At the odd classical lower endpoint t=1/n² the source gives exactly 2B_n states, so c↓0 after the large-size limit is not the same as setting the endpoint first. Even n at t=0 needs exactly B_n. The c>0 theorem does not extrapolate across that noncommuting limit.

## 4. What this composes, and what it does not

- [Entropy Centre Law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/347f9d2ee2/new/entropy-geometric-frontier-20261228/centre/Law.md) distinguishes full reuse from scalar entropy, and derives a separate constant-absolute-bias criterion at the geometric entropy-sum optimum. The passive state-count objective *breaks* the equal-magnitude symmetry for c<2. Thus optimizing geometric entropy and minimizing a reusable passive carrier cannot be identified merely because both involve a squared mean. The precise task and weighting matter.
- [V7 Wyner parity manuscript](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/parity-wyner.pdf) also reduces a resource to one scalar envelope with a transition, but its objective is mutual information with a product-law auxiliary. F(c) is instead a sharp orbit-count prefactor. The two thresholds must not be equated.
- Under this same Observer contract, the known writing and quantum constructions grow at most linearly while the passive state's exact cost near the centre grows exponentially with the new prefactor. At odd n, the negative quantum endpoint r=-1/(n-1) is already outside passive feasibility; the positive and negative signs share the same F09 defect and entropy. This remains a model-specific comparison, not proof of quantum hardware or a P/NP separation.
- [Observer 54](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f0348b5bfbf36e47dc1e416454e9d1c765c6663/new/observer-composition/REPORT-54.md) now proves exact per-encounter preservation of a witness, and a cycle criterion for loss of continuous resident witness. [Forced-test](https://github.com/WILLxORxBILLY/obelisk-everything/tree/be675d4a770edb9ae0a7ede7170687265f213ca2/new/forced-test) separately shows all ordered pairs may interact indefinitely while a distinction is missed. Our orbit-cost lower bound quantifies the full *available word menu*, not a claim of guaranteed actual observation along whatever schedule occurs. The three results are consistent: collective potential survives, complete reusable passive capacity can be expensive, and a concrete execution may never exercise it.
- Core XCI recovers the missing orientation distribution robustly from approximate sign tests. This theorem quantifies the cost of holding a full passive response repertoire before such testing. The two costs may be simultaneously demanded but cannot be conflated.

## 5. Verification and publication boundary

The companion script enumerates all layer subsets for n=5,...,10 at 118 exact breakpoints/midpoints, compares the at-most-three-layer exact solution and verifies the additive-two envelope. It evaluates the pair optimum at six fixed c values and sizes 100,101,500,501,2000,2001 (36 finite checks), using exact integer binomial costs with rational grid decisions; numerical ratios illustrate the analytic limit, not a proof by extrapolation. No new Lean/Rust/hardware claim; worldwide novelty of this explicit phase law needs independent literature review. Standard ingredients are binary orbit counting, convex geometry and central-binomial asymptotics. New content here is the additive-two envelope and exact asymptotic symmetry-breaking law for the specified native-reader contract.

![Asymptotic cost and bias branches](Core-XCII-plate.svg)

## Replay source
```python
from fractions import Fraction as F
from math import comb, log, exp, sinh, lgamma
from itertools import combinations
import json
def interval(n,J):
 m=[F(2*k-n,n) for k in J]
 ends=[-a*b for a in m for b in m if a<=0<=b]
 return (min(ends),max(ends)) if ends else None
def optimum(n,t,maxsize=None):
 k=range(n+1);costs=[comb(n,i) for i in k]
 return min((sum(costs[i] for i in J),J) for j in range(1,(maxsize or n+1)+1) for J in combinations(k,j) if (it:=interval(n,J)) and it[0]<=t<=it[1])
def pair(n,t):
 costs=[comb(n,i) for i in range(n+1)];best=[]
 if n%2==0:best.append(costs[n//2])
 for i in range((n+1)//2):
  a=F(n-2*i,n)
  for j in range(n//2+1,n+1):
   b=F(2*j-n,n)
   if a*b<=t:best.append(costs[i]+costs[j])
 return min(best)
finite=0
for n in range(5,11):
 m=[F(2*k-n,n) for k in range(n+1)]
 ts=sorted({-a*b for a in m if a<=0 for b in m if b>=0})
 tests=sorted(set(ts)|{(a+b)/2 for a,b in zip(ts,ts[1:])})
 for t in tests:
  x,_=optimum(n,t);y,_=optimum(n,t,3);P=pair(n,t)
  assert x==y and P<=x<=P+2
  finite+=1
def limit(c):
 if c>=2:return 2*exp(-c/2),0
 lo=0.;hi=1.
 while 2*hi/sinh(hi)>c:hi*=2
 for _ in range(100):
  z=(lo+hi)/2
  if 2*z/sinh(z)>c:lo=z
  else:hi=z
 z=(lo+hi)/2
 x=2*z/(exp(2*z)-1);y=x+2*z
 return exp(-x)+exp(-y),z
def quick(n,c):
 # t=c/n, integer grid all possible absolute signed biases.
 k0=n//2
 B=comb(n,k0)
 def binom_ratio(k):return comb(n,k)/B
 candidates=[1.] if n%2==0 else []
 for i in range((n+1)//2):
  a=F(n-2*i,n)
  # largest b allowed, same parity as n, between 1 and n
  maxb=min(n,int(c/a)) # n*b <= c/a, since t=c/n
  if (maxb-n)%2:maxb-=1
  if maxb<=0:continue
  j=(n+maxb)//2
  candidates.append(binom_ratio(i)+binom_ratio(j))
 return min(candidates)
data=[]
for c in [F(1,2),F(1),F(3,2),F(2),F(3),F(5)]:
 val,z=limit(float(c))
 data.append({'c':str(c),'limit':val,'symmetry_z':z,'ratios':{str(n):quick(n,c) for n in [100,101,500,501,2000,2001]}})
print(json.dumps({'exact_envelope_tests':finite,'asymptotic_witnesses':data},indent=2))

```

## Replay result
```json
{
  "exact_envelope_tests": 118,
  "asymptotic_witnesses": [
    {
      "c": "1/2",
      "limit": 0.9919334284418545,
      "symmetry_z": 3.2637961015436465,
      "ratios": {
        "100": 1.0,
        "101": 1.0000047150811338,
        "500": 0.9960161206971205,
        "501": 0.9930792120136123,
        "2000": 0.9920592049952788,
        "2001": 0.9940737678391938
      }
    },
    {
      "c": "1",
      "limit": 0.9570427327699185,
      "symmetry_z": 2.1773189849653063,
      "ratios": {
        "100": 0.9800306290598622,
        "101": 0.9659197951654922,
        "500": 0.959483659378409,
        "501": 0.9598092031060513,
        "2000": 0.9586602479349138,
        "2001": 0.957615700666424
      }
    },
    {
      "c": "3/2",
      "limit": 0.8787094128271051,
      "symmetry_z": 1.3512496002888583,
      "ratios": {
        "100": 0.892876754447608,
        "101": 0.9041073111853597,
        "500": 0.8874862168350761,
        "501": 0.8849879904333472,
        "2000": 0.8807014082380051,
        "2001": 0.8797765137486309
      }
    },
    {
      "c": "2",
      "limit": 0.7357588823428847,
      "symmetry_z": 0,
      "ratios": {
        "100": 0.7453038285755011,
        "101": 0.7701036079969752,
        "500": 0.7455163604554892,
        "501": 0.7397981868784611,
        "2000": 0.7369801427749154,
        "2001": 0.7406030243787123
      }
    },
    {
      "c": "3",
      "limit": 0.44626032029685964,
      "symmetry_z": 0,
      "ratios": {
        "100": 0.4794786837505717,
        "101": 0.4842259974510724,
        "500": 0.45966892244202706,
        "501": 0.4709244173147874,
        "2000": 0.45464558424026047,
        "2001": 0.4548727934277868
      }
    },
    {
      "c": "5",
      "limit": 0.1641699972477976,
      "symmetry_z": 0,
      "ratios": {
        "100": 0.17868577469425623,
        "101": 0.1874039112821615,
        "500": 0.16430713821166118,
        "501": 0.16595347592780663,
        "2000": 0.16420422002564836,
        "2001": 0.16461493552274553
      }
    }
  ]
}

```

## Plot source
```python
import math
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
def branch(c):
 if c>=2:return math.sqrt(c),math.sqrt(c),2*math.exp(-c/2)
 l=0.;h=1.
 while 2*h/math.sinh(h)>c:h*=2
 for _ in range(80):
  z=(l+h)/2
  if 2*z/math.sinh(z)>c:l=z
  else:h=z
 z=(l+h)/2;x=2*z/math.expm1(2*z);y=x+2*z
 return math.sqrt(2*x),math.sqrt(2*y),math.exp(-x)+math.exp(-y)
cs=np.linspace(.08,4.5,360)
a,b,f=np.array([branch(c) for c in cs]).T
fig,axs=plt.subplots(1,2,figsize=(12,4.5),layout='constrained')
colors=['#073b4c','#c06014','#477b85']
axs[0].plot(cs,f,color=colors[0],linewidth=2.5,label='Optimal passive cost')
axs[0].plot(cs,2*np.exp(-cs/2),'--',color=colors[1],linewidth=1.8,label='Equal-magnitude choice')
axs[0].axhline(1,ls=':',color=colors[2],label='Central-layer cost')
axs[0].set(xlabel='Scaled second moment c = lim n t',ylabel='State count / central binomial',title='A. Exact asymptotic resource cost')
axs[0].legend(frameon=False,fontsize=9)
axs[1].plot(cs,a,color=colors[0],linewidth=2.4,label='Smaller optimal bias')
axs[1].plot(cs,b,color=colors[1],linewidth=2.4,label='Larger optimal bias')
axs[1].plot(cs,np.sqrt(cs),'--',color=colors[2],linewidth=1.3,label='Equal magnitude')
axs[1].set(xlabel='Scaled second moment c',ylabel='Rescaled magnitude √n |m|',title='B. Symmetry breaks below c = 2')
axs[1].legend(frameon=False,fontsize=9)
for ax in axs:
 ax.axvline(2,color='#69767a',linestyle=':',linewidth=1.2)
 ax.grid(axis='y',alpha=.2);ax.spines[['right','top']].set_visible(False)
fig.suptitle('Obelisk • Native passive reader: asymptotic orbit-cost transition',fontsize=13,fontweight='bold')
fig.savefig('Core-XCII-plate.svg',metadata={'Date':None});fig.savefig('Core-XCII-plate.png',dpi=170)

```
