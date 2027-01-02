# Core XCI — Robust shared-memory identification from imperfect native sign tests

2027-01-02. Second Claude source-level concordance pass, targeting an explicitly unresolved proof obligation rather than generating a new unrelated lane. This closes the qualitative stability gap in [Observer Reports 04–05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d505bd48c4/new/observer-composition/REPORT-04.md#L88), scoped to the same finite classical-table and exchangeability contract. It does not infer conditional independence from a bounded batch, a physical supplier's actual hidden register, or probability from bare otherness.

## Primary passages read and reconciled

- F01 writer inputs: LW-R4-169–171, 166–167, 164–165, 163 locate the five-address movable reader, projective-plane preparation, nine-call separation and exchangeability. I read the proof sections 2–4 of [Report 01](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d505bd48c4/new/observer-composition/REPORT-01.md), complete [Report 03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d505bd48c4/new/observer-composition/REPORT-03.md), complete [Report 05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d505bd48c4/new/observer-composition/REPORT-05.md), and Report 04 §§1–5 (including the exact twelve-cycle simplex inverse). These establish different costs: simultaneous prepared atoms, reachable device states, exact feature questions, single-sign calls, and latent law values. They are not interchangeable.
- F03 entropy: [Centre Law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/347f9d2ee2/new/entropy-geometric-frontier-20261228/centre/Law.md) and [Complement Geometry](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b672bc98c7/new/entropy-geometric-frontier-20261228/complement/Geometry.md) distinguish signed cancellation from direction support, and F09's defect 1-m² from the sign m. The shared orientation below remains invisible to all two-coordinate observations, even with equal entropies; additional signed three-coordinate moments are essential.
- [V7 Wyner noisy-parity manuscript](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/parity-wyner.pdf), pp.1–3, shows exact cancellation of proper sign moments while retaining the full product. The shared-memory experiment is a distinct task (conditional independence of whole tables, not terminals in one table); the same proper-moment blindness is the relevant mechanism. In Report 05 even exact agreement of every proper subbatch can leave the N-table parity unknown. No finite-data theorem can establish extendibility itself.
- Core XC reclassifies the charge-preserving native turn orbits. Report 04's specific A5 action on five addresses comes from two supplied F18 exchanges and produces two orbits of six labeled designs, while the one-table law forgets this orientation. The physical occurrence and scheduler remain unspecified, as in the original source.

## Theorem 1: stability without assuming conditional independence

Let N>=2 and an exchangeable batch of N five-sign tables. A row is Z=(Z0,...,Z4), each coordinate ±1. Denote distinct rows by Z,Z'. Suppose each following *observable* error is at most δ>=0:

1. |E Zi Zj + 1/5| <= δ for i≠j in one row.
2. |E Zi Z'i| <= δ for each address i.
3. For each of ten triples t, |Pr(both rows monochromatic on t)-1/100| <= δ, and Pr(both monochromatic on t with opposite signs) <= δ.

The input need not have exactly fair signs, need not be a mixture of independent rows, and may contain invalid rows. These are approximate versions of the tests of Report 05. Define
  b=min(1,5δ/2), a=3δ/4+b, e=δ+2b, v=δ+4b,
  B2=100[(9/100+a)/N+e+a/5],
  C2=50e,
  M2=5(1/N+v),
  F=min(1,25(sqrt(B2)+2sqrt(C2)+sqrt(M2))²).
There exists one probability vector pi_N over the twelve cycle-design laws of Report 03, independent of k, for which for every 1<=k<=N the TV distance of the first k whole tables from the common mixture of k independent draws conditional on their design is at most

  E_k(N,δ)=min(1, k b + k(k-1)/(2N) + k sqrt(B2)/2 + k sqrt(C2) + F).

At δ=0 this recovers the source bound k(k-1)/(2N)+3k/(2sqrt(N))+686/N (capped at 1), since 25(3+sqrt(5))²<686. For an infinitely consistently extendible exchangeable source, the same mixture pi works simultaneously for all finite k, with E_k(infinity,δ) obtained by putting 1/N=0. For fixed k this is O(k sqrt(δ)+δ) as δ→0, a rigorous robustness guarantee, not a tight optimal constant.

### Proof

A row has odd sum S. By the pair tests E S² <= 1+20δ, and |S|>=3 costs at least 8 above 1. Thus Pr(bad row)=Pr(|S|!=1)<=min(1,20δ/8)=b. Replace bad rows by a fixed valid sign row; this deterministic map preserves exchangeability and changes the first k rows with probability at most k b.

Every valid row has a unique monochromatic triple t of majority positions, with majority sign h. For each t, the original indicator of monochromatic is (1+ZiZj+ZiZl+ZjZl)/4, so its mean differs from .1 by at most 3δ/4. After repair, p_t=Pr(t) satisfies |p_t-.1|<=a. The transformed probability of twice choosing t differs from .01 by at most e, and twice choosing t with opposite signs is at most e, since only two rows can have changed. The transformed cross-row sign product mean at each coordinate is at most v.

For a repaired empirical batch write F_t^+,F_t^- for fractions of rows choosing t and each majority sign, F_t=F_t^++F_t^-, M_i for empirical coordinate mean. By exchangeability,
  E(F_t-.1)² <= (.09+a)/N+e+.2a,
  E F_t^+ F_t^- <= e/2,
  E M_i² <= 1/N+v.
The first bound expands the square using E F_t=p_t and E F_t²=p_t/N+(N-1)Pr(t,t)/N; the latter two follow by counting ordered distinct pairs. Set B=Σ|F_t-.1|, C=Σ min(F_t^+,F_t^-). Cauchy–Schwarz gives E B²<=B2, E C²<=C2 (use min(x,y)²<=xy), E max_i |M_i|²<=M2.

Choose the majority orientation for each t, ties by a fixed rule, and let D be the uniform law on ten resulting distinct rows, one per triple. The empirical law P has TV(P,D)<=B/2+C: first change minority orientations, then equalize the ten frequencies. If D is not fair, at least one coordinate has bias magnitude >=1/5 (ten equal signs). That bias differs from M_i by at most 2 TV(P,D)<=B+2C. Markov's inequality and the triangle inequality in L2 give Pr(D unfair)<=F. If fair, Report 03 proves D is exactly one of the twelve cycle laws (degree-two incidence equations); replace unfair D by a fixed fair cycle to obtain D'.

Conditional on its empirical multiset, an exchangeable batch is uniform without replacement. Couple its first k rows with k independent draws from P at cost at most binom(k,2)/N. Couple the latter to draws from D at cost k TV(P,D); replace D by D' at cost at most F paid once. Add the initial bad-row repair cost and take expectations. This gives the stated bound with pi_N the law of D'. For an extendible source, take a convergent subsequence of pi_N in the compact twelve-point simplex; every fixed k has the same original marginal, so all estimates pass to that one limit. QED.

## Theorem 2: stable identification of the missing orientation parameter

In the twelve-design model write u_i∈{±1}^10 (i=1..6) for edge-membership signs of the one even orbit. The second orbit consists of -u_i; the exact Gram is 12I-2J, Σu_i=0. Let p_i,q_i denote their masses, w_i=p_i+q_i, d_i=p_i-q_i; α=Σp_i. Define µ=Σd_i u_i and M=Σw_i u_i u_i^T; M0=Σ u_i u_i^T/6, the target second moment. Assume ||µ||∞<=ε1 and ||M-M0||max<=ε2. Then the TV distance from the canonical one-parameter law pi_α=(α/6 on each u_i,(1-α)/6 on each -u_i) is at most
  R=min(1,3 max(5ε1/6,25ε2/24)).

Indeed u_j·µ=12d_j-2Σd_i; and u_j^T(M-M0)u_j=96(w_j-1/6) since the squared Gram entries are 100 and 4. These give deviations bounded by 5ε1/6 and 25ε2/24 respectively. For each j the two absolute mass deviations sum to max(|w_j-1/6|,|d_j-(Σd_i)/6|), yielding the claimed bound after summation and division by two.

In the original approximate experiment, suppose the triple expectations (one row) and two separate-row triple products differ from their target zero and (4/25)M0 entries by at most ε_obs in expectation, respectively. Theorem 1's TV bound implies
  ε1=(5/2)(ε_obs+2 E_1),
  ε2=(25/4)(ε_obs+2 E_2),
because the mean of the complementary triple conditional on u is -2u_e/5. This connects R to the actual tested moments, not an inaccessible internal record. The approximating canonical one-parameter mixture then predicts every k-table law up to min(1,E_k+R). This uses the same pi_N for all k (or one limit pi).

Finally the nine-call statistic Y on three distinct tables at the three edge-complement triples of Report 04 has expectation c(1-2α) with c=16/375. If its supplied measured expectation differs from the original experiment by at most η, estimate αhat by clipping (1-Y_measured/c)/2 to [0,1]. Then
  |αhat-α| <= min(1,(η+2(E_3+R))/(2c)).
The TV between the canonical laws with parameters α and αhat is exactly |αhat-α|, so every k-table prediction is controlled by E_k+R+|αhat-α|, capped at 1. No claim of an optimal finite-sample statistical confidence radius; η and δ are deterministic bounds on population statistics.

## Significance and exact limits

This is a quantitative completion of the loose stability questions at Report 04 line 88 and the last line of Report 05. It explicitly carries the old projective-plane geometry and F18 address menu into robust distributional identification, separates hidden orientation from F09 scalar defect/entropy, and prices the nine-sign full-product test that discloses it. At zero noise the original statements are recovered with the same constants. For nonzero data error the common mixture remains controlled at each fixed observation horizon, and the orientation parameter can be measured rather than asserted. The approximating mixture is not an identification of actual hardware state. Finite exchangeability alone cannot enforce uniform all-horizon recovery (the exact final-parity counterexample survives). The full-word observer orbit cost, Wyner common information and native charged-record resource count are also distinct quantities. External novelty of the explicit bound is not independently established.

Independent arithmetic replay: exact Gram and cycle verification, 300 rational-weight mixtures of finite exchangeable multisets (invalid rows included), all moment/repair inequalities, and 2,000 exact rational mixtures of twelve designs checked against both inverse identities and TV bound. No Lean or hardware claim. Reproduce with exchange_stability.py. Source survey scope: the named proof passages of F01 and two F03 files and relevant Wyner pages, not semantic completion of all 3,841 records.

## Replay source

```python
from itertools import permutations,combinations,product
from fractions import Fraction as F
from collections import Counter
import random, math,json
edges=list(combinations(range(5),2))
def cycle(p):return frozenset(tuple(sorted((p[i],p[(i+1)%5]))) for i in range(5))
def parity(p):return sum(p[i]>p[j] for i in range(5) for j in range(i+1,5))%2
even=sorted({cycle(p) for p in permutations(range(5)) if parity(p)==0},key=lambda a:sorted(a))
u=[[1 if e in C else -1 for e in edges] for C in even]
assert len(u)==6
assert all(sum(a*b for a,b in zip(u[i],u[j]))==(10 if i==j else -2) for i in range(6) for j in range(6))
assert all(sum(x[e] for x in u)==0 for e in range(10))
triples=list(combinations(range(5),3))
def major(z):
 s=sum(z)
 if abs(s)!=1:return None
 h=1 if s>0 else -1
 return tuple(i for i in range(5) if z[i]==h),h
def from_design(C):
 out=[]
 for e in edges:
  t=tuple(i for i in range(5) if i not in e)
  h=1 if e not in C else -1
  out.append(tuple(h if i in t else -h for i in range(5)))
 assert all(sum(z[i] for z in out)==0 for i in range(5))
 return out
tables=[from_design(C) for C in even]
for D in tables:
 assert all(sum(z[i]*z[j] for z in D)==-2 for i,j in edges)
# Exact randomized mixtures of exchangeable multisets. No independent-draw assumption.
rng=random.Random(95);checks=0;max_orientation_ratio=0
for _ in range(300):
 N=rng.randint(2,35)
 K=rng.randint(1,9)
 batches=[]
 weights=[rng.randint(1,20) for _ in range(K)]
 weights=[F(w,sum(weights)) for w in weights]
 for j in range(K):
  D=rng.choice(tables)
  rows=[rng.choice(D) if rng.randrange(5) else tuple(rng.choice([-1,1]) for _ in range(5)) for i in range(N)]
  batches.append(rows)
 # determine declared input error exactly
 within=[sum(w*F(sum(z[i]*z[j] for z in rows),N) for w,rows in zip(weights,batches)) for i,j in edges]
 cross=[sum(w*F(sum(z[i] for z in rows)**2-N,N*(N-1)) for w,rows in zip(weights,batches)) for i in range(5)]
 def counts(rows,t):
  pos=sum(all(z[i]==1 for i in t) for z in rows)
  neg=sum(all(z[i]==-1 for i in t) for z in rows)
  return pos,neg
 pt=[]
 opp=[]
 for t in triples:
  ct=[counts(rows,t) for rows in batches]
  pt.append(sum(w*F((p+m)*(p+m-1),N*(N-1)) for w,(p,m) in zip(weights,ct)))
  opp.append(sum(w*F(2*p*m,N*(N-1)) for w,(p,m) in zip(weights,ct)))
 delta=max([abs(x+F(1,5)) for x in within]+[abs(x) for x in cross]+[abs(x-F(1,100)) for x in pt]+opp)
 b=min(F(1),F(5,2)*delta);a=F(3,4)*delta+b;e=delta+2*b; v=delta+4*b
 B2=100*((F(9,100)+a)/N+e+F(1,5)*a);C2=50*e;M2=5*(F(1,N)+v)
 bad=F(0);EB2=EC2=EM2=unfair=F(0)
 for w,rows in zip(weights,batches):
  bad+=w*F(sum(major(z) is None for z in rows),N)
  rows=[z if major(z) is not None else (1,1,1,-1,-1) for z in rows]
  ct=Counter(major(z) for z in rows)
  B=sum(abs(F(ct[t,1]+ct[t,-1],N)-F(1,10)) for t in triples)
  C=F(sum(min(ct[t,1],ct[t,-1]) for t in triples),N)
  M=[F(sum(z[i] for z in rows),N) for i in range(5)]
  orientation={t:(1 if ct[t,1]>=ct[t,-1] else -1) for t in triples}
  D=[tuple(orientation[t] if i in t else -orientation[t] for i in range(5)) for t in triples]
  fair=all(sum(z[i] for z in D)==0 for i in range(5))
  if not fair:unfair+=w
  EB2+=w*B*B;EC2+=w*C*C;EM2+=w*max(abs(x) for x in M)**2
 assert bad<=b and EB2<=B2 and EC2<=C2 and EM2<=M2
 bound=25*(math.sqrt(float(B2))+2*math.sqrt(float(C2))+math.sqrt(float(M2)))**2
 assert float(unfair)<=bound+1e-10
 checks+=1
# arbitrary exact 12-point laws; test stable simplex inversion, plus exact inverse.
inversion=0
for _ in range(2000):
 p=[rng.randrange(1000) for i in range(12)]
 p=[F(x,sum(p)) for x in p]
 d=[p[i]-p[i+6] for i in range(6)];w=[p[i]+p[i+6] for i in range(6)]
 alpha=sum(p[:6]);pi=[alpha/6]*6+[(1-alpha)/6]*6
 M=[sum(d[i]*u[i][j] for i in range(6)) for j in range(10)]
 C=[[sum(w[i]*u[i][j]*u[i][k] for i in range(6)) for k in range(10)] for j in range(10)]
 C0=[[F(sum(u[i][j]*u[i][k] for i in range(6)),6) for k in range(10)] for j in range(10)]
 dm=max(map(abs,M));dc=max(abs(C[j][k]-C0[j][k]) for j in range(10) for k in range(10))
 for j in range(6):
  assert d[j]-sum(d)/6==sum(a*b for a,b in zip(u[j],M))/12
  assert w[j]-F(1,6)==sum(u[j][a]*(C[a][b]-C0[a][b])*u[j][b] for a in range(10) for b in range(10))/96
 tv=sum(abs(a-b) for a,b in zip(p,pi))/2
 assert tv<=3*max(F(5,6)*dm,F(25,24)*dc)
 inversion+=1
print(json.dumps({'even_cycles':len(even),'gram_diagonal':10,'gram_offdiag':-2,'exact_exchangeable_batch_mixtures':checks,'exact_simplex_laws':inversion,'zero_noise_constant':25*(3+math.sqrt(5))**2},indent=2))

```

## Replay output
```json
{
  "even_cycles": 6,
  "gram_diagonal": 10,
  "gram_offdiag": -2,
  "exact_exchangeable_batch_mixtures": 300,
  "exact_simplex_laws": 2000,
  "zero_noise_constant": 685.4101966249684
}

```
