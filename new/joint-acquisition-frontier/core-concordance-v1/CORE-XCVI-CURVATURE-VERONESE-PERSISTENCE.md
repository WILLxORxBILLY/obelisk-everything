# Core XCVI — The curvature compass is quadratic persistence, with new exact observer counts and SOS consequences

2027-01-02. Fourth source-level pass: the original five-velocity geometry, F04 curvature compass, and external algebraic-geometry frontier. This is an exact identification with an existing invariant, not an analogy. It gives stronger unrestricted observer conclusions, verifies new dimensions, and provides an unconditional all-size constructive upper bound. It also isolates a potential nonmaximal-rank case in the squared-ideal problem requiring further proof.

## 1. Original source and external mathematical anchors

- Original [December curvature compass](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/gamma-growth-01a2913b/physics/Report.md) and [General Compass](https://github.com/WILLxORxBILLY/obelisk-everything/blob/65a22bf09f/new/joint-acquisition-frontier/GENERAL-CURVATURE-COMPASS-20270102.md) (F04 record LW-R60-38). The latter proves the first n angular kernel 1+2 binom(n,4), remaining reciprocity bound, exact optima through n=9, and pair-sum C4 complement criterion. I independently opened and checked that proof and its modular replay specification.
- [Blekherman–Sinn–Smith–Velasco, Sums of squares and quadratic persistence on real projective varieties (JEMS 2022)](https://ems.press/journals/jems/articles/2780659), Definition 3.1 and Lemma 3.3, define quadratic persistence and establish its general-point interpretation. [Scheiderer, Sum of squares length of real forms](https://staff.math.su.se/shapiro/ProblemSolving/Scheiderer%21.pdf), §3, gives the product-map and Iarrobino–Kanev squared-point-ideal conjecture connection. These ingredients are prior art; the curvature-compass correspondence, finite certificates and recursive observer construction below are independently derived here.
- [Brambilla–Ottaviani, On the Alexander–Hirschowitz theorem](https://arxiv.org/abs/math/0701409), Theorem 1.1, gives the independent-double-point dimension for general quartics. We use it only for the dimension of the symbolic-square target, not to assume the multiplication map is maximal rank.
- The contemporary [Pythagoras numbers of biquadratic forms](https://arxiv.org/abs/2612.06574) concerns Segre varieties (different from the Veronese here); it makes the connection timely but does not establish the specific observer correspondence. No global priority claim.

## 2. Exact equivalence, including arbitrary observer directions

Let V be a real Lorentzian tangent space of dimension n≥4; R an algebraic curvature tensor, with usual pair symmetries and Bianchi. The historical measurement contract observes the tracefree angular part of J_u(x,y)=R(u,x,u,y) for a calibrated future timelike u. A scalar calibration fixes the global constant-curvature direction.

Let H=Sym² V, with coordinates all quadratic monomials, dim N=n(n+1)/2. To R associate the symmetric bilinear form B_R on H by polarizing the identity
  B_R(v²,w²)=R(v,w,v,w).
It is well defined because the right is separately quadratic and symmetric. Its quadratic polynomial vanishes on the second Veronese v₂(P(V)) since R(v,v,v,v)=0.

**Theorem A.** R↦B_R is an isomorphism from algebraic curvature tensors onto the space of homogeneous quadrics vanishing on v₂(P^(n−1)). The kernel of the full Jacobi readings at any set of velocities u_i corresponds exactly to those quadrics having every u_i² in their radical. Thus the minimum total angular observer count (up to common curvature scalar) is exactly
  C(n) = qp(v₂(P^(n−1))),
where qp is quadratic persistence in the established sense; one scalar read finishes the full R. This equality concerns arbitrary future timelike directions, not just protocols forced in advance to start with a basis.

Proof. If B_R=0, all section values are zero. Polarizing first and then second vector gives R(x,y,z,y)=0 and R(x,y,z,w)+R(x,w,z,y)=0. Combined with pair skew symmetries and Bianchi, the three cyclic terms in the Bianchi relation are equal, hence R=0 over characteristic zero. Thus the map is injective. The source dimension is n²(n²−1)/12, from symmetric forms on Λ² V and the Bianchi Λ⁴ condition. The target dimension is binom(N+1,2)−binom(n+3,4) because multiplication of degree-two monomials onto degree-four monomials is surjective. They agree. Vanishing of J_u is precisely B_R(u²,w²)=0 for all w; polarization spans H, so u² is in the radical. A projected quadric is exactly one vanishing on v₂ and having the centre of projection in its radical (choose linear coordinates adapted to that centre). This gives the quadratic persistence equivalence for full Jacobi readings.

For angular readings that all vanish, each J_u is an isotropic scalar Jacobi form. Reciprocity between any two nonparallel timelike directions forces the scalars equal since their metric Gram determinant is nonzero. Parallel timelike directions have the same scalar by homogeneity. Subtract that common constant-curvature tensor. The remaining full Jacobi readings vanish. Hence angular kernel is precisely the full kernel plus the constant scalar direction, with trivial intersection for a nonempty observer set. After angular uniqueness modulo that line, one scalar read fixes it. The algebraic witness condition is a nonzero minor over the complex numbers with real coefficients. It remains achievable on any nonempty open real cone of future timelike directions, since a polynomial vanishing on such a real open set is identically zero. No fewer than n velocities can suffice for n>=4: by a GL basis change any k<n independent observed directions become coordinate vectors and a nonzero component with three distinct indices, one repeated outside the observed set, survives (choose the other two distinct coordinates). Dependent observations only reduce available independence; more directly any putative complete k<n tuple would imply generic complete k-tuple since injectivity is open, and this basis counterexample rules that out. Likewise any complete tuple of k>=n can be perturbed to make its first n directions independent while retaining injectivity. This independently removes the original conditional caveat in the generic observer lower count: we may take first n independent without loss when minimizing the number of observers. QED.

## 3. Exact multiplication-map reduction and the outstanding conjecture

Fix the first n independent directions as coordinate axes. The residual R after subtracting common scalar has only four-distinct components. Write w(v)=(v_i v_j)_(i<j), in E of dimension p=binom(n,2). For each four-set a<b<c<d, the two curvature entries A,C give the three matching coefficients
  A+2C, A−C, −2A−C
in the symmetric matrix M of the form R(v,w,v,w). These sum zero and any two are independent. M has zero entries unless the two index pairs are disjoint. Thus M ranges over precisely all quadrics vanishing on the squarefree-monomial image w(v): each quartic squarefree monomial has three pair products with one sum constraint; all other monomial types have only one such product.

For m extra velocities let U be the subspace of squarefree quadratic polynomials vanishing at those m velocities. For generic points dim U=p−m (until exhaustion). The residual indistinguishability space is exactly
  ker[ Sym² U → R[x_1,...,x_n]_4 ]
under ordinary multiplication. Indeed M w(v_i)=0 is radical inclusion, so the associated quadric belongs to Sym² U; the equation at all w(v) is exactly a product relation. This is also the degree-four kernel for quadrics vanishing at n+m projective points (including the independent axes). The target image lies in degree-four forms vanishing doubly at those n+m points. By Alexander–Hirschowitz the generic dimension of that symbolic-square space is binom(n+3,4)−n(n+m) when nonnegative, away from the known exceptional tuples. Therefore:
- the original reciprocity lower bound m·n(n−3)/2−m(m−1)/2≥2 binom(n,4) is the same inequality as dim Sym² U <= dim of the symbolic-square target;
- generic saturation at every m is precisely the squared-point-ideal maximal-rank question (Iarrobino–Kanev conjecture in degree two), not a result of dimension counting alone. Critical m gives the observer-count threshold; maximal rank of multiplication at that point is sufficient, and the observed full rank certifies that exact critical case.
This identifies an existing specific open algebraic geometry problem to which the all-size Obelisk compass is equivalent at the critical parameter. Known double-point independence alone cannot solve it.

## 4. New finite exact results and SOS lower bounds

Using two independent constructions of the residual matrix (curvature indices vs matching coefficients), exact modular linear algebra over primes 65,521 and 1,000,003, and strictly positive integer velocity coefficients, new full-rank witnesses achieve the existing reciprocity lower bound through n=17 (previous source through n=9).

| n | Extra observers m | Minimum total angular observers / qp | Explicitly certified SOS length lower bound |
|---:|---:|---:|---:|
|4|1|5|5|
|5|3|8|7|
|6|4|10|11|
|7|7|14|14|
|8|9|17|19|
|9|12|21|24|
|10|15|25|30|
|11|19|30|36|
|12|24|36|42|
|13|28|41|50|
|14|33|47|58|
|15|39|54|66|
|16|45|61|75|
|17|51|68|85|

The third column is unconditional by Theorem A, including arbitrary observer-direction protocols. A nonzero modular minor implies a nonzero rational minor; the lower rank bound is real and universal. Exact witnesses and seeds are in the replay logs. Independent second matching-coordinate replay covers n=4..14. These checks verify the critical maximal-rank instances, not the full Iarrobino–Kanev conjecture.

The SOS consequence is classical in mechanism, but is useful and explicit here: take the actual real projective observer points and a rational basis u_1,...,u_b of the quadrics through them. The quartic F=Σ u_i² has sum-of-squares length exactly b=N−C(n). Any SOS representation must use quadrics each vanishing at these real points because a sum of squares vanishes there. In that vector space its Gram matrix must equal identity, since the multiplication map has zero kernel by the compass certificate. Therefore at least b terms are required and b suffice. This constructs exact certified lower examples for the quartic Pythagoras number; not a statement that the worldwide best known bound is improved in every dimension.

**Correction and precise suspected defect.** The earlier General Compass narrative said rank increments saturate reciprocity until saturation, but its n=7 witness already gives 68 rather than expected 69 at m=6. I checked nine independent seeds and the second field, all with rank68; exact rational nullspace for one positive integer configuration has dimension two and both vectors multiply to zero. Thus for these explicit configurations the earlier statement is false. This may indicate a further generic squared-ideal defect at 13 points in P^6; samples are not a symbolic upper-bound proof and do not refute the generic conjecture. The minimal complete m=7 is unaffected. This is a focused open algebraic obstruction worth pursuing, not a claim of proof by random failures.

## 5. All-size constructive upper bound beating independent pair-sum acquisition

Let B(n) be a constructive number of additional observers after the n original independent velocities. Partition the coordinate directions into two nearly equal halves A,B of sizes a,b. First observe u_i+u_j for each cross pair i∈A,j∈B. This uses ab observations. Every mixed four-set (3+1 or 2+2) has chosen edges in at least two complementary matchings, so its two curvature coefficients are recovered independently by the pair-sum test. The only unknown four-distinct components are now wholly inside one half or the other.

Simultaneously run the recursive additional-observer schedules for the two halves: at each step sum their chosen future timelike vectors (or use just one if the other has finished). Within each half's Jacobi output, cross contributions are already known and can be subtracted; the remaining readings depend exactly on that half's own unresolved coefficients, with no contribution from the other half's wholly internal four-sets. This gives
  B(n) <= floor(n²/4)+max(B(floor(n/2)), B(ceil(n/2))).
Use B(1..3)=0 and any certified finite optimal values for larger base cases, and recursively balance splits. The count is at most n²/3+O(n) by summing the squared halved sizes; all chosen velocities are explicit positive sums of basis timelike vectors. This is separate from the pair-sums-only optimum binom(n,2)−ex(n,C4)~n²/2, because the combined observers share the late within-block work. Consequently
  ((1−1/√3)/2)n²+O(n) ≤ C(n) ≤ n²/3+O(n).
The lower leading coefficient remains potentially sharp; the exact all-size equality is precisely the critical square-ideal problem above. The bound gives a deterministic all-size observing construction, not a statistical generic-rank extrapolation.

## 6. What this means for Obelisk's first principles

The five-velocity result now becomes an inverse problem with an exact established algebraic invariant and a concrete bridge to quartic positive representations. It supplies explicit forced distinctions not derivable from individual scalar entropy or arbitrary record rank. It does **not** silently supply Euclidean/Hilbert geometry to the original primitives: the Lorentzian calibrated Jacobi contract is still an assumption inherited from the original compass. The separate L2/L3 motion/purity/connectivity definitions cannot be identified with these observer counts or SOS length; a physical law must map measured field/configuration to those original components. In particular, constant-curvature calibration requires the one scalar beyond angular observations, and the cross-observer resource reciprocity cannot be removed by a coordinate choice. Exact declaration of measurement access and the common event remains essential, consistent with the latest native causal-source results.

Replay: compass_extension.cpp (n10..14), compass_extension_range.cpp (n15..17, completed witnesses in output), compass_veronese_check.cpp (second coordinate construction), compass_rank7_defect.py (exact rational defect example). No Lean proof or physical execution claimed. Worldwide novelty of the correspondence and finite cases requires specialist review; the named algebraic background and prior quadrics and SOS techniques are explicitly credited.

## compass_extension.cpp

```
#include <bits/stdc++.h>
using namespace std;const int P=65521;
int power(int x,int k){int y=1;while(k){if(k&1)y=(uint64_t)y*x%P;x=(uint64_t)x*x%P;k>>=1;}return y;}
int main(int argc,char**argv){for(int n=10;n<=atoi(argv[1]);n++){
 vector<array<int,4>> q;map<array<int,4>,int> idx;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){idx[{i,j,k,l}]=2*q.size();q.push_back({i,j,k,l});}
 int M=2*q.size(),c=n*(n-3)/2,min=1;while(min*c-min*(min-1)/2<M)min++;
 vector<vector<int>> basis(M);int rank=0;uint32_t seed=20270102+n;
 vector<vector<int>> vlist;vector<int> ranks;
 for(int t=0;t<min+4&&rank<M;t++){vector<int>v(n);for(int&i:v){seed=1664525*seed+1013904223;i=1+seed%97;}vlist.push_back(v);
  for(int j=0;j<n;j++)for(int k=j+1;k<n;k++){
   vector<int>row(M);for(int i=0;i<n;i++)for(int l=0;l<n;l++){
    if(i==j||i==k||i==l||j==k||j==l||k==l)continue;
    int a=i,b=j,d=l,e=k,sg=1;if(a>b){swap(a,b);sg=-sg;}if(d>e){swap(d,e);sg=-sg;}if(a>d){swap(a,d);swap(b,e);}
    array<int,4> s={a,b,d,e};sort(s.begin(),s.end());int z=idx[s],val=sg*v[i]*v[l];if(b==s[1])row[z]+=val;else if(b==s[2]){row[z]+=val;row[z+1]+=val;}else row[z+1]+=val;
   }
   for(int&x:row)x=(x%P+P)%P;
   for(int i=0;i<M;i++)if(row[i]){
    if(basis[i].empty()){int inv=power(row[i],P-2);for(int k=i;k<M;k++)row[k]=(uint64_t)row[k]*inv%P;basis[i]=move(row);rank++;break;}
    int a=row[i];auto &b=basis[i];row[i]=0;
    for(int k=i+1;k<M;k++){int z=(uint64_t)a*b[k]%P;row[k]-=z;if(row[k]<0)row[k]+=P;}
   }
  }
  ranks.push_back(rank);
 }
 cout<<"n="<<n<<" M="<<M<<" lower="<<min<<" achieved="<<vlist.size()<<" ranks=";
 for(auto x:ranks)cout<<x<<",";cout<<" seed="<<20270102+n<<" prime="<<P<<endl;
 for(auto v:vlist){for(auto x:v)cout<<x<<",";cout<<";";}cout<<endl;
 }}

```

## compass_extension_range.cpp

```
#include <bits/stdc++.h>
using namespace std;const int P=65521;
int power(int x,int k){int y=1;while(k){if(k&1)y=(uint64_t)y*x%P;x=(uint64_t)x*x%P;k>>=1;}return y;}
int main(int argc,char**argv){for(int n=atoi(argv[2]);n<=atoi(argv[1]);n++){
 vector<array<int,4>> q;map<array<int,4>,int> idx;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){idx[{i,j,k,l}]=2*q.size();q.push_back({i,j,k,l});}
 int M=2*q.size(),c=n*(n-3)/2,min=1;while(min*c-min*(min-1)/2<M)min++;
 vector<vector<int>> basis(M);int rank=0;uint32_t seed=20270102+n;
 vector<vector<int>> vlist;vector<int> ranks;
 for(int t=0;t<min+4&&rank<M;t++){vector<int>v(n);for(int&i:v){seed=1664525*seed+1013904223;i=1+seed%97;}vlist.push_back(v);
  for(int j=0;j<n;j++)for(int k=j+1;k<n;k++){
   vector<int>row(M);for(int i=0;i<n;i++)for(int l=0;l<n;l++){
    if(i==j||i==k||i==l||j==k||j==l||k==l)continue;
    int a=i,b=j,d=l,e=k,sg=1;if(a>b){swap(a,b);sg=-sg;}if(d>e){swap(d,e);sg=-sg;}if(a>d){swap(a,d);swap(b,e);}
    array<int,4> s={a,b,d,e};sort(s.begin(),s.end());int z=idx[s],val=sg*v[i]*v[l];if(b==s[1])row[z]+=val;else if(b==s[2]){row[z]+=val;row[z+1]+=val;}else row[z+1]+=val;
   }
   for(int&x:row)x=(x%P+P)%P;
   for(int i=0;i<M;i++)if(row[i]){
    if(basis[i].empty()){int inv=power(row[i],P-2);for(int k=i;k<M;k++)row[k]=(uint64_t)row[k]*inv%P;basis[i]=move(row);rank++;break;}
    int a=row[i];auto &b=basis[i];row[i]=0;
    for(int k=i+1;k<M;k++){int z=(uint64_t)a*b[k]%P;row[k]-=z;if(row[k]<0)row[k]+=P;}
   }
  }
  ranks.push_back(rank);
 }
 cout<<"n="<<n<<" M="<<M<<" lower="<<min<<" achieved="<<vlist.size()<<" ranks=";
 for(auto x:ranks)cout<<x<<",";cout<<" seed="<<20270102+n<<" prime="<<P<<endl;
 for(auto v:vlist){for(auto x:v)cout<<x<<",";cout<<";";}cout<<endl;
 }}

```

## compass_veronese_check.cpp

```
#include <bits/stdc++.h>
using namespace std;const int P=1000003;
int power(int x,int k){int y=1;while(k){if(k&1)y=(uint64_t)y*x%P;x=(uint64_t)x*x%P;k>>=1;}return y;}
int main(int argc,char**argv){for(int n=atoi(argv[1]);n<=atoi(argv[2]);n++){
 vector<array<int,4>> qs;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)qs.push_back({a,b,c,d});int M=2*qs.size(),c=n*(n-3)/2,need=1;while(need*c-need*(need-1)/2<M)need++;
 vector<pair<int,int>> ep;map<pair<int,int>,int> idx;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){idx[{a,b}]=ep.size();ep.emplace_back(a,b);}
 vector<vector<int>> basis(M);int rank=0;uint32_t seed=876311+n+(argc>3?atoi(argv[3]):0);
 for(int t=0;t<need;t++){
  vector<int>v(n);for(int&i:v){seed=1664525*seed+1013904223;i=1+seed%127;}
  vector<vector<int>> rows(ep.size(),vector<int>(M));
  for(int j=0;j<(int)qs.size();j++){auto [a,b,c,d]=qs[j];auto set=[&](int u,int v0,int x,int y,int A,int C){
    int i=idx[{u,v0}],k=idx[{x,y}];rows[i][2*j]+=A*v[x]*v[y];rows[i][2*j+1]+=C*v[x]*v[y];rows[k][2*j]+=A*v[u]*v[v0];rows[k][2*j+1]+=C*v[u]*v[v0];
   };set(a,b,c,d,1,2);set(a,c,b,d,1,-1);set(a,d,b,c,-2,-1);}
  for(auto &row:rows){for(int&x:row)x=(x%P+P)%P;for(int i=0;i<M;i++)if(row[i]){if(basis[i].empty()){int inv=power(row[i],P-2);for(int j=i;j<M;j++)row[j]=(uint64_t)row[j]*inv%P;basis[i]=move(row);rank++;break;}int a=row[i];auto &b=basis[i];row[i]=0;for(int j=i+1;j<M;j++){row[j]-=(uint64_t)a*b[j]%P;if(row[j]<0)row[j]+=P;}}}
  cout<<rank<<",";
 }
 cout<<"n="<<n<<" residual="<<M<<" extra="<<need<<" rank="<<rank<<" seed="<<876311+n+(argc>3?atoi(argv[3]):0)<<" prime="<<P<<endl;
 }}

```

## compass_rank7_defect.py

```
from itertools import combinations
from sympy import Matrix
import json
n=7;seed=876311+n;Q=list(combinations(range(n),4));E=list(combinations(range(n),2));idx={p:i for i,p in enumerate(E)};rows=[];vs=[]
for k in range(6):
 v=[]
 for i in range(n):seed=(1664525*seed+1013904223)&0xffffffff;v.append(1+seed%127)
 vs.append(v)
 R=[[0]*(2*len(Q)) for _ in E]
 for j,(a,b,c,d) in enumerate(Q):
  for ij,kl,A,C in [((a,b),(c,d),1,2),((a,c),(b,d),1,-1),((a,d),(b,c),-2,-1)]:
   for p,q in [(ij,kl),(kl,ij)]:
    R[idx[p]][2*j]+=A*v[q[0]]*v[q[1]];R[idx[p]][2*j+1]+=C*v[q[0]]*v[q[1]]
 rows+=R
M=Matrix(rows);null=M.nullspace();assert len(null)==2
assert all(M*x==Matrix.zeros(M.rows,1) for x in null)
print(json.dumps({'n':n,'extra':6,'rational_rank':M.cols-len(null),'nullity':len(null),'expected_reciprocity_rank':69,'velocities':vs},indent=2))

```

## compass_extension.out

```
n=10 M=420 lower=15 achieved=15 ranks=35,69,102,134,165,195,224,252,279,305,330,354,377,399,420, seed=20270112 prime=65521
70,51,71,41,71,19,2,86,83,43,;64,63,40,63,13,78,23,2,24,27,;49,89,38,16,6,13,24,77,51,77,;87,34,14,47,26,54,21,25,52,66,;56,88,6,61,37,32,38,90,87,28,;40,94,89,6,41,20,91,84,52,5,;23,13,10,92,3,75,89,40,67,62,;91,92,35,94,2,79,2,3,67,51,;97,29,50,22,63,17,20,62,21,51,;91,95,86,1,92,12,79,53,30,1,;86,84,21,69,65,67,72,9,86,62,;77,87,96,90,63,7,73,83,22,38,;69,58,53,35,94,62,30,6,26,78,;47,24,40,55,3,39,96,56,78,10,;71,10,36,42,63,25,31,85,85,43,;
n=11 M=660 lower=19 achieved=19 ranks=44,87,129,170,210,249,287,324,360,395,429,462,494,525,555,584,612,639,660, seed=20270113 prime=65521
75,5,74,55,58,58,48,59,32,24,95,;5,96,68,87,1,48,60,63,81,23,67,;47,67,55,33,93,38,85,21,82,7,35,;59,61,78,45,34,58,89,88,64,45,93,;48,2,30,86,88,26,87,44,5,59,12,;81,14,96,8,72,61,5,11,4,39,75,;50,77,10,30,1,95,65,50,73,10,64,;91,96,5,48,25,80,72,73,49,19,11,;63,56,68,12,18,19,34,50,54,63,91,;27,87,79,61,64,73,3,40,63,46,41,;6,96,40,92,93,31,1,71,31,56,40,;89,71,89,8,67,72,76,58,60,81,42,;39,53,81,15,97,72,11,15,49,45,9,;46,71,6,5,77,57,87,23,86,54,84,;89,71,42,77,54,6,13,60,63,60,61,;78,75,26,75,76,26,4,28,69,36,82,;89,23,54,66,41,92,17,65,35,23,45,;55,4,76,84,21,51,65,59,18,4,76,;7,75,92,32,81,12,64,65,42,44,53,;
n=12 M=990 lower=24 achieved=24 ranks=54,107,159,210,260,309,357,404,450,495,539,582,624,665,705,744,782,819,855,890,924,957,989,990, seed=20270114 prime=65521
80,56,42,69,10,97,59,32,43,40,91,9,;55,73,64,56,38,21,40,38,59,10,21,21,;42,18,30,34,84,97,15,77,21,36,96,40,;69,43,29,50,23,40,49,63,94,69,84,82,;89,24,37,91,18,15,80,80,34,46,61,77,;37,59,12,13,40,75,11,79,15,60,70,36,;33,68,82,3,91,47,28,56,61,21,75,87,;48,81,18,92,70,26,10,26,47,37,73,88,;29,11,20,53,53,39,4,94,46,1,43,20,;41,20,67,43,81,32,26,55,88,59,5,74,;11,23,89,46,19,37,17,84,90,7,80,60,;3,51,62,26,63,53,41,82,89,18,44,15,;17,22,76,69,64,34,81,59,64,43,17,79,;24,47,6,43,74,90,28,14,33,75,89,57,;86,96,18,82,88,53,29,34,17,33,54,19,;29,15,86,53,22,76,87,19,54,64,41,62,;15,30,42,6,50,41,21,13,75,40,13,16,;49,14,82,34,5,60,14,34,66,16,48,51,;16,61,10,3,3,67,24,21,41,70,13,13,;53,16,79,19,53,43,84,53,9,1,75,93,;88,35,95,94,24,64,59,48,89,10,44,42,;55,79,14,6,21,2,14,84,36,88,28,14,;71,10,6,85,4,88,91,18,17,72,17,92,;46,5,46,63,75,78,86,2,67,70,60,45,;
n=13 M=1430 lower=28 achieved=28 ranks=65,129,192,254,315,375,434,492,549,605,660,714,767,819,870,920,969,1017,1064,1110,1155,1199,1242,1284,1325,1365,1404,1430, seed=20270115 prime=65521
85,72,10,83,59,74,8,5,89,56,25,13,14,;78,6,76,63,79,17,30,95,85,92,72,29,38,;64,92,83,41,10,15,7,13,96,64,31,52,97,;11,90,16,88,95,8,39,76,78,90,84,84,41,;93,6,51,44,54,58,79,47,75,51,13,22,76,;13,7,19,20,90,42,39,1,86,91,93,56,3,;57,45,74,17,8,40,58,16,17,41,15,93,84,;40,76,55,50,64,66,21,46,79,54,34,9,27,;19,96,46,39,36,96,93,52,25,34,56,17,16,;47,14,92,79,19,10,3,65,42,59,57,25,86,;17,43,2,49,43,2,29,69,71,87,67,88,79,;19,60,3,50,61,71,16,42,94,12,64,7,52,;6,17,55,80,3,23,90,30,40,72,6,88,62,;81,10,63,51,72,84,83,77,78,54,34,17,35,;23,76,71,32,94,80,69,17,95,41,76,30,60,;91,96,68,35,83,58,83,7,82,34,60,25,86,;54,82,13,48,17,85,49,86,15,79,86,5,13,;49,92,38,93,44,53,77,17,92,84,33,68,52,;21,28,74,42,63,95,76,97,44,50,48,43,29,;75,59,34,63,61,94,39,28,6,53,32,84,97,;11,6,48,81,25,53,63,39,47,59,13,6,87,;6,21,78,6,8,15,56,79,43,52,3,33,85,;67,70,27,80,76,25,46,53,8,44,8,26,21,;22,97,87,23,10,95,40,25,13,24,10,8,69,;97,92,97,53,48,10,54,25,69,83,70,90,36,;19,13,92,40,61,21,14,27,2,27,92,2,72,;45,75,84,45,82,22,9,88,57,86,8,92,16,;85,49,90,15,3,62,9,96,61,61,88,47,7,;
n=14 M=2002 lower=33 achieved=33 ranks=77,153,228,302,375,447,518,588,657,725,792,858,923,987,1050,1112,1173,1233,1292,1350,1407,1463,1518,1572,1625,1677,1728,1778,1827,1875,1922,1968,2002, seed=20270116 prime=65521
90,26,13,97,46,16,54,75,3,72,21,52,70,83,;80,34,88,40,56,84,69,28,4,26,16,23,36,53,;82,82,40,85,90,25,34,88,55,61,68,69,25,89,;92,30,54,9,68,12,56,82,34,88,9,59,57,43,;74,8,35,17,16,8,14,31,15,13,65,56,25,23,;14,77,31,42,3,24,21,56,86,96,87,13,38,55,;68,48,51,87,22,1,26,54,70,11,89,5,41,66,;72,8,20,91,49,57,89,32,49,93,31,75,57,61,;66,36,86,41,6,35,85,75,50,50,63,22,76,12,;4,30,22,68,51,61,63,47,24,75,30,50,39,92,;45,61,17,23,6,81,59,53,43,60,38,67,22,23,;94,25,85,49,7,20,64,53,90,81,12,69,20,22,;38,66,2,44,14,56,42,35,5,88,54,84,5,55,;92,64,58,85,39,44,84,5,52,82,40,30,43,79,;45,95,84,21,41,29,1,86,54,9,65,41,68,7,;12,62,65,92,50,24,76,35,65,7,23,31,28,55,;48,53,93,44,78,71,89,12,48,26,55,38,77,83,;86,62,2,62,28,6,37,22,61,5,29,58,47,18,;36,34,42,41,85,27,22,13,83,56,6,51,76,34,;23,90,55,30,32,29,60,2,60,64,63,73,81,84,;21,43,18,4,96,3,74,95,12,96,65,28,69,47,;63,38,64,1,46,61,63,37,56,82,33,9,96,17,;42,93,51,23,24,44,72,87,15,28,23,23,12,96,;29,82,66,3,58,16,83,91,8,35,61,4,79,50,;42,81,92,74,69,70,18,80,10,94,73,88,10,87,;57,96,8,59,77,57,36,42,46,74,37,16,75,78,;77,45,81,95,2,5,26,69,12,70,84,74,40,46,;70,93,48,38,7,80,43,8,6,34,5,15,48,56,;78,30,86,71,75,92,74,41,88,1,73,43,86,43,;18,37,8,93,49,73,16,77,27,12,59,3,39,72,;90,2,78,38,5,32,11,9,1,54,94,45,75,8,;42,77,50,79,48,31,37,81,22,43,28,24,39,6,;29,25,33,57,49,72,81,18,32,5,5,90,71,46,;

```

## compass_extension_15_17.out

```
n=15 M=2730 lower=39 achieved=39 ranks=90,179,267,354,440,525,609,692,774,855,935,1014,1092,1169,1245,1320,1394,1467,1539,1610,1680,1749,1817,1884,1950,2015,2079,2142,2204,2265,2325,2384,2442,2499,2555,2610,2664,2717,2730, seed=20270117 prime=65521
95,77,78,14,95,55,65,48,49,88,52,56,29,88,57,;54,16,1,33,41,8,6,75,77,3,43,70,14,81,61,;35,58,76,2,34,15,79,8,39,30,57,3,34,97,65,;76,25,8,57,80,46,73,22,15,28,7,94,20,88,22,;89,62,15,40,16,13,26,93,65,88,21,80,96,60,74,;17,48,12,18,50,38,71,68,70,43,80,50,36,29,68,;65,68,2,29,66,43,16,76,1,34,21,86,54,52,62,;30,17,50,26,54,83,8,10,38,19,65,31,23,94,93,;21,81,81,76,25,17,46,38,54,50,85,79,62,45,5,;86,93,66,69,97,85,34,52,89,14,62,33,80,50,7,;96,40,32,44,84,95,5,19,56,57,28,48,55,35,19,;66,34,88,49,51,91,25,74,40,97,84,30,36,54,2,;90,75,64,87,10,41,46,70,37,55,9,61,4,92,61,;67,91,60,1,91,24,72,92,55,39,55,8,93,20,64,;46,14,16,64,51,59,75,53,44,9,95,13,61,72,3,;27,71,46,7,50,94,26,63,35,89,13,45,62,74,29,;25,27,74,59,61,1,31,67,96,20,31,72,40,29,91,;76,82,22,92,88,58,71,61,21,30,77,80,79,1,36,;86,17,95,95,64,50,85,76,15,15,25,43,19,67,97,;18,46,23,94,50,54,93,57,41,21,94,23,11,9,3,;29,49,27,57,68,40,70,56,25,79,32,39,48,93,47,;86,79,46,89,21,87,74,85,12,61,49,6,37,29,86,;57,91,95,68,34,8,82,55,42,11,54,95,86,41,11,;65,54,55,47,82,1,10,64,28,7,49,10,75,93,25,;75,41,6,17,52,95,91,19,1,67,93,40,69,38,67,;15,29,50,76,25,65,25,62,61,72,30,42,25,10,33,;16,96,7,94,26,81,90,54,29,79,86,63,65,36,71,;12,69,82,1,36,68,40,57,57,81,69,35,2,36,41,;58,27,4,35,72,34,47,13,14,1,81,36,60,63,68,;21,14,90,37,5,68,40,63,83,12,69,67,33,26,58,;6,1,96,25,40,2,10,5,77,37,44,19,9,28,16,;15,92,76,88,42,31,54,58,38,40,95,70,14,51,5,;30,46,78,97,46,61,28,90,59,83,97,44,7,24,39,;60,91,24,15,50,75,30,78,17,68,43,56,45,91,31,;97,36,41,68,72,95,4,95,68,34,82,47,42,50,48,;56,50,31,43,96,45,80,28,10,2,30,84,54,17,62,;70,65,97,79,70,3,76,84,11,21,84,84,52,93,22,;37,59,58,5,41,97,6,84,9,77,39,87,65,62,10,;4,12,83,53,46,43,75,38,23,18,88,82,80,62,17,;
n=16 M=3640 lower=45 achieved=45 ranks=104,207,309,410,510,609,707,804,900,995,1089,1182,1274,1365,1455,1544,1632,1719,1805,1890,1974,2057,2139,2220,2300,2379,2457,2534,2610,2685,2759,2832,2904,2975,3045,3114,3182,3249,3315,3380,3444,3507,3569,3630,3640, seed=20270118 prime=65521
3,31,46,28,47,94,14,21,60,7,48,60,85,93,34,12,;41,59,10,95,44,46,49,31,87,28,42,10,18,5,65,31,;62,14,69,39,6,17,10,88,27,76,38,32,76,46,17,4,;58,43,93,23,35,68,96,6,17,67,9,89,30,54,16,14,;52,48,84,33,70,21,90,21,64,78,83,45,13,65,47,4,;51,67,1,23,53,15,49,20,71,38,42,82,31,47,8,81,;88,86,27,95,22,46,94,82,35,28,20,7,83,33,47,17,;51,40,49,89,21,11,6,14,89,77,2,33,36,84,88,11,;86,94,84,97,26,43,83,62,94,47,2,5,63,7,25,93,;57,78,7,72,57,86,57,75,77,3,12,6,84,86,8,94,;54,78,20,86,88,63,83,22,25,71,83,6,37,24,55,36,;90,46,54,52,78,95,1,13,94,32,88,34,52,43,63,5,;65,92,79,55,40,87,50,29,7,80,86,59,24,4,48,83,;69,86,45,28,64,71,52,32,74,71,23,73,8,92,32,89,;55,1,14,13,68,29,2,40,78,9,26,23,13,6,97,93,;48,89,58,50,50,15,1,94,66,44,50,29,79,24,8,14,;17,52,65,4,33,86,19,88,81,58,40,33,9,7,8,40,;68,29,68,36,45,79,81,8,29,43,82,68,63,33,53,48,;44,66,8,96,80,35,76,88,79,83,34,42,92,61,95,32,;6,9,44,95,43,3,13,55,10,45,57,23,46,2,58,19,;30,87,44,4,91,33,51,58,72,81,44,15,32,70,86,63,;25,64,54,45,39,23,57,64,47,36,70,22,49,15,42,21,;23,94,69,41,46,46,43,38,51,4,34,88,27,13,66,75,;97,32,63,73,91,6,50,18,53,54,82,54,20,74,20,7,;4,52,78,16,15,86,81,74,68,96,28,56,8,16,46,20,;22,63,57,64,56,16,23,65,29,76,87,42,1,2,3,29,;46,1,33,72,26,52,27,32,42,36,83,52,62,45,68,62,;45,56,94,97,75,4,61,41,37,96,7,61,93,17,95,60,;58,91,76,42,46,13,34,83,50,40,17,19,79,89,3,14,;61,55,59,11,96,29,90,95,6,55,18,31,41,96,70,83,;41,62,60,58,70,84,53,16,71,96,42,17,78,47,17,60,;22,82,60,76,60,37,90,21,93,97,3,16,2,64,59,64,;26,55,96,74,51,65,70,57,40,50,34,83,67,54,8,41,;61,40,40,58,68,47,41,85,50,92,29,30,6,44,84,41,;4,65,25,87,40,4,55,58,23,21,34,72,59,4,2,37,;31,12,6,92,55,89,82,12,59,78,72,91,10,50,74,70,;31,92,43,13,46,14,21,9,85,40,38,10,21,89,21,41,;63,51,21,92,81,45,53,26,64,48,63,8,92,41,16,50,;26,25,84,32,52,68,62,73,18,50,48,40,49,31,13,91,;89,37,80,58,67,37,50,74,70,66,63,25,9,80,87,30,;35,84,14,84,26,80,16,12,9,46,21,18,77,17,89,76,;9,84,48,60,5,4,72,12,81,46,96,37,97,86,2,61,;2,87,81,20,69,45,4,71,7,59,44,41,63,20,30,62,;9,28,5,87,4,55,40,36,92,16,52,83,37,55,62,88,;95,16,42,25,11,31,15,40,57,40,8,94,94,55,71,20,;
n=17 M=4760 lower=51 achieved=51 ranks=119,237,354,470,585,699,812,924,1035,1145,1254,1362,1469,1575,1680,1784,1887,1989,2090,2190,2289,2387,2484,2580,2675,2769,2862,2954,3045,3135,3224,3312,3399,3485,3570,3654,3737,3819,3900,3980,4059,4137,4214,4290,4365,4439,4512,4584,4655,4725,4760, seed=20270119 prime=65521
8,82,49,42,34,71,25,91,9,23,79,2,44,1,11,32,66,;20,84,52,18,86,58,82,74,48,76,68,17,81,60,4,48,88,;7,63,30,26,78,49,59,52,42,2,25,16,9,97,24,41,43,;70,48,24,67,5,37,79,62,59,68,11,17,23,88,48,80,35,;75,51,62,24,94,34,92,38,40,21,76,55,64,63,31,38,28,;47,48,66,78,43,81,96,60,65,82,22,63,34,53,24,85,41,;2,15,8,61,23,26,78,47,73,26,92,42,17,51,11,96,77,;94,60,11,20,87,47,89,33,19,21,76,21,18,25,6,64,73,;60,28,32,72,6,77,60,62,3,59,78,64,64,33,18,48,87,;24,2,76,66,56,57,34,18,11,82,40,95,60,97,53,1,56,;75,84,97,43,13,85,18,56,54,67,66,18,70,1,81,85,33,;95,5,93,20,81,29,57,62,43,86,17,64,64,87,26,80,28,;44,50,88,38,21,11,79,77,15,43,53,67,38,89,64,75,18,;74,65,71,72,10,54,77,32,8,7,54,58,18,60,95,78,47,;23,60,71,54,42,6,74,91,33,24,71,68,34,48,83,19,57,;14,49,47,3,17,8,4,74,93,97,39,97,84,52,75,27,28,;6,25,72,22,67,47,50,36,68,43,48,69,29,48,60,73,29,;20,94,64,68,64,69,47,38,58,59,81,23,73,31,69,6,75,;18,37,61,86,56,71,34,94,32,22,48,20,27,17,8,3,3,;93,24,17,34,79,18,14,31,71,66,37,41,83,3,38,4,79,;24,83,90,25,48,7,51,24,86,10,83,67,79,63,34,33,20,;79,90,86,27,29,62,62,2,28,76,96,96,94,95,44,51,71,;33,21,42,58,88,83,72,26,75,50,33,74,17,7,20,42,14,;52,32,63,65,66,23,40,1,58,20,28,49,57,6,82,74,13,;22,19,44,9,42,44,57,86,22,97,92,6,91,77,15,29,12,;73,22,56,75,89,20,88,30,49,23,41,4,77,85,15,68,55,;48,4,77,97,26,87,55,27,49,48,93,63,90,32,28,40,89,;63,52,97,94,97,9,95,88,8,69,16,52,4,51,37,93,64,;74,19,27,64,52,78,42,81,59,72,16,4,48,74,84,52,17,;70,92,95,15,43,70,67,45,79,5,87,83,54,12,22,45,62,;83,92,73,42,85,18,1,70,37,80,60,88,26,81,86,52,63,;51,17,19,35,36,46,84,80,8,51,95,41,60,74,23,71,38,;35,30,71,90,69,84,61,32,91,81,11,72,59,12,34,68,62,;18,25,43,68,42,77,56,91,49,43,38,96,47,40,97,84,49,;63,8,39,43,94,53,21,57,88,75,37,46,72,6,54,1,93,;57,24,25,88,33,87,93,20,68,56,18,79,35,64,37,11,30,;27,34,62,70,33,9,49,4,69,86,1,88,91,46,55,74,97,;34,63,57,32,75,51,29,49,44,69,70,21,65,35,80,23,38,;5,43,31,59,35,95,90,59,81,73,66,11,83,20,61,69,31,;85,1,61,1,25,40,96,63,26,9,92,80,55,39,35,61,81,;55,97,89,60,80,46,92,75,12,3,77,77,92,24,57,2,11,;25,68,59,82,78,92,12,36,16,67,3,93,4,67,8,41,45,;48,65,91,96,91,8,5,60,45,31,54,21,29,44,91,62,50,;33,71,56,68,7,91,19,52,34,85,12,63,88,18,8,47,70,;61,59,16,9,5,54,68,29,81,14,73,92,61,35,35,4,18,;83,21,19,4,55,83,29,61,90,63,71,43,26,15,39,70,9,;39,85,15,52,87,8,30,80,41,17,71,60,72,95,6,83,83,;77,79,36,17,28,11,74,71,50,72,39,12,21,49,77,27,8,;81,79,11,72,55,39,77,76,27,64,50,29,4,45,73,88,46,;42,83,28,36,55,65,89,89,81,86,34,63,1,81,64,71,91,;59,26,41,55,24,39,76,87,40,53,26,77,52,42,4,6,1,;

```

## compass_veronese_check.out

```
2,n=4 residual=2 extra=1 rank=2 seed=876315 prime=1000003
5,9,10,n=5 residual=10 extra=3 rank=10 seed=876316 prime=1000003
9,17,24,30,n=6 residual=30 extra=4 rank=30 seed=876317 prime=1000003
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876318 prime=1000003
20,39,57,74,90,105,119,132,140,n=8 residual=140 extra=9 rank=140 seed=876319 prime=1000003
27,53,78,102,125,147,168,188,207,225,242,252,n=9 residual=252 extra=12 rank=252 seed=876320 prime=1000003
35,69,102,134,165,195,224,252,279,305,330,354,377,399,420,n=10 residual=420 extra=15 rank=420 seed=876321 prime=1000003
44,87,129,170,210,249,287,324,360,395,429,462,494,525,555,584,612,639,660,n=11 residual=660 extra=19 rank=660 seed=876322 prime=1000003
54,107,159,210,260,309,357,404,450,495,539,582,624,665,705,744,782,819,855,890,924,957,989,990,n=12 residual=990 extra=24 rank=990 seed=876323 prime=1000003
65,129,192,254,315,375,434,492,549,605,660,714,767,819,870,920,969,1017,1064,1110,1155,1199,1242,1284,1325,1365,1404,1430,n=13 residual=1430 extra=28 rank=1430 seed=876324 prime=1000003
77,153,228,302,375,447,518,588,657,725,792,858,923,987,1050,1112,1173,1233,1292,1350,1407,1463,1518,1572,1625,1677,1728,1778,1827,1875,1922,1968,2002,n=14 residual=2002 extra=33 rank=2002 seed=876325 prime=1000003

```

## compass_rank7_defect.out

```
{
  "n": 7,
  "extra": 6,
  "rational_rank": 68,
  "nullity": 2,
  "expected_reciprocity_rank": 69,
  "velocities": [
    [
      6,
      5,
      79,
      55,
      70,
      100,
      13
    ],
    [
      35,
      8,
      19,
      115,
      73,
      98,
      64
    ],
    [
      114,
      90,
      58,
      79,
      8,
      28,
      123
    ],
    [
      29,
      113,
      24,
      118,
      96,
      61,
      44
    ],
    [
      8,
      109,
      50,
      79,
      124,
      80,
      107
    ],
    [
      76,
      12,
      101,
      102,
      34,
      82,
      16
    ]
  ]
}

```

## compass_rank7_multiseed.out

```
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876318 prime=1000003
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876319 prime=1000003
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876320 prime=1000003
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876321 prime=1000003
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876322 prime=1000003
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876323 prime=1000003
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876324 prime=1000003
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876325 prime=1000003
14,27,39,50,60,68,70,n=7 residual=70 extra=7 rank=70 seed=876326 prime=1000003

```
