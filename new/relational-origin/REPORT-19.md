# 19 · When one doubled hit forces a degree

[18 · The local question](REPORT-18.md) · [Lean proof](persistence/Degree.lean) · [Finite audit](evidence/degree.txt) · [Replay](CHECKS.md)

**Main reduction.** If the same actor names implement the F19 crossing on the entire enlarged system, one can test persistence on just **one doubled edge**. If it persists, the final state determines the signed number of calls. No hypothesis about the recovery of any two words of equal length is needed. The quadratic lift in 18 avoids this conclusion precisely by changing the lifted actor in a crossing.

The two occurrences of “if” matter. F19 is an identity on the original profiles. Requiring the same identity with the same names upstairs is an additional compatibility question. Requiring a doubled hit to remain distinguishable at unrestricted horizons is an extra observation question. The bare axioms settle neither in favor of a persistent exterior.

## 1 · A test across a single cut

Let $V$ be the separated binary alternating space, with all nonzero names available. Fix a loading $s=L_x$ over a nonzero $x$. Each $U_a$ is a permutation of the enlarged states projecting to the **total** $T_a$. On the enlarged states require

$$ U_a U_b=U_{T_a b}U_a. \tag{N}$$

Products in formulas act from right to left. Use the old guard to distinguish effective paths from algebraic calculations. Algebraic rewrites are never assumed to be executable hit paths. Choose any $a$ hitting $x$. Write $Z=U_a^2$. Consider this condition on one subset of the fibre above $x$.

$$\boxed{\qquad s\in D,\quad ZD\subseteq D,\quad s\notin ZD.\qquad} \tag{C}$$

A reading with this cut accepts the loading and is closed under the double. No member crosses into the loading on a double. One may equivalently use $Z^{-1}$ instead. The test need not identify a single mixed word. This is a local invariant certificate with an unrestricted set of values. On a restricted device the set has to be accessible if the certificate itself is to be read.

**Theorem.** Under (N) the following are equivalent at a fixed loading.

1. Condition (C) holds for one enabled double.
2. No positive power of that double restores the loading.
3. No nonempty effective forward path restores the loading.
4. For any two products of the total lifted turns and their inverses, equal final states from the loading imply equal **signed degrees**. Each occurrence of $U_b$ contributes $+1$ and each inverse contributes $-1$.

With equivariant loading and the relabelings by the original turns, this holds simultaneously at all nonzero starts. Even products from different starts ending in the same state have equal degrees. In particular the no-fresh-return criterion for all starts of 17 is equivalent to the one cut (C).

**What is new relative to 13 and 17?** The slide obstruction in 13 loses a particular pair of equal-length words. Report 17 deduced separation of the two signs from the absence of a positive path between loadings. Here a single repeated-edge test decides that global question under (N), and even forces all unequal signed lengths apart. The proof uses a finite local set of names and works without an ambient finite-rank bound.

## 2 · Extracting one common operation

The original $T_a$ is involutive. Move $U_b$ past two $U_a$'s in (N). This proves that $U_a^2$ commutes with every generator. Conjugating $U_a^2$ by $U_b$ also gives $U_{T_ba}^2$. Therefore the squares are identical along every orbit of names.

There is only one nonzero orbit. Positive $a,b$ are exchanged by $T_{a+b}$. For distinct silent names the independent comparison functionals admit a common positive witness $c$. Move $a$ to $c$ and $c$ to $b$. Hence **every square equals $Z$**, central, and $U_b^{-1}=Z^{-1}U_b$. This already supplies the relationship between reversing an occurrence and repeating it. The original projection forgets $Z$.

The comparison here is exact. Fixing a decorated actor as a symbol for every later use does not itself imply (N). The right hand side of the decorated relation generally involves $U_{U_a b}$, which can differ from the initial lift of $T_a b$.

## 3 · Why mixed returns are controlled by one double

Every positive product can be written $Z^k U_r$ with $r$ a list of distinct names and length $2k+|r|$. To see it, take any repeated name. In $U_a U_v U_a$ move the first $U_a$ to the right through the entire intervening list, replacing each $b$ by $T_a b$. The pair meets and contributes $Z$. Remove both letters and repeat. Length decreases by two. The other letters stay inside the original finite binary span. Neither termination order nor uniqueness of $r$ is needed.

For a signed word $w$, replace inverses by $Z^{-1}U_b$. Degree is still counted by $2k+|r|$, now with $k$ integral. Apply the procedure to every power of its product $g$. Only finitely many duplicate-free lists can occur in this one span. Some two powers $i<j$ give the same remainder. Cancelling gives

$$g^{j-i}=Z^{k_j-k_i},\qquad 2(k_j-k_i)=(j-i)\deg w. \tag{*}$$

This is a proof about the permutations. It never asserts the physical supply of a list of past calls. Even in infinite rank the span of a *given finite word* is finite.

If $g$ fixes the loading, a nonzero degree would give a nonzero power of $Z$ fixing it. That contradicts 2 since $Z$ is invertible. Apply this to $g=U_v^{-1}U_w$ to get 4. Obviously 4 implies 3, and 3 implies 2 since the chosen actor stays enabled upon repetition. Finally 1 excludes a positive return by induction, and in 2 one can take $D=\{Z^n s:n\ge0\}$. This proves the equivalences.

For different starts, suppose $g$ takes $L_x$ to $L_y$. For $x\ne y$ exchange $x,y$ by a base symmetry. For a silent pair take $w$ positive to both and use the commuting product $T_wT_{w+x+y}$, for a positive pair use $T_{x+y}$. The relabeled signed product of the same degree now takes $L_y$ to $L_x$. Concatenation would fix $L_x$ with twice the degree. Thus $\deg g=0$. Taking the difference of two proposed products proves the cross-start assertion.

**Formal proof.** [Degree.lean](persistence/Degree.lean) derives centrality and common squares from involution, crossing, surjectivity and a two-step connectivity witness. It proves the distinct-letter reduction and equal lengths from a fixed loading for any finite closed name set with an injective common square. Its proof even avoids negative products. If $v,w$ agree at $s$ and $|w|>|v|$, apply the reversed list of $w$ to $v$. This maps $s$ to $Z^{|w|}s$. Its $n$th power maps $s$ to $Z^{n|w|}s$ by commutation. Extracting squares and cancelling them leaves a duplicate-free list taking $s$ to $Z^j s$ with $2j\ge n$. Finitely many lists cannot hit arbitrarily late positions of that injective orbit. The signed reduction, profile geometry and cross-start extension are written proofs. [Cut.lean](persistence/Cut.lean) checks the one-cut equivalence.

## 4 · Exact algebraic scope

There is an exact universal answer for transformations with unchanged names. Form the group $G$ presented by the $u_a$ and (N). This is the associated group of the conjugation-type operation on names, a standard construction for racks. Let $H$ add the relations $u_a^2=1$. Give $H$ the parity character $\eta$ sending each generator to one. Then

$$\boxed{\quad G\simeq\{(h,n)\in H\times\mathbb Z:\eta(h)= n\bmod2\}.\quad}$$

Every named lift factors through the presentation. The map to $H$ and degree has kernel contained in the normal closure of the common square, hence in its cyclic subgroup by centrality. The square has degree two, so the kernel is trivial. Lift any $h$ and adjust the degree by squares to obtain every compatible pair. This proves the formula without any claim that a particular device can distinguish all these elements. At finite rank $H$ is finite by the distinct-name reduction. At arbitrary rank it is locally finite. Any abelian image of the generated group is cyclic since the generators are conjugate. Its universal abelian quotient is exactly $\mathbb Z$, by the degree map.

For ranks two and four the factor $H$ is respectively $S_3,S_6$. In rank four take even subsets of six places modulo complementation with comparison by intersection parity. The radical in the even subsets is precisely the all-ones line. The fifteen nonzero classes have unique two-element representatives. Turning by a pair is the transposition of its two places. The adjacent transpositions generate all the names by (N). Their involution, distant commutation and adjacent braid relations follow from (N), so the standard presentation of $S_6$ bounds $H$ from above. Its action gives the reverse bound. In the plane use the three transpositions on three places. No identification of $H$ with the symplectic group in other ranks is needed.

**Least live record in this class.** With the target visible and equivariant loaders, every persistent implementation of (N) refines the pair (current target, signed degree) on generated states. This pair itself is sufficient. Thus unlike the unrestricted class of 18, the least record exists up to renaming. If the starting target must also remain visible, retain it in both the lower and upper bounds. If the complete total permutation must be retestable, retain it as a further factor. A complete guarded domain is a different demand.

An implementation can derive the degree increment from actual incident comparisons. At an effective edge $x\to y=x+a$, the changes read by stationary probes are

$$\delta_i=B(i,x)\oplus B(i,y)=B(i,a).$$

At finite rank $N$ there are exactly $2^{N-1}$ positive changes by nondegeneracy. Pool them by disjoint addition and divide by that constant. Equivalently take the mass of the moved support of $T_a$ on all profiles in those units. For the total extension use the actor row $B(i,a)$ directly, even on a silent target. A silent non-call contributes nothing to an effective run. Store the signed sum and the target. The inverse subtracts the same contribution. The sum respects (N) because both sides contain two factors. If the row is available via the actor, it can be normalized once by symmetry. If it is to be measured on a distributed boundary, access to those changed incidences and pooling need a realization. No clock or length is given as an input. **The derived register is exactly clock-equivalent on positive paths**, and costs $\Theta(\log(T+1))$ bits through $T$. Requiring (N), permanent use distinction and absence even of an internal degree is inconsistent.

## 5 · Why the name requirement cannot be omitted

In the quadratic control from 18 the common square fails. On the plane at $x$, applying $a\ne x$ twice creates a nonzero quadratic increment, but applying the total $x$ twice to its own loading gives zero. The two lifted squares differ. At the same time every pure nonempty path from any loading remains detectable. Indeed $a$ and $axx$ already agree from $x$. Thus a persistent decorated lift can forget duration.

Conversely, nonrecurrence of every single doubled edge alone is insufficient without (N). Start with any plane target, signed degree register initially zero and weights $+1,+1,-2$ on the three **named** actors. Each total step adds its weight and performs the old turn. Every single repetition is aperiodic. The effective triangle conversely uses all three actors once, restores its initial target and has net weight zero. This version intentionally distinguishes a name. If full relabeling symmetry is desired, use the lattice $\mathbb Z^3/\mathbb Z(1,1,1)$, adding the corresponding basis class per actor. Permuting names permutes coordinates, and all three squares are nonrecurrent while the same triangle disappears. The projected incidence, F19 and guard all survive. The unchanged-name identity upstairs fails.

The separation from full trace recovery is absolute. With (N), $U_b U_a^2=U_{T_ba}^2 U_b$ already gives the slide collision of 13. At rank four, silent actors commute. The degree forced here is all the unbounded information needed for a pure use test in this particular class. It cannot repair erased spellings.

**Finite controls.** [degree.py](persistence/degree.py) enumerates the plane with 1, 2 and 3 hidden values over each nonzero target. It tries every permutation lift of the first two actors. Conjugation fixes the third. The counts satisfying (N) are 1, 8 and 216. Of the last 216, 72 have square period three at the designated state, the others period one. It also tests square extraction on all 29,523 nonempty words through nine in rank two and all 54,240 through four in rank four, with the base permutation and exact length as controls. The exhaustive runs test consequences, not the all-length equivalence.
