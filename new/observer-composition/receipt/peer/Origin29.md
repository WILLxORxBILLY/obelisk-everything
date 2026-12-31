# 29 · When the recipient itself certifies a hit

[Optional native call](silence/Receipt.obl) · [Prepared recipient](silence/Prepared.obl) · [Lean](silence/Mark.lean) · [Exact checks](evidence/receipt.txt) · [Observer's distinct Report 29](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc16d7c3/new/observer-composition/REPORT-29.md)

**An actual effective encounter can leave an intrinsic positive certificate without a clock, a completion bit or an extra recipient.** The necessary condition concerns which values were possible before the encounter. The same mechanism cannot survive unrestricted repetition of the making action.

## 1 · The exact one-opportunity test

Let $X$ be the possible nonzero input profiles in a binary separated alternating space. Let the actor $a$ and recipient $y$ independently range over $X$. Inaction is allowed. An issued F18 turn leaves a silent $y$ unchanged and sends a positive one to $y+a$. We see only the current recipient. Put

$$Y=\{a+y:a,y\in X,\ B(a,y)=1\}.$$

A hit is distinguishable exactly when $X\cap Y=\varnothing$. Necessity uses an idle run starting at any collision value. Sufficiency reads membership outside $X$. Equivalently, $X$ contains no complete positive triangle $a,y,a+y$. This is [Lean `detection`](silence/Mark.lean). Smaller joint input populations replace $X,Y$ by the corresponding no-hit and hit images. A coarser reading must keep their images disjoint.

Take the least active plane, with inputs $1,2$ and $3=1+2$. The symbols are binary vector labels. Each input is allowed to remain idle. The only hit output is 3. With only the recipient readable and two possible idle values, a third value is necessary and sufficient. This concerns the simultaneous range under the optional input contract. If 3 itself can be supplied initially, a hit and idle collide even in the smallest plane. If the same actor can act again then $2\to3\to2$ under actor 1, identical to idle even with the actor in hand. A silent issued turn is also identical to inaction. These are minimal countermodels in an active binary plane.

This test presupposes a real state updated by the admitted operation, with no external injection of an already marked recipient. A static value of 3 carries no unconditional attestation. In particular an algebraic expression that evaluates to 3 need never have been enacted.

## 2 · Sharp maximum input alphabet

Let the rank be $2m\ge2$, the space size $N=2^{2m}$ and $s=2^m$. Then

$$\boxed{|X|\le (N+s)/2-1}.$$

Every maximizer is the set of **nonzero zeros of a plus-type quadratic refinement** $Q$ of $B$, with $\sum_x(-1)^{Q(x)}=s$. The opposite sign appeared in [07](REPORT-07.md) for a different deletion problem. Here the requirement is to separate all fresh recipients from all one-hit outputs.

*Proof.* For any $x\in X$, its $N/2$ positive neighbors occur in pairs $y,y+x$. At most one of each pair lies in $X$. Thus the mean internal degree is at most $N/4$. On the $N-1$ nonzero profiles let $A$ be the real comparison matrix. Distinct rows have $N/4$ common positive entries by linear independence, so $A^2=(N/4)(I+J)$. The constant vector has eigenvalue $N/2$, and on its perpendicular the norm is $s/2$. For $d=|X|>0$ decompose the indicator into its mean and centered parts to get

$$-s/2+(N/2+s/2)d/(N-1)\ \le\ 1_X^\top A1_X/d\ \le\ N/4.$$

Rearrange. Equality forces each member to see exactly one of each neighbor pair inside. Every positive triangle has zero or two members in $X$. Its indicator on nonzero profiles is additive on positive pairs. [07 `1](REPORT-07.md) classifies these weights. For clarity, subtract the linear form matching the indicator on the nonzero elements of each symplectic coordinate plane. The remainder vanishes there and is invariant under turns inside any one plane, so it depends only on the occupied planes. For distinct planes $i,j$ its value on $\{i,j\}$ is unchanged if $j$ is replaced by a third plane $k$. Indeed add a vector on $\{i,k\}$ with a different nonzero coordinate at $i$ to one on $\{i,j\}$, then vary which shared plane is used.

More explicitly, if $t_{ij}$ denotes a two-plane value, the displayed construction gives the value on $\{i,j,k\}$ as $t_{ij}+t_{ik}$, and also $t_{ij}+t_{jk}$ and $t_{ik}+t_{jk}$. Hence all $t$ agree. For a larger support split it into a pair and the remainder overlapping in exactly one plane, with distinct nonzero values there. This gives $(|\mathrm{support}|-1)t$ modulo two. Therefore the indicator is linear, or $1+Q$ off zero for a refinement $Q$. A nonzero linear form has size $N/2$, strictly too small above rank two. In rank two any pair is the nonzero zero set of a plus refinement. The size fixes the asserted sign. Conversely $Q(x)=Q(y)=0$ and $B(x,y)=1$ give $Q(x+y)=1$, so the bound is attained, for instance by $Q(x)=\bigoplus_i x_{2i}x_{2i+1}$ in symplectic coordinates.

### The optimal preparation determines the table

On a known binary coordinate space, the maximal safe alphabet itself determines $Q$ by its zero set including zero, and hence determines $B$ by polarization. An even stronger uniqueness statement works without assuming alternative tables separated. In coordinates for that plus form, take its hyperbolic basis $e_i,f_i$. For any candidate alternating table making the same alphabet safe, every triple $x,y,x+y$ in $X$ forces $B'(x,y)=0$. Among basis vectors this eliminates all off-plane entries. Applying the same constraint to $e_i+e_j,f_i+f_j$ makes all remaining within-plane entries equal. F2 positivity fixes them all to one. The coordinate form used here follows by splitting off a singular nonzero $e$, choosing a positive partner and if needed adding $e$ to make the partner singular. The complement retains positive sign because the plane sign sum is 2. Iterate. No inference that an observed finite sample is maximal or safe follows from missing hits. It is the **preparation constraint** doing work here.

For each $z$ with $Q(z)=1$, the number of ordered makers in $X$ is exactly $(N+2s)/4$. Count $x$ with $Q(x)=0$ and $B(x,z)=1$ by expanding the two indicators. The signed sum on the latter half is $s$ by shifting by $z$. Then $y=x+z$ is also in $X$. Thus every such mark occurs as a possible output. Its ambiguity is exact.

| Rank | Maximum fresh names | Hit images | Ordered makers per marked value |
|---|---:|---:|---:|
| 2 | 2 | 1 | 2 |
| 4 | 9 | 6 | 6 |
| 6 | 35 | 28 | 20 |
| 8 | 135 | 120 | 72 |

The mark certifies positivity. Choosing the ordered makers given the mark costs the ceiling binary logarithm of the final column in unrestricted coding. Retaining either designated maker suffices by addition. These are profile statements. Occurrence identities can have further multiplicity.

## 3 · Survival under real composition

For a specified continuation library, close the no-hit and hit populations separately under the **actual** allowed updates, including the empty path. A later read with no supplied path still decides the original hit iff the resulting observation sets are disjoint. Different paths on the two sides must be compared. If further probes are allowed, use their operational classes, as in [24–26](JUNCTION.md). [Lean `distinguish`](silence/Mark.lean) checks the final decision criterion.

For a maximal alphabet the two classes already exhaust the nonzero space. A library of later unconditional F18 turns preserves the mark exactly when **every nonzero later actor has $Q=1$**. Indeed

$$Q(T_x z)=Q(z)\oplus B(x,z)(1\oplus Q(x)).$$

A nonzero actor with $Q=0$ sees some $z$ and moves it across the partition. The opposite case can simply stay there. Actors with $Q=1$ preserve it everywhere. The zero actor is harmless. [Lean `transport`](silence/Mark.lean) proves the identity. In the plane, 3 can continue to act, exchanging 1 and 2 while fixing 3. Permitting 1 or 2 again loses the universal guarantee. [Native `reuse`](silence/Receipt.obl) checks all three. Choosing a phase-specific command menu is an additional restriction. Unrestricted self-reuse does not enforce it.

For an authenticated child $c$ with maker $a$, the maker comparison transports differently. Acting on both by the same turn preserves it by F18. Acting on the recipient alone gives the exact [defect](silence/Mark.lean)

$$B(a,T_x c)=B(a,c)\oplus \underbrace{B(a,x)B(x,c)}_{uv}.$$

The raw bit is stable on a given support iff the two positives never coincide there. A correction XORed by $uv$ at each step recovers the original comparison and reverses under the same inverse, since $B(x,c)$ is unchanged by the turn. If all compared calls are promised hits then $v=1$ and no nonlinear correction is needed. If the incoming comparison is already known positive it is constant as a historical answer. This calculation audits the actual current relation, or recovers a previously unknown bit on a wider audit population. One cannot silently grant a remembered original answer.

## 4 · TwoBits, one native turn and the three-profile executor

With a command actually issued, encode bits $u,v$ separately as actors and recipients $1+u,1+v$ in the numerical rail convention. One turn gives

| $u$ | $v$ | Recipient $Z=T_{1+u}(1+v)$ | Hit | Product |
|---:|---:|---:|---:|---:|
| 0 | 0 | 1 | 0 | 0 |
| 0 | 1 | 3 | 1 | 0 |
| 1 | 0 | 3 | 1 | 0 |
| 1 | 1 | 2 | 0 | 1 |

Thus $u\oplus v=1\oplus B(3,Z)$ and $uv=1\oplus B(2,Z)$. The recipient alone realizes the **exact three classes** of the Dec 21 joint demand. No fourth value is needed unless one asks which mixed order occurred without keeping either input. If the actor remains, undo is one turn. The fixed complementary bit in the read is an available code convention.

The optional trial changes the logic. Outside the rails still certifies an effective call. An unissued mixed input can stay on rail 2 and imitate 11. Thus the product formula cannot be used before checking the command contract. Dec 21 `force(diff,1,joint,0)` and `force(diff,0,joint,"free")` concern actual input disagreement, not merely a missing mark. When $u,v$ are the two incidence readings of [26](REPORT-26.md), the product is the common-end question. When they are the two transport probes above, it is exactly the missing correction. Getting those bits onto the specified live rails requires an input interface.

[Observer 29 `1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc16d7c3/new/observer-composition/REPORT-29.md) proves the lower bound at simultaneous range two. An invertible one-recipient step selected by one separately coded control extends on the reached two-symbol target to a translation conditional on that control, hence is affine. Even with scratch, four even-sum input rows cannot yield the odd-sum product. A unary fixed read on a binary range is still affine. A nonlinear joint preprocessing or readout would change the model. Our one-turn upper bound uses a fixed comparison read and allows the original recipient to finish at one of three values. Observer's **different** task leaves both controls in place and writes a prescribed two-rail output into a blank recipient. Its 13-turn word `3x5y585x5y385` achieves peak three there. [Prepared.obl](silence/Prepared.obl) replays the word and reverse. [Independent BFS](silence/receipt.py) finds 190 and 4,810 reachable simultaneous tuples at peaks two and three for the specified palette and initial recipient. Distance 13 is specific to that contract.

[Native and finite evidence](evidence/receipt.txt) includes all 32,768 possible rank-four alphabets, 5,789 safe, ten maximizers, and the eight optional-call rows. Lean covers detection, polarization transport, comparison defect and separation. The spectral maximum and its equality classification are written proofs.
