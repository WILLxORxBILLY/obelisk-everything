# Core XCIV — December 21 Beal spectral valuation and exact finite randomness law

2027-01-02. Third Claude source-level semantic pass, focused specifically on unfinished original Beal work rather than the latest memory line. This proves the observed-but-unproved all-size 2-adic identity in Claude section 53.3(d), provides two independent derivations, and gives a sharp new exact-randomness resource theorem for the original F18 independent-count experiment. It does not claim to settle the m+1 minimum-support conjecture.

## Primary source reconciliation and proof scope

- [Claude Beal checkpoint, section 53.3(d)](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e0f96d0edaef5b2a8d1be61f0f87c78b9535115/beal-pickup-20261223/NEW-RESULTS.md#L3790) explicitly lists v₂(μ_s)=−s(m+1−s)−[m odd] as observed, not proved. Section 53's m+1 general support conjecture remains genuinely open. The late three m+3 span runs are separately in the checkpoint head, not a general proof.
- [Codex Beal Proof §§1–2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/001d6062b/new/open-exploration-20261228/beal/Proof.md) proves the exact target polynomial and gives its positive q-product expansion. This is the load-bearing overlooked bridge to Claude's valuation.
- [Memory](https://github.com/WILLxORxBILLY/obelisk-everything/blob/001d6062b/new/open-exploration-20261228/beal/Memory.md) proves support ≥3m/4−O(log m), ≤m+1, and forbids bounded fair-bit-only exact sampling. It distinguishes Shannon entropy, literal state capacity and a source supplying draws. The exact odd denominator below strengthens that last result. [Native chain](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e0f96d0edaef5b2a8d1be61f0f87c78b9535115/beal-pickup-20261223/f18_process.py) gives the original uniform actor transition.
- F07 source excerpts on the old P/NP orthogonality and literal gate costs are separate contracts. The present result concerns the Dec21 07:43 independent-count law with the declared uniform actor and conditional infinite reference, not arbitrary chosen turns or a complexity class separation. The original record's leading quadratic exponent and exact attainability continue to stand in the source's scope.

## 1. Closed spectral product formula and valuation

Let m≥1, n=m+1, D_j=∏_(i=1..j)(2^i−1), D_0=1, S_m=Σ_(j=0..m) D_m/D_j. Original level law τ_j=(D_m/D_j)/S_m. The eigenvalues are L_s=2^(-s)−2^(s−n)+2^(-n) for s=0..m. The target polynomial A has Newton coefficients 2^(i(i+3)/2), with products over the last i small eigenvalues. An exact selector W has W(L_s)=μ_s=A(L_s)/A(1). This is the pinned source's cyclicity and matching statement.

Put L=m−s, define T_L(a)=Σ_(k=0..L) a^k D_L/D_k. Then we obtain the exact closed formula
  A(L_s)=2^(-(s−1)L) T_L(2^s),
  μ_s= T_(m−s)(2^s) / (2^[s(m+1−s)] S_m).
For s≥1,
  v₂(μ_s)=−s(m+1−s)−(m mod 2).

Proof. Codex Proof §2 gives A(L_s)=2^L Σ_(j=0..L) 2^[(L−s)j−j(j−1)/2] P_L/P_(L−j), where P_j=∏_(i<=j)(1−2^(-i)). Substitute P_L/P_(L−j)= (D_L/D_(L−j)) 2^[-j(2L−j+1)/2]. The exponent simplifies exactly to L−sj. Reindex by k=L−j to get the displayed T formula. In particular A(1)=2^m S_m. Since every D is odd, T_L(2^s) is odd for s≥1, and in fact T_L(2^s)≡D_L mod 2^s. The recursion S_m=(2^m−1)S_(m−1)+1, S_0=1, shows S_1=2 and S_m mod 4 alternates 3 at even m≥2 and 2 at odd m. Thus v₂(S_m)=m mod2. QED. The stronger exact modular unit formula is available at any precision by T_L(a)=(2^L−1)T_(L−1)(a)+a^L. No cancellation of the odd numerator can raise its valuation.

## 2. Independent eigenfunction proof of the valuation

This proof works directly with the native chain and does not need the positive spectral expansion identity. Define g_i(j)=∏_(k=0..i−1)(2^j−2^k)/2^[i(i−1)/2]. It equals D_j/D_(j−i) for j≥i and zero otherwise. The chain's transition probabilities down/stay/up are 1−2^(-j), (2^(-j)+2^(-m))/2, (2^(-j)−2^(-m))/2. Acting on polynomials in 2^j gives a triangular degree-preserving operator. The leading eigenvalue of degree i is L_i. Since the next polynomial vanishes at all j<i−1, evaluate at j=i−1 to get
  K g_i = L_i g_i + c_i g_(i−1),
  c_i=(2^i−1)(2^(-i)−2^(-n)).
Take a degree-s eigenfunction f_s=Σ d_i g_i with d_s=1, so d_i(L_s−L_i)=d_(i+1)c_(i+1). Set h_i=d_i g_i(m). For i<s, direct cancellation gives
  h_i/h_(i+1)=−(2^(i+1)−1)/[(2^(s−i)−1)(2^(n−s)+2^i)].
Let a=2^(n−s); therefore
  h_i/h_0 = C_i=(-1)^i [s choose i]_2 ∏_(j=0..i−1)(a+2^j).
Here [s choose i]_2 is the integer Gaussian binomial. Write G_s(a)=Σ C_i. The recurrence [s+1 choose i]_2=[s choose i−1]_2+2^i[s choose i]_2 gives G_(s+1)=−a G_s by pairing the two terms at each i, so G_s=(-a)^s. The initial f_s value is h_0(-a)^s. Direct summation under τ gives Eτ g_i= g_i(m) S_(m−i)/S_m, so the ratio Eτ f_s/f_s(m) is
  [Σ C_i S_(m−i)]/[S_m (-a)^s].
For s≥1, a even, C_0=1 and C_1 is odd; every C_i with i≥2 is even (product contains a+2). Since S_m and S_(m−1) have opposite parity, numerator is odd. This proves the same valuation immediately and confirms its origin in the actual F18 chain rather than numerical patterns in the Newton coefficients.

## 3. Sharp odd-denominator resource theorem

Let O_m=S_m/2^(m mod2) be the odd part. For a rational positive exact selector on counts 0..2m, let D be the least common denominator of its count probabilities. Equivalently this selector is realizable by one uniform finite alphabet with D alternatives. Then

  Every exact selector has O_m | D.
  There exists an exact strictly positive selector on all 2m+1 counts with odd(D)=O_m.

Consequently the least necessary odd part of the size of a finite uniform sample alphabet is **exactly O_m**, and its logarithmic size is m(m+1)/2+O(1) bits, despite bounded expected fair-bit sampling entropy in the source. This is a denominator/finite resource obstruction, not a lower bound on Shannon entropy or on the number of distinct count outputs. It is not a claim of minimum total D or minimum dyadic part.

Proof of necessity. Each count transition law is dyadic, since each actor is uniformly chosen from a binary vector space. Every output mixture from probabilities with denominator D therefore has odd denominator dividing odd(D). Its τ_m is 1/S_m; hence O_m divides D. For m≥2 O_m>1. This recovers the known bounded fair-bit-only impossibility.

Proof of attainability. The source polynomial W0=A/A(1) has dyadic coefficients divided only by O_m (A is a sum of dyadic Newton polynomials; A(1)=2^m S_m). N(x)=∏_(s=0..m)(x−L_s) is monic and dyadic. Every degree≤2m exact solution has W=W0+N H with deg H≤m−1. The positive basis solution of Codex Proof and Certificates has m+1 linearly independent columns and strictly positive coefficients for every m≥2 (m≤9 finite exact certificates, m≥10 proved residual margins). Each column is a nonnegative combination of count powers. Add a sufficiently small positive rational δ to all count coefficients and subtract the corresponding correction in this independent basis. The basis coefficients remain positive, and the resulting exact polynomial W* has every coefficient at least δ. For m=1 an explicit strictly positive dyadic solution on counts 0,1,2 is (1/16,11/16,1/4), as literal two-level transition verifies.

Now write H*=(W*−W0)/N over the rationals. Approximate every coefficient of H* by a dyadic rational with absolute error <δ/(2||N||_1), with ||N||_1=sum of absolute coefficients. The exact polynomial W'=W0+N H_d still matches every node and sums to one (L_0=1); convolution bounds every coefficient difference by <δ/2. Therefore W' is strictly positive. Its coefficients belong to the ring Z[1/2]/O_m (equivalently all denominators divide a power of two times O_m), so odd(D) divides O_m. Necessity gives equality. QED.

This proof is constructive and permits finite exact mixed randomness. A crude polynomial bound on dyadic precision also follows: scale every transition column by 2^[2m(m+1)], and use the source basis columns with weights ≤2^m. Their integer entries are bounded by H0=2^[2m(m+1)+m+1]; nonzero determinant ≥1 and at most (m+1)! H0^(m+1). Cramer gives positive basis weights at least 1/(S_m (m+1)! H0^(m+1)); the correction vector for adding 1 to each coefficient has absolute values at most (m+1)! H0^m 2^[2m(m+1)] (2m+1). Choose dyadic δ less than the first bound divided by twice one plus the second bound. Then log2 1/δ=O(m³). Since ||N||_1≤2^(m+1), approximating H* to O(m³) dyadic bits suffices; the coefficients of A,N carry only O(m²) dyadic denominator exponents before rounding. Thus D=O_m·2^b is possible with b=O(m³). This is a denominator bit bound, not a claim of optimal bit budget or efficient exact LP search.

## 4. Exact independent replay and what remains open

Companion script checks the spectral product formula, parity, and unit congruence at all 3,320 eigenvalues for m=1..80 against direct Newton evaluation. For m=2..16 independently solves the source positive basis with exact Fraction Gaussian elimination, fills every omitted count, divides polynomial difference by N, rounds multiplier coefficients dyadically, and verifies (i) positivity of every coefficient, (ii) exact node values, (iii) literal rational native chain replay and (iv) equality of the odd denominator to O_m. All passed. No new Lean/hardware claim. For unbounded m the attainability uses the existing pinned all-size positive-basis proof, not extrapolation from these checks.

The valuation is now an exact input to Claude's 2-adic central-pair determinant effort. It does not remove the cancellation after combining tied terms, so general signed m+1 minimum support remains open. The all-size denominator theorem, in contrast, is now established within the original model. The algebra connects the original critical binary exponential of exact conditional reference matching to the resource cost of actually producing the independent count choice, without assuming probability or a chooser from primitive comparison alone. Worldwide novelty is not claimed without independent review.

## Replay source
```python
from fractions import Fraction as F
from math import gcd,lcm
import json
def v2(x):
 x=F(x);a=abs(x.numerator);b=x.denominator
 assert a
 return (a&-a).bit_length()-(b&-b).bit_length()
def odd(x):return x>>v2(x)
def mul(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c
def add(a,b):
 return [(a[i] if i<len(a) else F(0))+(b[i] if i<len(b) else F(0)) for i in range(max(len(a),len(b)))]
def ev(a,x):
 y=F(0)
 for z in a[::-1]:y=y*x+z
 return y
def node(m,s):return F(1,2**s)-F(2**s-1,2**(m+1))
def data(m):
 D=[1]
 for j in range(1,m+1):D.append(D[-1]*(2**j-1))
 S=sum(D[m]//D[k] for k in range(m+1))
 return D,S
count=0
for m in range(1,81):
 D,S=data(m)
 assert v2(S)==m%2
 for s in range(m+1):
  L=m-s;l=node(m,s);p=F(1);A=F(0)
  for i in range(L+1):
   A+=2**(i*(i+3)//2)*p
   p*=l-node(m,m-i)
  T=sum(2**(s*k)*(D[L]//D[k]) for k in range(L+1))
  Ap=F(2**L,2**(s*L))*T
  assert A==Ap
  mu=A/(2**m*S)
  if s:assert v2(mu)==-s*(m+1-s)-m%2 and T%2==1 and (T-D[L])%(2**s)==0
  count+=1
def polys(m):
 A=[F(0)];p=[F(1)]
 for i in range(m+1):
  A=add(A,[x*2**(i*(i+3)//2) for x in p]);p=mul(p,[-node(m,m-i),F(1)])
 return [x/ev(A,F(1)) for x in A],p
def solve(M,b):
 M=[list(map(F,r))+[F(v)] for r,v in zip(M,b)];n=len(b)
 for i in range(n):
  k=next(k for k in range(i,n) if M[k][i]);M[i],M[k]=M[k],M[i];a=M[i][i];M[i]=[v/a for v in M[i]]
  for j in range(n):
   if j==i:continue
   a=M[j][i]
   if a:M[j]=[x-a*y for x,y in zip(M[j],M[i])]
 return [r[-1] for r in M]
small={2:[0,2,3],3:[0,1,4,5],4:[0,1,2,6,7],5:[0,1,2,8,9,10],6:[0,1,2,3,10,11,12],7:[0,1,4,5,6,12,13,14],8:[0,1,3,6,7,8,14,15,16],9:[0,1,2,4,9,10,11,16,17,18]}
def cols(m):
 if m in small:return [{i:1} for i in small[m]]
 answer=[{2*m:1}]
 for i in range(1,m//2+1):
  t=2*m+2-4*i;answer.extend([{t:1},{t+1:1} if i==1 else {t-1:1,t+1:4**i}])
 if m%2:answer.append({0:1})
 return answer
results=[]
for m in range(2,17):
 D,S=data(m);A,N=polys(m);L=[node(m,s) for s in range(m+1)]
 C=cols(m)
 M=[[sum(w*l**t for t,w in c.items()) for c in C] for l in L]
 x=solve(M,[ev(A,l) for l in L]);assert min(x)>0
 y=solve(M,[sum(l**t for t in range(2*m+1)) for l in L])
 b=1
 while max(abs(z) for z in y)*F(1,2**b)>=min(x)/2:b+=1
 delta=F(1,2**b)
 x=[a-delta*z for a,z in zip(x,y)];assert min(x)>0
 W=[delta]*(2*m+1)
 for c,a in zip(C,x):
  for t,w in c.items():W[t]+=a*w
 assert sum(W)==1 and min(W)>=delta
 rem=add(W,[-a for a in A]);H=[F(0)]*m
 for i in range(m-1,-1,-1):
  H[i]=rem[m+1+i]
  for j,z in enumerate(N):rem[i+j]-=H[i]*z
 assert all(z==0 for z in rem)
 k=1
 while F(1,2**k)*sum(abs(z) for z in N)>=delta/2:k+=1
 Hq=[F(z.numerator*2**k//z.denominator,2**k) for z in H]
 Wq=add(A,mul(N,Hq));assert min(Wq)>0 and sum(Wq)==1
 assert all(ev(Wq,l)==ev(A,l) for l in L)
 den=lcm(*(z.denominator for z in Wq))
 assert odd(den)==odd(S)
 # independent literal integer law replay, exact rationals
 P=[F(0)]*m+[F(1)];mix=[F(0)]*(m+1)
 for wt in Wq:
  mix=[x+wt*y for x,y in zip(mix,P)]
  Q=[F(0)]*(m+1)
  for j,p in enumerate(P):
   dn=1-F(1,2**j);up=(F(1,2**j)-F(1,2**m))/2
   if j:Q[j-1]+=p*dn
   if j<m:Q[j+1]+=p*up
   Q[j]+=p*(1-dn-up)
  P=Q
 assert mix==[F(D[m]//D[j],S) for j in range(m+1)]
 results.append({'m':m,'odd_denominator':str(odd(den)),'dyadic_exponent':v2(den),'support':sum(z>0 for z in Wq)})
print(json.dumps({'all_size_formula_checks':count,'positive_odd_part_minimum_replays':results},indent=2))

```

## Exact output
```json
{
  "all_size_formula_checks": 3320,
  "positive_odd_part_minimum_replays": [
    {
      "m": 2,
      "odd_denominator": "7",
      "dyadic_exponent": 17,
      "support": 5
    },
    {
      "m": 3,
      "odd_denominator": "25",
      "dyadic_exponent": 27,
      "support": 7
    },
    {
      "m": 4,
      "odd_denominator": "751",
      "dyadic_exponent": 43,
      "support": 9
    },
    {
      "m": 5,
      "odd_denominator": "11641",
      "dyadic_exponent": 59,
      "support": 11
    },
    {
      "m": 6,
      "odd_denominator": "1466767",
      "dyadic_exponent": 83,
      "support": 13
    },
    {
      "m": 7,
      "odd_denominator": "93139705",
      "dyadic_exponent": 109,
      "support": 15
    },
    {
      "m": 8,
      "odd_denominator": "47501249551",
      "dyadic_exponent": 139,
      "support": 17
    },
    {
      "m": 9,
      "odd_denominator": "12136569260281",
      "dyadic_exponent": 172,
      "support": 19
    },
    {
      "m": 10,
      "odd_denominator": "24831420706534927",
      "dyadic_exponent": 222,
      "support": 21
    },
    {
      "m": 11,
      "odd_denominator": "25414959093138497785",
      "dyadic_exponent": 266,
      "support": 23
    },
    {
      "m": 12,
      "odd_denominator": "208148514972804296859151",
      "dyadic_exponent": 313,
      "support": 25
    },
    {
      "m": 13,
      "odd_denominator": "852472243071119997786652921",
      "dyadic_exponent": 366,
      "support": 27
    },
    {
      "m": 14,
      "odd_denominator": "27932105516468317847477469609487",
      "dyadic_exponent": 420,
      "support": 29
    },
    {
      "m": 15,
      "odd_denominator": "457625650729058685454147123347030265",
      "dyadic_exponent": 481,
      "support": 31
    },
    {
      "m": 16,
      "odd_denominator": "59980994041057721902475063457095256833551",
      "dyadic_exponent": 543,
      "support": 33
    }
  ]
}

```
