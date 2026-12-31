# 16 · Where 0, 2 and 3 come from

[Explorer](arrow.html#pair) · [15 · Arithmetic from the braid](REPORT-15.md) · [13 · Exterior laws](REPORT-13.md) · [Lean proof](direction/Orbit.lean) · [Native instance](direction/Orbit.obl) · [Replay](CHECKS.md)

There is an intrinsic finite count in the crossing law. It is exactly the loading table of 13. There are two independent ways to single out that table, one by counting moving positions and another by asking a single incoming column to recover both the original target and all the actors. **Only the first count exists before we ask for a record.** Neither a requirement to store the count nor a requirement to recover the past follows from F19.

## 1 · Count the moved positions of a pair

Work with nonzero, separated binary profiles as in [F8](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). Write $B$ for comparison, $T_a b=b+B(a,b)a$ for the total turn and $\sigma(a,b)=(T_a b,a)$ for [F19](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md). Define

$$K(a,b)=|\{w\in\operatorname{Orb}_\sigma(a,b):\sigma w\ne w\}|.$$

This is the size of the support of a permutation restricted to one orbit. It counts alternatives in a finite diagram. Nobody has to execute the crossings.

| Input | Successive positions up to first return | Period | Moving positions |
|---|---|---:|---:|
| Equal | $(a,a)$ | 1 | **0** |
| Distinct, silent | $(a,b),(b,a)$ | 2 | **2** |
| Positive, $c=a+b$ | $(a,b),(c,a),(b,c)$ | 3 | **3** |

The first two rows follow immediately. In the third, all three pairs compare positively by alternation and bilinearity. The three profiles differ, and the next step returns $(a,b)$. This proves the count, including the difference between period one and empty support. [Lean](direction/Orbit.lean) gives a duplicate-free list whose membership is equivalent to being moved and reachable by any number of crossings. The proof needs no finite ambient dimension. In rank four there are 15, 90 and 120 ordered inputs respectively.

Two cross-checks are useful.

* $K\bmod 2=B$. The **parity of the moving support** recovers the original comparison. Reversing the crossing gives exactly the same support. Nothing in this statistic selects a temporal orientation.
* The product of the two total turns has orders 1, 2 and 3 respectively. For distinct silent names the turns commute by conjugation and are distinct. Indeed the image of $T_a-I$ is the line of $a$ by separation. In the positive case $T_aT_bT_a=T_{a+b}=T_bT_aT_b$ gives cube one, and the product moves $a$. The silent swap is still a crossing of two factors. There is no successful silent hit in a guarded word.

The binary comparison by itself distinguishes two values. The crossing support distinguishes equality from **different** silent names as well. Neither a background numbering of profiles nor a selected representative of the three-cycle enters the definition.

## 2 · Which use of that count is forced?

Here is one precise extra premise. Load a link with the number of moving phases selected from its orbit, at most once each, with no distinguished phase. Formally the selected subset must be invariant under the cycle. A transitive cycle has just two invariant subsets, empty and full. Parity forces the full positive cycle. For a distinct silent pair the empty subset is compatible with parity. If links must detect such a swap in the shear model below, the empty choice fails. Thus this phase-counting interface forces all three values. Equivalently one may simply take the support of the crossing as the observable. Counting cycles instead of their members changes the answer.

There is a stronger consequence of **how** one counts. Work in the connected ring of 15. Suppose disjoint alternatives add, and one elementary alternative has value $e$ with $e^2=e$ since pairing two singleton alternatives again gives a singleton. With support loading the initial links are $0,2e,3e$. Every reachable link under forward and inverse shears belongs to $\mathbb Z e$. Indeed

$$(ne)+(me)=(n+m)e,\qquad (ne)(me)=(nm)e.$$

This works even in a noncommutative ambient ring with no identity. The unique ring map from the integers taking $1$ to $e$ has kernel $d\mathbb Z$ for some $d\ge0$. In rank at least four $3e-2e=e$, so the subring **generated** by the initial values is exactly this image. This does not claim all elements occur on actual paths.

**Dichotomy.** Exact recovery at unrestricted lengths in this fixed table is equivalent to $d=0$. A positive $d$ puts every link in a finite cyclic ring, contradicting the fibre counts of 14. With $d=0$ the copy of the integers is faithful, so the inverse of 13 applies verbatim. The same conclusion holds on the plane with only $3e$ loaded. An ambient continuum of possible values is of no help if the counting part closes up. Conversely, the integer construction supplies the full record without any other writable state.

Counting, the singleton convention and faithful recovery are hypotheses. For example, reduction modulo four keeps all three loading distinctions, the braid, inverse updates and the binary projection. It separates some histories and necessarily loses others. In fact in the plane two hits by one actor restore reciprocity and four restore the initial table. Starting at $c=a+b$, the words $a^4 b^4$ and $b^4 a^4$ collide even with full evidence.

## 3 · A second derivation by the readout requirement

Keep the normalized directed shear over the ordinary integers. Allow any uniform nonnegative loading $0,s,p$ on equal, distinct silent and positive pairs. Projection requires $s$ even and $p$ odd. The target is loaded like its starting profile $x$. Use a fixed bank of all nonzero actors. Let $h_i=H(i,t),g_i=H(t,i)$, and denote the symmetric actor block by $K$. A successful call of $a$ gives

$$ h'_i=h_i+K_{ia}h_a,\qquad g'_i=g_i-K_{ia}g_a. $$

The pivots are unchanged. These formulas are the specialization of 15, and they preserve the decorated crossing identities by 13. The following bounds are exact in this family.

| Required recovery at unrestricted horizons | Least $s$ | Least $p$ |
|---|---:|---:|
| Starting profile and word from incoming links alone | 2 | **3** |
| Starting profile and word from both directions | 2 | **1** |
| Word from incoming links with start supplied | 2 | **1** |

The silent column applies in full nondegenerate rank at least four. Rank two has no distinct silent pair. No duration is needed in any row.

**Silent necessity.** With $s=0$ two different silent actors leave each other's pivots unchanged. The two shears commute on the whole table. From a target comparing positively with both, either order succeeds with the same partial action, length and final table. In paired-bit coordinates take actors 1 and 4 from target 10. Such a target always exists for two independent names by separation. This also rules out leaving out just one silent orbit if both its links vanish.

**Positive necessity in the first row.** Let $p=1$ and $B(a,x)=1$. A first hit of $a$ from $x$ and a first hit of $x$ from $a$ both give $h'=K_{:x}+K_{:a}$ and the same binary endpoint. Even the duration agrees. They have different complete partial actions. It would be wrong to use this as a collision in a prescribed effect fibre.

**Sufficiency.** Initially the only zero identifies $x$. A hit has a positive pivot by parity and nonnegativity. For $s,p\ge2$, every nonpivot exceeds the pivot after every hit. The least entry identifies the actor and subtraction undoes the step. For $s\ge2,p=1$ the first call leaves exactly two minima of value one at $a,x$. Every other entry is at least two. At these minima $g'_a=1$ and $g'_x=-1$, so reading the opposite link resolves the tie. Alternatively a known start resolves it. After that first hit all incoming links are positive. Every further hit has a **unique** minimum since it adds at least the pivot to a strictly positive old entry. Undo such steps in reverse order, subtracting on $h$ and adding on $g$, until the tie or the initial zero. This proves all three rows. A supplied complete partial action also suffices with the incoming column, since its endpoint is known from parity and the partial action is injective.

Thus **the F19 support is also the componentwise minimum for independent decoding of a single incoming column**. The stronger readout requirement is doing work. The value three is avoidable in the original effect-fibre test.

## 4 · A third strand can distinguish repeated crossings

Now cross the **same two slots** repeatedly, following F19 through swaps. This is a different experiment from a fixed actor bank acting on one target. Their two mutual links are initially equal to $k$. The actor stays fixed and simultaneous transport preserves the pairing, so crossing swaps the two links and leaves both at $k$ forever. Observing only these links cannot reveal the number of crossings.

Take a third, distinct slot $z$ whose own expression is unchanged. Its two incoming-to-pair readings $u,v$ in position order, and its two reverse readings $u^*,v^*$, obey

$$ (u,v)\longmapsto(ku+v,u),\qquad
(u^*,v^*)\longmapsto(v^*-ku^*,u^*). $$

The first map has inverse $(w,u)\mapsto(u,w-ku)$. For positive integer $u,v,k$ the new first entry strictly exceeds the old first entry. Its growth factor tends to $(k+\sqrt{k^2+4})/2$ by the second-order recurrence. Starting with the same readings in both directions, the reverse first entry has strictly smaller absolute value after the first crossing and thereafter by the triangle inequality and induction. Consequently this particular three-slot table registers both divergence and an unbounded count of repetitions. The bare pair's link table does neither. An ordinary slot suffices. Its role is relative to the pair being examined.

This calculation locates a possible mistake. After three positive crossings the **binary** pair returns, but the lifted readings to the third slot have changed. Recomputing the support on the current binary names at every step erases the difference. Computing it instead on the orbit of the entire lifted table gives infinite support here. The finite count is a loading rule, never a justification for resetting the links after each interaction. The silent example concerns the total algebra only.

## 5 · Full rank-four audit

From 1, enumerate all $8^8$ successful words of length eight. Require the common annihilator of the actors to be zero, hence a singleton domain. Test the three endpoint representatives 1, 2 and 4, checking counts on every endpoint. For each representative, [unit.cpp](direction/unit.cpp) inverts both directions together without giving the decoder the start, length or word. It then sorts exact residue bit planes to find the smallest common modulus $2^b$ per link that separates the words **within** the given fibre. The first bit is fixed by the endpoint. These figures are widths per link for a specific representation, distinct from optimal offline bits per whole record.

| Endpoint | Histories | $p=1$ incoming / both | $p=3$ incoming / both |
|---|---:|---:|---:|
| Same | 991,872 | 11 / 10 | 13 / 9 |
| Positive | 1,053,864 | 11 / 11 | 13 / 11 |
| Different silent | 1,075,200 | 11 / 11 | 14 / 9 |

Both have $s=2$. The [new output](evidence/unit.txt) gives all prefix counts and six last collisions. A [second implementation](direction/verify.py) checks each pair on the entire directed table against the complete partial maps and adjacent moduli. The $p=3$ controls are from [14](REPORT-14.md). With the unit loading, incoming widths all improve and two joint widths worsen. No global optimality claim follows.

The conclusion is conditional in both directions. The original braid already contains precisely the moving finite sets needed for the numbers. Turning those sets into persistent relations, treating composite alternatives as products and demanding exact recovery all go beyond the binary braid. Even a perfect readout of a path supplies no law requiring any path to be taken.
