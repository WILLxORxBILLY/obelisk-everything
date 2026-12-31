# 17 · The weakest arrow, and how much precision it costs

[Explorer](arrow.html#triangle) · [15 · Triangle law](REPORT-15.md) · [16 · Orbit count](REPORT-16.md) · [Lean](direction/Arrow.lean) · [Exact checks](evidence/depth.txt)

A record can tell which way one went without telling which route one took. There is an exact condition for that distinction to be visible. **No nonempty positive path may go from a fresh loading to a fresh loading.** This condition follows from exact recovery with fixed duration and fixed complete partial action in the symmetric setting below. It is strictly weaker. It forces unbounded precision already along one repeated actor.

## 1 · A path argument before the choice of link law

Fix the full nonzero actor bank of a finite separated binary alternating space of dimension $N\ge2$. Let $L_x$ be the full loaded state for target $x\ne0$. A state includes its projected target, possibly as a derived reading. Require deterministic lifts of all effective calls, equivariant under the turns acting as simultaneous relabelings. A lift may have any form in this section. No triangle update, ring or numerical labels are needed. Forward and inverse are the two algebraic orientations of a step. The notation does not assert that either is performed.

Let $P$ be reachability by one or more forward hits. Write $C$ for the set of fresh loadings, $F$ for the states reachable from $C$ by $P$, and $R$ for the states from which $C$ is reachable by $P$. For an invertible lift closed under taking inverse steps, $R$ is just what one can reach from a loading using inverse steps alone. Use the total reversible state space when discussing inverse steps, including inverses of calls that have no actual history.

**Theorem.** In this setting the following are equivalent.

1. No nonempty forward path returns to its own loading.
2. No nonempty forward path connects any two loadings.
3. $C,F,R$ are pairwise disjoint.

Moreover, if a map $J$ fixes each loading and reverses positive paths, in the sense $P(u,v)\Rightarrow P(Jv,Ju)$, these are equivalent to

4. Every $s\in F$ satisfies $Js\ne s$.

**Proof.** Any two distinct profiles $x,y$ can be exchanged by the available relabelings. If $B(x,y)=1$, use $T_{x+y}$. Otherwise choose $w$ positive to both, possible by independence of their functionals. The vectors $w$ and $w+x+y$ are mutually silent and both positive to $x,y$. The commuting product $T_wT_{w+x+y}$ adds $x+y$ to either input, as required. An exchange takes a path between two loadings back in the opposite direction by relabeling its actors. Concatenation would make a loop. This proves 1 implies 2. A state in both $F,R$ would concatenate to a path between loadings. The intersections involving $C$ are excluded directly. This gives 3 and its converse. If $Js=s$ after a path from $L_x$, reversing that path with $J$ gives a positive path back. Conversely every fresh loading is fixed by $J$. This proves 4 equivalent to 2. $\square$

For the directed integer shear $J$ is transposition of the table. Indeed the fixed actor block is symmetric and the two columns evolve by opposite shears with the same coefficients. Transposition exchanges them, conjugating every step to its inverse. More generally this works for symmetric initial values in a commutative ring. In 15 even the disconnected plane case admits the same path reversal on paths from the loading. In its ring representation all entries on the plane are sums of powers of the single initial symbol, so they commute. Transpose there and project the reversal back. Global reversal of arbitrary tables with noncommuting entries would require a separate argument.

### Why full recovery forces 1

Suppose a nonempty word $w$ returns the state $L_x$ to itself. Relabel the whole experiment by $T_x$. Equivariance leaves $L_x$ unchanged. The resulting word $v=T_x(w)$ also returns the loading and has a different first letter, since the original first actor hits $x$. Both projected words have zero displacement, as a successful word adds its actor sum and each fixes $x$. Thus both are partial identities on their entire domains.

Now $wv$ and $vw$ have identical complete partial action (identity on the intersection), start, duration and final state. Their first actors differ. This contradicts exact recovery even with all the stated side information. This proof concerns actual effective words, with no appeal to a silent rewrite. [Arrow.lean](direction/Arrow.lean) checks the abstract equivalences, commutation of partial identities and the two-loop contradiction. The relabeling and displacement steps are the written bridge.

**Consequence.** For a faithful transposition-reversible lift as above, *every* nonempty forward history breaks reciprocity somewhere, including every mixed history. The three disjoint sets give an intrinsic three-way test for fresh, purely forward and purely inverse origins, relative to the specified loading and choice of positive generators. This is a statement of unambiguous classification. It gives no general algorithm to decide membership, does not classify mixed-sign trajectories and cannot certify that the present state was actually prepared in one of these ways. Swapping the convention for forward and inverse swaps the answer. The unlifted total turns are their own inverses and cannot support this arrow.

## 2 · Three different precision claims

**Along one actor.** Suppose only condition 1 and injective steps. Start at $L_x$ with a positive actor $a$. It stays positive at every repetition. If two positions of the run agreed, cancel their common prefix by injectivity to get a nonempty return. The same argument works for inverse iterates in a reversible lift. No positive and negative position can coincide by 3. At least $2n+1$ distinct states are required through $n$ repetitions in the two orientations. This is a logarithmic lower bound in bits over these horizons. An unbounded common precision is necessary even to preserve the arrow. This argument uses no exact decoding of mixed words.

**Across histories.** Exact recovery at arbitrary horizons forces $(2^{N-1})^\ell$ different states from a fixed start at layer $\ell$ by the common-suffix argument of [13](REPORT-13.md). Briefly, two equal states have the same projected endpoint. Append a common successful word whose actors span the entire space, choosing at each step a positive actor outside the span so far. The positive affine hyperplane spans the space. The extended words now have the same singleton-domain partial action. This rules out even collisions that once had different partial actions. If only $m$ variable links and the free final target store the state, and each link can take at most $D_\ell$ different values at that layer, then

$$m\log_2 D_\ell\ \ge\ (N-1)\ell-\log_2(2^N-1).$$

When the links already determine the target, drop the final term. This is a worst-case alphabet bound. The individual link witnessing it can depend on the layer. The fixed-span effect-fibre asymptotic in [14](REPORT-14.md) has rate $r-1$ for actor span rank $r$. The count concerns distinguishable values. One could encode every signed integer $u$ by $u/(1+|u|)$ and conjugate all updates accordingly. The interval would be bounded and the necessary distinctions unchanged.

**Numerical growth in the support lift.** Here transposition can be tested without search. Write $D=h-g$, $S=h+g$ for the two target columns of 16. Both start componentwise nonnegative, and

$$D'_i=D_i+K_{ia} S_a,\qquad S'_i=S_i+K_{ia}D_a.$$

The cone $D,S\ge0$ is forward invariant. At the first hit some $D_i$ becomes positive and never decreases. Inverse-only histories give $D\le0$ with a strict component. Thus reading the sign of $\sum_i D_i$ gives the three-way test under the stated preparation promise. Each successful step increases $\sum_i h_i$, since the pivot is positive. These inequalities use the chosen nonnegative lift.

There is a more precise pathwise distinction. Group consecutive identical actors into runs of lengths $n_1,\ldots,n_b$ with $b\ge1$. In the $0,2,3$ lift, $M=\max_i h_i$ satisfies

$$3\prod_{j=1}^b (2n_j)\ \le\ M\ \le\ 3\prod_{j=1}^b (1+3n_j).$$

The pivot stays fixed through a run, starting at 3 in the first run. Each next pivot, and any nonpivot in the last run, receives at least twice the current pivot per hit. The maximum increases by at most three times the starting maximum per hit of that run. This proves the bounds. In particular the bit width along a constant run grows logarithmically in length. Along a word changing actor on every hit it grows linearly. There is no universal tick size.

## 3 · A hierarchy forced even without positive arithmetic

Under the universal triangle assumptions of 15, work on the three-name plane alone. Use $p$ for the common positive link in the connected ring or its symbol $e_p$ in the ring above a disconnected law. The entire bank is the plane and its target. No other mutable readings are available.

**Power obstruction.** Exact recovery implies that every $p^k$, $k\ge1$, has infinite additive order. For $k\ge2$ in the disconnected representation these powers are elements of the actual group of update permutations. The claim for $k=1$ there concerns the free lift.

Suppose $m p^k=0$ for some positive $m$, doubled if necessary so $m$ is even. From target $c=a+b$ use blocks $A=a^m$, $B=b^m$. Both are effective and return the binary target to $c$. On incoming links each acts by $I+zM_a$ or $I+zM_b$, where $z=mp$ and $M_a$ copies the pivot to the other two positions with zero at the pivot. Indeed $M_a^2=0$. On outgoing links substitute $-z$. One may work in a unitization. Entries are polynomials in one element, so multiplication order of the scalar factors is harmless.

Form words $u_1=A,v_1=B$, then $u_{j+1}=u_jv_j$, $v_{j+1}=v_ju_j$. Their matrix products $U_j,V_j$ have constant term $I$. Their difference is divisible by $z^j$ as a formal polynomial matrix. This holds initially. At the next step the difference is

$$V_jU_j-U_jV_j=(V_j-I)(U_j-V_j)-(U_j-V_j)(V_j-I),$$

which gains a degree. The initial column has a common factor $p$. For $j\ge\max(2,k-1)$ every difference term is a multiple of $m p^k$ in either direction. Both lifted tables agree, hence their observed projections agree as well. The two words start differently, have equal lengths, use both names and have exactly the partial action $c\mapsto c$. This is a forbidden collision.

The degree bound is attained over integer polynomials. On the two pivot coordinates put $S=M_a+M_b$ (the swap matrix) and $J=M_a-M_b$. The leading difference matrix at degree one is $J$, at degree two it is $SJ$. For $j\ge2$ the common linear coefficient is $2^{j-2}S$. Since $SJ=-JS$, if the leading difference is $D_j$, the next is $2^{j-1}S D_j$. Hence no leading term vanishes on $(1,1)^T$. The check computes the actual polynomials through 256 blocks. No independence of the different powers is required. In the ordinary unit plane they are all one.

## 4 · Why even that hierarchy plus a permanent arrow can lose order

Consider the commutative ring

$$R=\mathbb Z[t]/(t^5+t^3),\qquad p=t,\qquad \pi(f)=f(1)\bmod2.$$

This is a lawful triangle rule by 15. The parity map respects the relation. The scalar action is connected since the ring has a unit and arbitrary values are allowed in the universal law. Load the plane with $0,p$. All powers of $p$ have infinite additive order, by evaluation at the imaginary unit $i$ in the Gaussian integers. Only five integer coefficients per link are needed, with no bound on their precision.

**Permanent direction.** Modulo $t^3$ every pivot keeps its original linear coefficient, either zero or one. Every incoming update adds that coefficient times $t^2$ at nonpivots. Every outgoing update subtracts it. The first actor must have linear coefficient one. Thereafter no increment of the incoming quadratic coefficient is negative. So $h\ne g$ forever and the sign of their summed quadratic difference detects orientation. This is an internal property of the shear, with no auxiliary clock.

**Lost order.** Start at 1 in the plane $1,2,3$ with binary addition by XOR. Consider

$$213213\qquad\text{and}\qquad312312.$$

These traverse the same triangle twice in opposite orders. Both have the full partial action $1\mapsto1$ and duration six. Swapping names 2 and 3 relates them. For the first word the difference $h_2-h_3$ before reduction is $t^3(1+t^2)(2+4t+t^2)$, so it vanishes in $R$. The outgoing difference also vanishes by substitution of $-t$ and a global sign. In fact both words give

$$h=(4t^2+4t^4,\ d,\ d),\qquad d=t+2t^2+t^3+3t^4,\qquad g(t)=-h(-t).$$

These two histories have a visible arrow and indistinguishable complete records. The [direct computation](direction/depth.py) uses integer coefficients with monic reduction and finds no shorter collision from the specified start. By relabeling the same applies to other fixed starts. In the simpler Gaussian specialization $t=i$, even $2112$ and $3113$ coincide at four calls, with both columns $(0,-i,-i)$. That specialization loses the permanent arrow as well.

**A rank-four control.** Use the product ring $\mathbb Z\times\mathbb Z/4$ with $s=(0,2),p=(3,3)$ and parity taken on the first component. The three loading types are distinct. The first component has a permanent arrow by the nonnegative cone proof, even with its silent coefficient zero. From 10, $1144$ and $4411$ coincide. The first component commutes on these silent actors, and in the second each doubled shear is identity plus twice a matrix, so the two doubled shears commute modulo four. The common partial action fixes precisely 10, 11, 14 and 15. Thus even the original three numerical labels visible on one component, with unbounded precision elsewhere, need not repair the loss.

## 5 · What the primitives settle

The binary structure supplies the moving supports of 16. Reversibility plus no fresh return supplies an arrow and unboundedly many states along each repeated actor. Equivariance and exact recovery force that no-return condition. The rank-two quotient above proves the converse false, even with infinite additive order at every depth. In the support-counting model of 16 the remaining choice reduces to whether integer counts ever wrap around. These statements hold at different strengths of assumption. The empty history remains a consistent possibility throughout.
