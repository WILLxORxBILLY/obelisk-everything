# What a parent may reuse

[Overview](README.md) · [Causal and proof ledger](LEDGER.md) · [Physical tests](Contact.md) · [Executable checks](Replay.md)

## A. Contract and residuals

Fix a binary vector space in a public command basis, dot pairing $g$, characteristic vector $u=\mathbf1$, and a hidden unordered orthonormal frame $F$ of rank $r$. Every requested triple gives one scalar

$$ C_F(x,y,z)=\sum_{v\in F}g(x,v)g(y,v)g(z,v). $$

This assumes a total stable response function and allows $T$ adversarial substitutions of the delivered bits in the **entire** run. Reliable commands, completion, status, occurrence keys and local computation are distinct premises. A key refers to a single delivered observation, including its error. Querying identical masks again makes a new observation. This oracle cannot inspect the physical meaning of the keys. The alternating comparison $B$ in the plant differs from $g$.

All frames have $C_F(x,x,y)=g(x,y)=C_F(u,x,y)$, by orthonormality and odd column weight. Thus the difference from the coordinate frame E is alternating and factors through the quotient by $u$. Products with all readers specify multiplication. The nonzero atoms in its componentwise Boolean algebra recover the frame. Counting successive odd vectors that leave a nonalternating complement gives

$$ M_r=\prod_{j=2}^r(2^{j-1}-[j\text{ odd}])/r!,\qquad \log_2 M_r=r^2/2-O(r\log r). $$

Indeed the sole obstruction in odd dimension is choosing the characteristic vector. A nonalternating nonsingular binary symmetric space has an orthonormal basis by splitting norm-one lines and replacing each remaining alternating plane plus one line by the three sums of its two symplectic axes and the line, namely $e+l,f+l,e+f+l$.

**A1. Coarsest exact certificate.** Fix a candidate family and allow arbitrary further scalar receipts. The requested audit returns the entire feasible set after any continuation, with empty answer a rejection. For disjoint private receipt sets the exact residual is the vector

$$ c_F=\min(T+1,\#\{i:b_i\ne C_F(q_i)\}). $$

Merge by saturated addition. Equality suffices. If $c_F<c'_F$, append $T-c_F$ fresh contradictions to F, for example opposite answers to known diagonal calibrations. Then F remains possible only on the first side. The proof uses every continuation as a test, including inconsistent supplied tapes. It also works by testing an individual frame. It is stronger than the task of merely outputting a frame at a prescribed leaf.

For possible overlap, first fix public shared slots, queries, epoch, permissions and scope. Every shared slot must eventually be accounted for, replays must agree, and an absent slot may still be filled. All other slots are disjoint across the cut. Retain the partial shared map (including delivered values) and the above **totals**. Collapse conflicting or infeasible histories to one absorbing rejection. Unite agreeing maps. If either child is saturated for F the union stays saturated. Otherwise subtract the common slots' contradictions once from the sum, then cap. Private costs plus shared map are a convenient implementation, with totals used for semantic equality. This union is associative by its set interpretation. The overlap set must include *every* potentially repeated occurrence.

This is minimal under the declared audits. For unequal domains complete the side containing a distinguishing slot, filling only its missing slots with answers of a surviving candidate. The other side lacks the slot or conflicts. For unequal values replay one value and complete its side. For identical maps first complete with F-consistent answers, then apply the private suffix argument. When keys are known on both sides and coverage or consistency cannot be challenged, the map lower bound need not hold. Variable queries require their own authenticated declarations. An irreversible compressed state need not implement a reversible carrier.

No general short digest follows. For $s\le\min(T,\binom{r-1}3)$ ask distinct triples of the first $r-1$ coordinate axes. E gives zero. For each triple the switch of B1 below on its three indices plus index $r$ gives precisely that unit answer pattern. Costs to E and the unit words recover every delivered bit (the cost differences are $1-2b_i$), without saturation. Thus all $2^s$ strings are distinguishable. A parent cannot take the maximum of independent local debit claims, or count replays as fresh evidence. It may debit a **proved** common number of errors once. A decoding threshold alone proves no such expenditure.

**A2. Exact finite certificates.** At each known depth in the [parent release](../deterministic-acquisition/Native.md), enumerate transcripts reaching that depth, including those ending there. Maintain disjoint bit planes for the actual surviving frames at each debit. Compute columns afresh from the literal frames. Intern only identical plane tuples. Terminations before this depth have no obligation here. The maximum level cardinality is the exact fixed-width requirement after taking a ceiling logarithm, with depth available and arbitrary future audits as above. This is information about the evidence. The question policy, record of keys and update tables cost extra. It is neither a streaming implementation size nor a lower bound for a prescribed remaining decision tree.

| rank | T | maximum calls | possible terminal transcripts | peak residuals | bits |
|---:|---:|---:|---:|---:|---:|
|6|0|5|32|32|5|
|6|1|9|320|112|7|
|6|2|12|1,664|384|9|
|8|0|13|4,608|4,084|12|
|8|1|17|73,476|30,290|15|
|8|2|20|855,646|234,280|18|

The exact deadlines are inherited. The padded transcript ball bound $M_r\sum_{i=0}^T\binom{q-1}i>2^{q-1}$ excludes one fewer call in each case. [certificate.py](certificate.py) verifies the six upper trees and the residual counts, plus all three-way merges of a two-candidate, two-shared-slot example. Its private cost grid is an abstract debit model. The 59 raw states including refusal give 39 continuation classes.

## B. A lower bound for every policy, even with unrestricted reuse

**B1. Local switches.** Fix any public subset S of $m\ge4$ command coordinates. Against E place one alternative per four-set $J\subseteq S$. Put $v=1_J$, $F_J=(I+vv^\top)E$. This is orthogonal since $g(v,v)=0$. Its defect on a query equals

$$ C_{F_J}(x,y,z)+C_E(x,y,z)=\det[(1,x_i,y_i,z_i)]_{i\in J}. $$

Both sides are alternating trilinear. On distinct coordinate axes outside the set the defect vanishes if even one is outside. On three distinct axes inside, exactly the fourth switched vector meets all three. This proves the identity by expansion and shows the alternatives are genuine frames.

Color each vertex by its three query bits. A detectable four-set is exactly an affine basis in the eight colors. For a given menu let $K$ bound their number per query, $N=\binom m4$, $p=K/N$. Every clean-E branch has to touch each alternative at least $T+1$ times. Otherwise its transcript is also possible there. Among the first $\lceil (T+1)/p\rceil-1$ calls there is a rival with at most T contradictions. Continue with that rival's honest answers for T more calls. Both remain possible. This gives the worst-case adaptive and fixed-panel bounds, respectively,

$$ q_{\rm ad}\ge\lceil (T+1)/p\rceil+T,\qquad q_{\rm fixed}\ge\lceil(2T+1)/p\rceil. $$

For a fixed list the two Hamming balls must be disjoint. The argument uses no hierarchy, restart policy, independence or computational limit. For this star of alternatives the density bound is *exact as a fractional coverage bound* whenever all coordinate permutations are allowed. Uniformly replicate the orbit of a maximizing query. All four-sets receive equal coverage. This says nothing about decoding other pairs or rounding short panels.

**B2. Sharp affine density.** For unrestricted queries

$$p\le\min\left(1,\frac{21m^4}{64\,m(m-1)(m-2)(m-3)}\right).$$

To prove it assign arbitrary nonnegative masses to the eight colors. Count unordered affine bases with product weights. Along a fixed nonzero translation group the colors into four pairs with total masses $M_i$ and signed differences $\delta_i$. Averaging inside all pairs does not decrease the count. Indeed a doubled pair and two distinct single cosets contribute $(M_i^2-\delta_i^2)M_jM_k/4$. Two doubled pairs are dependent. Four singles contribute $(\prod M_i\pm\prod\delta_i)/2$ by parity of the lifts (choose linear representatives). Averaging gains at least

$$\tfrac14\sum_i\delta_i^2\sum_{j<k,\ j,k\ne i}M_jM_k\ \ge\ 3\prod_i|\delta_i|$$

by replacing masses by absolute differences and applying arithmetic-geometric mean to the twelve terms. This pays the possible half-product loss. Average along three independent directions to obtain uniform masses. There are $8\cdot7\cdot6\cdot4$ ordered affine bases, proving the bound. Equality holds for $8\mid m$. [bounds.py](bounds.py) also optimizes integral histograms at nine sizes and tests each maximizing mask by direct multiplication.

Taking $m=r$ proves an unrestricted worst-case coefficient of at least $85/21-o(1)$ on T and $128/21-o(1)$ for fixed panels as r grows. The latter is tight in leading order for $T/r^2\to\infty$ **without** an efficiency requirement. For every nonzero alternating trilinear difference, contraction in the first variable has kernel of codimension at least three (the form descends to the quotient). Every nonzero resulting alternating matrix has rank at least two. Thus at least $(7/8)(3/4)(1/2)=21/64$ of all triples distinguish any pair. A counting argument on lists gives the result. For length $q$ the fraction missing target distance $2T+1$ for a given pair is at most $\exp[-2q(21/64-2T/q)^2]$ when $2T/q<21/64$, by the binary Hoeffding bound. Multiply by $M_r^2$. A sufficiently large constant times $r^2+T$ suffices, and $q=\lceil(128/21)T(1+(r^2/T)^{1/4})\rceil$ suffices in the indicated limit. This is averaging over finite lists. A deterministic exhaustive search is possible but expensive. No physical randomness enters. In particular a universal superquadratic *query-only* lower bound at crossover is impossible.

## C. A matched obstruction with a priced command restriction

Define width on S to be the smallest Hamming weight of a leg restricted to S. The handoff supplies no such cap. Suppose each query has width at most $w$, $1\le w\le m$. A detected set must hit the support of the small leg. Hence $K\le w\binom{m-1}3$, or $p\le4w/m$. This remains true for the larger menu allowing a sparse nonconstant affine combination of the legs (nonzero linear part), by changing the affine color coordinates. For arbitrary policies the **sum** of widths on honest E must be at least $m(T+1)/4$. Thus a bound on average width there also suffices for the order lower bound. No assertion about physical elementary locality follows.

The envelope is computable exactly by enumerating eight color counts summing to m and keeping the largest basis count with at most w vertices on one side of a plane. Color relabeling reduces the plane to one bit. At $m=8$ the successive maxima are 20, 33, 44 and 56 of 70. These include arbitrary triples and adaptive reuse.

**C1. Construction.** First learn the restriction to S. Tile just the first axis into groups of at most w, querying the product code of the three coordinate lists for each tile, using only combinations of its own lists. For volume V the [parent component code](../deterministic-acquisition/Algorithm.md) uses axis lengths at most 32 times dimension, strict thresholds at least length divided by 64. With product length L and product threshold h repeat $2\lceil(T+1)/h\rceil-1$ times and majority decode before product decoding. Fewer than h cells can then be wrong. The cost per tile is bounded by $32^3V+2\cdot64^3(T+1)$. Thus every tile is certain. No future call pays to establish it again. Keep only $d=\binom m3$ defect bits, as diagonal terms are known.

For any logical query let $a,b,c$ be the projections of $x,y,z$ on S. Use the stored value for the first term in

$$ C(x,y,z)=C(a,b,c)+C(x+a,y,z)+C(y+b,a,z)+C(z+c,a,b). $$

The remaining calls have width zero. Omit known zero or dependent terms by calibration. Make each other occurrence fresh. Every incorrect logical answer consumes a distinct physical error. Thus the earlier deterministic algorithm works at its original global budget even for adaptively chosen future subspaces. This reuses one restriction throughout the recursion, without a logical query charging prefix errors. The actual occurrence ledger is retained separately if required.

Writing $Q_0=O((r^2+T)(1+\log(2+r)/(1+|\log((T+1)/r^2)|)))$ for the parent polynomial-time guarantee, we have

$$ \Omega(r^2+mT/w)\ \le\ q_{\rm optimal}\ \le\ O(m^3+\lceil m/w\rceil(T+1)+Q_0). $$

The clean counting bound supplies the quadratic term. The construction uses polynomial computation including code generation, constant-many raw calls and $O(m^3+r)$ bit work for each naive stored lookup, plus the earlier decoder and tile work. For $m^3=O(r^2)$ and $m/w=\Omega(\log r)$ this is tight in order for **all** T. In particular $m=\lfloor\sqrt r\rfloor$, $w=\max(1,\lfloor m/\log_2 r\rfloor)$ forces $\Theta(r^2\log r)$ at crossover even with globally shared evidence. Also $m=r,w=1,T\asymp r^2$ forces cubic cost. These laws are for declared command menus. The unrestricted polynomial-time crossover gap remains.

**C2. Exact size of the restriction.** For $r\ge m+7\binom{m-1}2+1$ all $2^d$ defect tensors on S occur in genuine frames. Start the first m rows of a matrix with $I_m$. For every $i<j<m$ (one-based), let $v_{ij}$ have the specified defect bits at $k>j$ and zero elsewhere. Append the seven nonempty combinations of $e_i,e_j,v_{ij}$ as columns, retaining multiplicities even at zero. Every term of degree below three in the three coefficient bits sums to zero, and their triple product sums to one. Gram is unchanged. The cubic contribution is the alternating determinant on these three vectors. Summing gives exactly the requested defect. Pad by zero columns, including at least one spare. The orthogonal complement contains a norm-one spare axis, so complete the rows orthonormally. Columns now give the desired frame. This proves necessity and sufficiency of d persistent numerical bits for independent future exact restriction answers. Counting plus B1 gives the sharp order $\Theta(d+(m/w)T)$ for this acquisition task alone. No unlabeled hardware axis was inferred. For $m=r$ there are unit constraints, so this size claim cannot be extrapolated.

At $m=4,w=1$ the 14 nonzero coefficient masks other than 1111 can be read directly (exhaustive plans in [slices.py](slices.py)). Lengths 4, 7, 11 suffice at $T=0,1,2$. Minimum distances are 1, 3, 5. These attain the binary linear Griesmer sum $\sum_{j=0}^3\lceil(2T+1)/2^j\rceil$. To see the bound, puncture the support of a minimum weight word of weight D. Other cosets modulo it retain at least $\lceil D/2\rceil$ weight since one of the two representatives uses at most half the punctured positions. Iterate. This optimality concerns fixed linear panels for the full four-bit message. The small installations run the universal panel without assuming all messages occur there.
