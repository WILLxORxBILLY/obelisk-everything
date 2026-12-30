# 2. A global obstruction for bounded verifiers

[Omission contract](../bridge/OMISSION.md#21-hypotheses) · [Report 04 theorem](../sensitivity/FIBRE.md) · [Slot arithmetic](Slots.lean) · [Concrete guards](native/README.md)

## 2.1 Quantifiers

Fix $m\ge2$ and assume $\mathrm{NP}\ne\mathrm{coNP}$. An [intermediate minimum endpoint](../witness/TOTAL.md#12-excluding-total-validity-histories-under-an-intermediate-minimum) suffices. The hypothesis that there is some finite bound does not suffice for this premise.

Take **one** deterministic polynomial-time verifier of polynomial-length certificates, on all ordered lists of $m$ guarded CNFs with the specified switch fixes. Whenever survival is $1^r0^{m-r}$ at least one rank in $[0,m]$ has a certificate and every certified rank differs from $r$. The verifier can inspect every bit. No assumption on nonnested lists. Let $H$ count the [gamma framed](../witness/scale/scale.py) **base list** including repetitions, with the switches implicit. Rank and proof are separate inputs. Let $s(H),w(H)$ bound paid products and exposed bits for acceptance with any particular proof and rank fixed. Use the [unrestricted original shared model](../../ALGORITHM.md) on raw bits with free affine operations and arbitrary final decoding. The implementations can depend on length, rank and fixed proof, provided they implement this one verifier. Also covered is a record mediating all checks, even when the final decoder takes the proof.

**Interval theorem.** There are increasing $N_j$ and $\epsilon_j\to0$ such that at **every integer** $H\in[N_j,N_j^j]$,
$$
 w(H)\ge1,\qquad s(H)+w(H)\ \ge\ (1-\epsilon_j)H/(m-1).
$$
In particular this rules out a fixed multiplicative saving on any polynomially dense set of lengths (some fixed $k$ with a member in every sufficiently large $[N,N^k]$). For an acceptance output with no free decoding gate, $s\ge d-1$ below. A bounded fan-in $b\ge2$ circuit with one Boolean output, counting **all** internal gates, has size at least $(d-1)/(b-1)$ and depth at least $\lceil\log_b d\rceil$, since at least $d$ independent inputs influence it. For the size bound, the connected output cone with $g$ gates and $l$ inputs needs $g+l-1\le bg$ edges. For AND/NOT circuits we already have the AND bound.

This is a conditional obstruction to a **global** verifier subject to these bounds. Proofs and ranks witnessing the lower bound can depend on $H$. There is no upper bound on gaps between intervals. The result permits polynomial size, large width, or large numbers of products. It places no such restriction on an unrelated panel, a verifier given precomputed nonlinear features, or arbitrary representations of the formula.

## 2.2 Extract nearly all bits of a literal

Use an ordered dense-variable source $G$ of plain bit length $n$, with $v$ occurring variables, $C$ clauses and lengths $\ell_i$. Keep both signs, order, repetitions and tautologies. Dense renaming preserves satisfiability in polynomial time. Put $p$ equal to the smallest odd integer at least $\lceil\log_2(n+3)\rceil$ and $q=p+2$. For a masked component, use $2^{p+1}$ variables **after guarding**. Indices 0 and 1 are prefix $x$ and switch $s$. The old indices start at 2. The upper half consists of fresh $z_u$ at index $2^p+u$, $0\le u<2^p$. Gaps may be unused. The new plain clauses are
$$
 (\neg z_0),\qquad \bigvee_{h=1}^t [z_{u_h}=1-e_h].
$$
The word $a=((u_h,e_h))_h$ has $d=t(p+1)$ free bits. At the origin all occurrences demand the same false literal. At every other word some occurrence can be satisfied, either by the pin itself or a freely set variable. No consistency across the other literals is required. Thus this mask is satisfiable precisely for satisfiable $G$ and $a\ne0$. [Slots.active and fixed](Slots.lean) prove the separated assignment test. The extra variables have identical domains across variants.

The guard is precisely $(x)\land\bigwedge_D(\neg s\lor D)$ and commitment adds $(s)$. Each base has only prefix 1. On a negative source, every full base assignment set is exactly $x=1,s=0$ with arbitrary other bits. Every commitment fails and has **no** answer. See [Guard.spec and survival](../witness/Guard.lean) and [Slots.invisible](Slots.lean). The varying positions are the low $p$ index bits and the complemented sign bit. The high index bit is constant. This is maximal per slot for affine variation inside plain clauses of this guard. A dimension-$q$ projection would use every signed index, including forbidden 0 and 1. Each projection therefore has dimension at most $q-1$ and dimensions add as an upper bound for the joint image. This maximality concerns only fixed slots with all other syntax fixed.

## 2.3 Every integer length in a long interval

A guarded component with $V$ total variables and plain lengths $\ell_i$ has size
$$
 g(V)+g(1)+g(C+2)+g(2)+q_V
 +\sum_i [g(\ell_i+2)+(\ell_i+1)q_V],
\quad q_V=1+\lceil\log_2 V\rceil,\quad g(a)=2\lfloor\log_2 a\rfloor+1.
$$
Here $C$ counts the plain clauses **of that component**. Add $g(m)$ for the list. Each explicit commitment adds $g(2)+q_V$ plus the change of the count header. The theorem counts neither duplicate committed lists nor proof bytes in $H$.

Use an unmasked first guard of $G$, then $m-1$ masked guards. Put fixed-count tautological padding only in component 2, using $z_0,\neg z_0$ and repetitions. Give $q+2m+2$ slots unguarded lengths 2 or 3, and $q-1$ slots lengths 5 or 6. Enlarging one adds respectively $q$ or $q+2$ bits. Indeed $g(4)=g(5)$ and $g(8)=g(7)+2$. Total base clauses are
$$m(C+1)+2(m-1)+(q+2m+2)+(q-1).$$
With shorter slots denote the framed length by $H_0(t)$. Its successive increases are at most $(m-1)(q+2)$ and
$$ H_0(t)=(m-1)tq+O_m(n\log(n+2)+\log(t+2)).$$
The declared variable count is $O(n)$, including gaps.

Fix an integer $r>2$. Set $R=(q-1)(q+2)$. For any $H$ from $H_0(n^2)+R$ through $H_0(n^r)+R$, take the largest $t$ in this range of slot counts with $H_0(t)+R\le H$. Then $R\le u=H-H_0(t)\le R+(m-1)(q+2)$. Choose $0\le b<q$ with $2b\equiv u\bmod q$ and set $a'=(u-b(q+2))/q$. Odd $q$ guarantees the residue. The bounds give $0\le a'\le q+2m+2$. Enlarge the first $a'$ and $b$ slots of the respective kinds. [Slots.rotate and pad](Slots.lean) prove this integer step. All word variants and faces have exactly this length.

## 2.4 One mark per fixed exponent

For each layout and $2\le i\le m$ use the same word on components 2 through $i$, and zero words thereafter. All faces share the identical origin. On satisfiable $G$ the surviving rank is 1 at the origin and $i$ elsewhere on face $i$. On unsatisfiable $G$ it is always zero. Mark a source if **some** allowed slot count, padding counts, face, word and certificate exclude the rank predicted for a positive source. This predicate is in NP for fixed $m,r$. Choices cost $O_{m,r}(\log(n+2))+d$ bits plus a polynomial proof in $H$, and construction and verification are polynomial since $H=O_{m,r}(n^r\log(n+2))$. Soundness puts the mark inside UNSAT. A cofinite cover of negatives would put UNSAT in NP by hardwiring exceptions. Hence there are arbitrarily large missed negatives simultaneously for all layouts of this mark.

At each desired length, soundness and the missed mark forbid 0 and 1 at the origin. For **any** accepted rank $i$ there, fix one accepting certificate. On its face the same rank has no accepting certificate at any nonzero word. Thus both the fixed acceptance function and rank-existence function are the corner indicator. This isolates one corner from all others. The nonzero words can all agree. [Fibre](../sensitivity/Fibre.lean) is the logical step. Its XOR translation matrix is the identity of size $2^d$ and [SignCost.budget](../sensitivity/SignCost.lean) yields $s+w\ge d$ for arbitrary sharing. A single acceptance wire requires $d-1$ products. For width $1\le w\le d$ multiply $d-w+1$ complemented bits and expose the other $w-1$ unchanged for free decoding. Thus $s=d-w$ suffices on this restriction.

Uniformly on this interval, $(m-1)d/H=1-O_{m,r}(1/\log H)$. For each $j$ separately choose $r=2j+3$, then a sufficiently long missed negative that the lower endpoint $N_j$ increases, the upper endpoint exceeds $N_j^j$ and the relative loss is at most $1/j$. No mark guesses strings of unbounded polynomial exponent.

A concrete syntax-sensitive rule on these layouts alone excludes 2 if component 2 has the zero word and 1 otherwise. This avoids the actual rank for either source status and every face. It is an explicit local upper control. The [native experiment](native/README.md) fixes the signs and pins the remaining block to give a smaller independently checked subcase. The unrestricted global verifier question survives.
