# 77 · Eleven paired controls distinguish a retained frame from all anonymous replicas

[Beal and W, 69](../../consistency/selector/README.md) · [Joint laws, 67](../../consistency/law/README.md) · [Ellis interval experiment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6e20066f17a1100b3145adb66fe0b80022305eda/new/operational-geometry/README.md) · [Its locality model](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6e20066f17a1100b3145adb66fe0b80022305eda/new/operational-geometry/Locality.md) · [77B, the continuous obstruction](Radial.md)

Even knowing the anonymous response distribution to every actor, at every cohort size, can miss almost two full units of conditional mean price at the lower crossing. The hidden populations consistent with those readings form an exactly solvable finite problem. **Eleven fixed disjoint actor pairs** resolve it. No ten suffice. The experiment below fixes the reader, resets targets and controls which draws share one hidden population. None of these behaviors is a consequence of the variational objective.

## 1. The actual intersection with Ellis

Use the [F18 bank of 69](../../consistency/selector/README.md), 15 nonzero unsigned profiles represented by edges of six vertices with labels $(0,1,2,7,11,15)$ in binary. A profile is the XOR of its endpoint labels. Pairing $B(a,x)$ equals one exactly for two edges sharing one vertex. The turn $T_a x=x+B(a,x)a$ exchanges the two vertices of a. Fix a reader b with $B(b,a)=1$. The difference modulo two of its readings before and after this turn is $B(a,x)$. Restore by applying the same turn. Our native [Contact.obl](Contact.obl) checks these differences and restorations on all 225 nonzero actor and target pairs using basis readers. Summing the changed bits as **integers** over a supplied cohort gives the observable $h(a)$. Neither exterior identity nor matching between calls is disclosed. Binding and reset must be supplied.

These are exactly the turn, fixed-reader and anonymous count operations used on interval actors in [the pinned Ellis experiment, §§I–III](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6e20066f17a1100b3145adb66fe0b80022305eda/new/operational-geometry/README.md). There is a precise translation and a precise failure of identification. Write the five pins as $p_i$, $0\le i<5$. Map them to consecutive edges $(i,i+1)$. Their pairing matrices agree. The induced map of spans kills exactly the path radical $p_0+p_2+p_4$. Indeed the path matrix has rank four and the target space has dimension four with nondegenerate pairing. Positive interval sums $p_i+\cdots+p_{j-1}$ map bijectively to the 15 actors $(i,j)$.

For an exterior target v, the five responses $c_i=B(p_i,v)$ determine six bits $r_0=0,\ r_{i+1}=r_i+c_i$ over the binary field. The interval response is $r_i+r_j$. Thus the target determines a cut up to complementation. Its parity is $r_0+\cdots+r_5=c_0+c_2+c_4=B(p_0+p_2+p_4,v)$. The response factors through the four-dimensional quotient exactly when this parity vanishes. A nonzero F18 profile gives an even two-versus-four cut, with eight hits. Odd cuts have five or nine hits.

In an actual independent eight-site Ellis frame the three other sites cannot all pair to zero with the nonzero radical. Otherwise that radical would be orthogonal to the full basis. Hence at least one cut is odd. The total over 15 actors on those three targets **cannot be 24**: each contributes 0, 5, 8 or 9 and the only three-term decomposition of 24 is $8+8+8$. Every triple of nonzero F18 profiles gives 24, including repetitions. The calculation compares fixed cohorts across calls. The count interface is common, the feasible target populations differ. We infer neither cube locality nor physical site counts from the Pauli model.

There is also a genuinely anonymous version of the [triple test in 69](../../consistency/selector/README.md). For a fixed triple of mutually incident or repeated profiles the sum vanishes precisely on a triangle. For a uniform nonzero actor the parity of h is one with probability zero on triangles and $8/15$ otherwise, since it is the pairing against the sum. Thus one randomized mask estimates triangle frequency under the promise, using actual triple reuse. Four basis masks determine it exactly on a retained tuple. This is a different decision from testing the Ellis cube.

## 2. Which law is priced?

Fix the supplied trace-one W spectrum at squared radius two. Inside a context choose any probability w on the 15 unsigned edges. For the main theorem each draw has an independent fair sign. Conditional on w all draws are independent. For a single actor a the anonymous count on k draws has the conditional binomial law with parameter
$$H_a=(Aw)_a,\qquad A_{ax}=B(a,x).$$
The one-actor data are the marginal count laws for each authenticated actor separately. Across actors the caller does not learn which contexts were the same. In an extra **paired** control we keep the context and challenge two conditionally independent samples with actors a and b. This gives $E H_aH_b$. The two targets are distinct draw slots and may have the same value. Reusing a single target instead measures a different quantity. All prices for probes below are numbers of distinct exact settings, with no claim of a finite sampling budget for estimating probabilities.

Let $z=\sum w_a^2$ and D the conditional probability of disjoint edges in two draws. By the [price table](../../structure/transport/README.md) the normalized conditional iid price is
$$ L(w)=.14+4z+4.72D. \tag{1}$$
For arbitrary conditional signs add $4\sum_a(p_{a+}-p_{a-})^2$. Nothing in B detects this addition. If w itself is random, $E L(w)$ averages ordinary iid experiments within the contexts. Pooling the individual draws first gives a different single-population price $L(E w)$ fixed by the first moments of the actor readings.

The graph has eight neighbors at each vertex and four common neighbors for every distinct pair. Write J for all ones. Consequently
$$
 A^2=4I+4J,\quad A^{-1}=A/4-J/8,\quad
 H^TH=4+4z,\quad \sum_{a,b\ \rm disjoint} H_aH_b=24+4D .
$$
The last sum is ordered. It follows either by multiplying $A(J-I-A)A$ or by counting rows. Thus for a single fixed population the 15 means determine w. For arbitrarily mixed contexts, two actor slots suffice for the **mean conditional price**, using same-actor and disjoint-actor averages with the same context. Single-actor data alone fail in §3. With arbitrary signs, separately recover the signed mass differences by replacing each hit with the sign times the hit in a further instrument. The resulting vector is A times the signed mass differences, so its squared norm minus four times the squared mean sign recovers the additional term. Binary F18 alone supplies no sign tag.

## 3. All the hidden populations and the sharp price interval

The target is the retained frame of 69. With probabilities $d_i>0$ summing to one choose a center i, use the uniform five incident edges and fresh fair signs. For that frame, $H_a=4/5$ if a contains i and $2/5$ otherwise. Thus the target law has high probability $d_i+d_j$ on edge $ij$.

The one-actor count laws on **four** slots force the following exact reduction. Normalized falling factorial moments give $E H_a^r$ through $r=4$ for each actor. Therefore
$$ E[(H_a-2/5)^2(H_a-4/5)^2]=0.$$
Intersect the 15 full probability events. Write $G_a=(5/2)H_a-1$ for the high indicator. Since $\sum H_a=8$, G is a five-edge set. With $r_i$ its vertex degrees, $A^{-1}H$ gives
$$ w_{ij}=(r_i+r_j-2-2G_{ij})/10. \tag{2}$$
The [complete enumeration](graphs.csv) of $\binom{15}{5}=3003$ high sets leaves exactly the following. Every surviving w is uniform on a second five-edge set $G'$. Every distribution on the rows with $E G_{ij}=d_i+d_j$ is sufficient for **all** cohort sizes.

| High graph G | Rows | Actual support $G'$ | D | $L(w)$ |
|---|---:|---|---:|---:|
| Star | 6 | Same star | 0 | .94 |
| Two joined centers, two leaves each | 90 | Same centers, swap their leaf groups | 8/25 | 2.4504 |
| Pentagon plus isolate | 72 | Other pentagon on the same five vertices | 2/5 | 2.828 |

For a direct classification, no edge can have endpoint degrees summing to less than four and no nonedge less than two. With an isolate all other degrees are two by the total ten. With no isolate, a leaf must attach to degree at least three. Subtracting one from each of six degrees partitions the surplus four. Apart from the two listed positive-degree cases there are $(4,2,1,1,1,1)$, $(3,2,2,1,1,1)$ and $(2,2,2,2,1,1)$. The leaves either exhaust the only eligible center, leaving an impossible degree-two remainder, or have no center. In the two-center case each center needs the other. Formula (2) now verifies all supports and ordinary counting gives the table.

Four slots are necessary for this exact reduction. Randomly permute a uniform distribution on edges $01,02,03,04,15$. Its sums over a of $(5H_a)^r$, $r=1,2,3,4$, are $40,120,400,1464$ against $40,120,400,1440$ for a star. Random relabelling therefore matches every actor through three slots for a uniform latent center. For arbitrary positive d, replace a small uniform part of d by this example. Its fourth moment changes.

Take the [actual Beal selector](../../consistency/selector/README.md) $d=\lambda e_0+(1-\lambda)\mathbf1/6$, including the matched occupation law $\lambda=0$. For $0\le\lambda\le4/13$ the exact range of $E L(w)$ consistent with **all** single-actor count laws is
$$
 \boxed{\left[.94,\ .94+4.72\left(.4-.08\left(\frac{10\lambda-1}{3}\right)_+\right)\right].}
$$
Indeed $E r_0=1+4d_0=(5+10\lambda)/3$. Every row satisfies both $D\le .4$ and $D\le .4-.08(r_0-2)$. For mean degree at most two mix pentagons placing vertex zero on the cycle or off. For larger means mix pentagons with vertex zero on the cycle and double stars with vertex zero a center. This reaches the upper endpoint since the mean degree stays below three. In each case symmetrize the other five vertices, so the mean degree at zero and total five edges give the entire required high vector. The true retained frame attains the lower endpoint. Convex mixing fills the interval. These are genuine populations, with both slots conditionally iid. With unspecified signs the upper endpoint increases by $.8$, attained by polarizing each axis.

The occupation case assumes the reciprocal exposure experiment of 69 and two samples inside one held name. A clock marginal alone supplies no such common name. The operation count, entropy and price are different quantities.


## 4. Eleven pairs are necessary and sufficient

Give all the preceding one-actor data. As an additional setting accept the exact mixed moment of two **disjoint** nonzero actors in the same context on independent slots. Under the target $E G_aG_b=0$ for disjoint actors. Each added setting is therefore precisely a demand that the two high indicators do not co-occur. The equivalence uses the already known two marginal means. The full two-actor conditional count experiment gives no more on this support, since two binary marginals and their joint product determine their joint distribution. A call comparing the *same physical sample* twice is outside this model.

**Theorem.** For any strictly positive d the least number of added fixed disjoint pairs forcing the directing population to be the true retained-star mixture is 11. The same holds along the target branch of an adaptive exact-setting test. It concerns that fixed dictionary, not a menu with arbitrary signed sums of settings or unrestricted actor pairs.

Use the following [panel](panel.csv), in endpoint notation:
$$
 (01,24),(02,45),(03,12),(03,45),(04,13),(05,12),
 (05,13),(12,34),(12,45),(14,25),(14,35).
$$
Write $v=G-G'$ and $K=\sum_{(a,b)\ {\rm panel}}G_aG_b$. The certificate on **every** one of the 168 rows is
$$
 1_{\rm nonstar}\le 7K+v_{01}-2v_{12}+2v_{15}-2v_{45}. \tag{3}
$$
This is an integer inequality on the last two columns of [the ledger](graphs.csv), checked by both programs. The single-actor data force $E v=0$, because G and $G'=5A^{-1}H$ are affine functions of H and agree on every target component. Thus $P(\rm nonstar)\le7 E K$. The panel forces stars, whose mixture is unique from $E r_i=1+4d_i$. This also bounds the nonstar share under errors in the joint settings with exact marginal counts.

**Why ten fail.** A set of two or three nonstar rows with vector sum $\sum v=0$ gives a counterfeit unless some selected pair hits a row in the set. Indeed, by (2)
$$ G_{ij}+G'_{ij}=(r_i+r_j-2)/2 .$$
Their uniform mixture has mean high vector of the form $b_i+b_j$ with $b_i=(E r_i-1)/4$, $\sum b_i=1$. Signed coefficients are allowed at this step. Add mass ε of the mixture and use the remaining star weights $d_i-\epsilon b_i$, nonnegative for all sufficiently small positive ε since every $d_i>0$. This preserves the complete high vector, and it preserves every tested disjoint pair if all the rows avoid those tests. The price strictly increases by the table. Even complete single-actor data thus cannot close the ambiguity.

The exact finite certificate makes 81 two-row clauses and 420 three-row clauses by matching opposite sums among the 162 nonstar residual vectors. The vector entries are in $\{-1,0,1\}$ and distinguish the rows. Each clause consists of all disjoint actor pairs hitting at least one constituent row. We need only this subset of possible obstructions. Pad any candidate panel to ten. By six-vertex symmetry take its first disjoint pair to be $(01,23)$, since the construction works for every positive target regardless of how d transforms. Among these panels exactly **27,952** hit all two-row clauses. Every one misses a three-row clause.

For reproducibility, [check.py](check.py) maintains uncovered two-row clauses, available pairs and remaining slots. Pick a shortest available clause. Branch on its first selected pair, discarding earlier options and deleting hit clauses. A pair covers at most sixteen two-row clauses and the actual remaining maximum gives a further valid cut. Once all these clauses are covered, fill unused slots from the remaining options by the same first-choice recursion. At depth ten directly require a missed three-row clause. The branches partition possible panels by induction. [replay.py](replay.py) instead uses symplectic mask order, fixes the last commuting pair, calculates the inverse from the adjacency matrix and searches in descending order. The two log counts agree. Adaptive queries can follow their exact target response path in advance, so the same obstruction applies.

If a *randomized aggregate* counts as one setting, uniform disjoint-actor sampling on two conditional slots suffices using §2 and the already known z. It averages many different settings. For a deterministic single population the one-actor means already suffice. The number eleven depends on both the authenticated commands and the context that is shared.

## 5. Quantitative stability without exact single-actor data

Suppose each target mean of H errs by at most $\alpha$ and each of the eleven $E U_aU_b$ differs from zero by at most $\gamma$, where $U_a=(5/2)H_a-1$. Compute
$$
 q=\sum_a E[(H_a-.4)^2(H_a-.8)^2],\qquad
 \eta=5\sqrt q+62500q .
$$
These require at most four slots within each marginal context and two for each joint moment. There exists a coupled row $\widehat G$ from the table, with associated $\widehat H,\widehat w$, satisfying
$$
 E\|w-\widehat w\|_1\le(225/8)\eta,\quad
 \Pr(\widehat G\ \text{nonstar})\le
 77(\gamma+25\eta/4)+(665/8)(\alpha+\eta).
$$
Indeed round each H to its closer target value. The max rounding error t has $E t^2\le25q$, since the farther distance is at least .2. For $t\le.02$, the rounded sum differs from 8 by at most .3 and must equal 8 by its lattice step .4. The inverse entries have absolute value $1/8$, so every rounded weight differs by at most $15t/8<.1$. Its tenths lattice implies nonnegativity. For the remaining mass, at most $62500q$, choose any star. This gives $E\|\widehat H-H\|_\infty\le\eta$ and the first estimate by inversion. Each rounded product changes in expectation by at most $25\eta/4$ using $|U|\le1.5$, $|\widehat G|\le1$. Each mean residual differs from zero by at most $(5/2+75/8)(\alpha+\eta)$. Apply (3), whose absolute coefficient sum on v is seven. This is a bound for the directing population under conditional iid sampling. Exchangeability at four slots alone would not justify the binomial moments.

The [radial obstruction](Radial.md) shows explicitly how even all the binary labels can lose price information on a continuous spectrum. These contact theorems apply to the stated experiments and do not resolve the unrestricted $7/172$ crossing.

## Verification

From this directory with B and LEAN_PATH configured as in [Bundle 12](../../consistency/Replay.md), use

~~~sh
python3 -B check.py
python3 -B radial.py
python3 -B replay.py
lean -j1 Contact.lean
~~~

The first two scripts optionally accept --write to regenerate the native file or CSVs. [Primary log](check.log) · [Independent log](replay.log) · [Twin log](radial.log) · [Scalar lemmas](Contact.lean) · [Dependency log](lean.log). The circuit search is an integer computation. The conditioning, classification and infinite-rank arguments are written proofs.
