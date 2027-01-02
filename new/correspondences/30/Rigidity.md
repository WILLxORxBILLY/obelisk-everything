# Separation forces reconstruction

## The model and the exact unanchored obstruction

Let $V=\mathbb F_2^n$, $n\ge2$. A resident ordered frame is an invertible matrix X. Slot i contains the profile
$$p_i=(X e_i,X^{-T}e_i)\in V\oplus V^*.$$
The algorithm is supplied the *law* of this representation, not X. The canonical alternating form is $B((x,f),(y,g))=f(y)+g(x)$. A fixed calibrated reference bank spans A. It gives the linear signature $L(p)=(B(a,p))_{a\text{ in a basis of }A}$ with kernel $K=A^\perp$. Assume individual slots can be compared without changing them. Allow fusion, turn, crossing, comparisons on all generated profiles, Boolean processing on observed bits and unrestricted adaptive traces of these operations. Only the pairing reveals profile-dependent bits. In particular no raw coordinate inspection, equality oracle, data-dependent timing, dynamically supplied transverse reference or hidden register ID is available. Exposed extra observations enlarge the model.

**Completeness of the record.** The ordered signature list is a complete invariant of all such experiments. Every generated profile has a formal coefficient vector in the source and reference generators. The whole initial pairing matrix is known from the list, since the source-source block vanishes by duality and the reference block is fixed. A comparison is just contraction of coefficient vectors with this matrix. Fusion adds coefficient vectors. A turn adds a known multiple of one to the other and a crossing additionally exchanges positions. Any Boolean controller must therefore make identical choices at equal records. Induct over the trace, retaining coefficients even if distinct expressions happen to coincide as actual vectors. Conversely the record can be queried directly. This is F15–F16 applied to the F21–F22 continuation relation, including stopping decisions. Private random coins shared across two runs do not break the equality.

With no transverse coupling the sources span a totally isotropic subspace. They can generate only mutually silent profiles. F18 turns are idle there, F19 only reorders them, and F9 cannot manufacture a missing observation. This remains a countermodel if the ambient F2 structure contains positive pairs in a disconnected working sector. Even if one *selected label* is separately known, fix label 4 and take frames 0 and 16 of 29. Its local answer and the literal tag both differ. With access only to that one label, all its possible comparisons agree, even with limitless calibration. With all three slots but no reference, all internal pairings agree. Neither promises acquisition. F12 and F20 do not guarantee any particular contact.

## Rigidity theorem

Define
$$\mathcal D=\{(x,f):x\ne0,\ f\ne0,\ f(x)=0\}.$$
The following are equivalent.

1. For every frame the n signature columns are pairwise distinct.
2. $K\cap\mathcal D=\varnothing$.
3. The signature list determines the **entire ordered frame X**.
4. One can give every slot its prescribed answer for any fixed rule assigning distinct answers to the slots in each unordered frame, equivariantly under reordering.

The implication 4 to 1 holds even for a single such rule. A slot-number coloring does not meet the equivariance requirement. The result uses an arbitrary fixed linear signature on each slot, including coupled primal and dual coordinates. It does not require the signature itself to be a basis.

### Proof

Differences of two distinct coframed profiles have precisely type $\mathcal D$. In standard coordinates one is $(e_1+e_2,e_1^*+e_2^*)$. Invertible changes act transitively on nonzero incident vector-functional pairs, by taking the vector first in a basis of the kernel and adjoining a vector of evaluation one. This proves 1 iff 2. Swapping two collided slots changes the ordered frame and any equivariant distinct assignment, with unchanged record. This gives 3 or 4 implies 1, including every allowed adaptive experiment. Reconstruction implies 4.

Here is the key implication 2 to 3, with a polynomial decoder. Let $U=\{x:(x,0)\in K\}$ and $W=\{f:(0,f)\in K\}$. By assumption every mixed element of K has evaluation **one**.

* If both pure subspaces are nonzero, every nonzero vector of U pairs to one with every nonzero member of W. By additivity both have dimension one. There can be no further element. Otherwise its coset modulo $U\oplus W$ has four mixed elements, whose evaluations sum to one by the nonzero cross term, whereas four ones sum to zero. Use dual coordinates in which U and W are the first coordinate lines. The record gives all but the first rows of both X and $F=X^{-T}$. The missing row of each is the unique nonzero annihilator of the other matrix's known rows since $X F^T=I$. This recovers both.
* Otherwise exchange primal and dual if necessary so $W=0$. Let D be the projection of K onto the dual factor and let $d=\dim D$. For any $(x,f)\in K$ with f nonzero, varying x by U forces f to annihilate U. Choose a linear lift $f\mapsto(Hf,f)$ into K. Then $f(Hf)=1$ on $D\setminus\{0\}$. Consequently **d is at most two**. On a three-dimensional subspace the sum of a binary quadratic polynomial is zero modulo two, whereas seven ones give one. Also $Hf\bmod U$ is injective as a function of f because $W=0$.
* Choose coordinates with D spanned by the first d dual coordinates. The lower $n-d$ rows of F are now determined by the record, since every ambiguity has dual part in D. The first d rows of X form a basis of the common annihilator of those known rows. There are at most $|\mathrm{GL}_2(2)|=6$ possibilities. Each candidate determines F uniquely from the signature. Indeed any residual difference in the first d coordinates of the primal part with value zero forces the dual difference f to vanish by $f(x)=1$ for mixed elements. More explicitly, the first d coordinates of U vanish and the first d coordinates of H form an invertible d by d matrix. Use them to recover f from any representative of the observed coset. Then invert F and check the original record.

We show that no two candidates pass. Suppose X and Y pass. Let $\Delta=X+Y$, $\Gamma=X^{-T}+Y^{-T}$. The map $t\mapsto(\Delta t,\Gamma t)$ takes values in K. Because $W=0$, $\ker\Delta\subseteq\ker\Gamma$. The ranks are equal by the inverse-difference identity, so the kernels agree. The rank r of their joint image is at most d. Every nonzero element of that joint image is mixed and evaluates to one.

Normalize the primal by $X^{-1}$ and the dual by $X^T$, preserving evaluation. Write $G=X^{-1}Y$. Then $\Delta'=I+G$, $\Gamma'=I+G^{-T}$ have the same kernel N. They have the same image $J=N^\perp$ for the standard dot product, since the fixed spaces of G and $G^T$ agree and taking inverses preserves fixed spaces. J is nondegenerate. Otherwise choose a nonzero radical vector $u=\Delta't$ and use $\Gamma't\in J$ to contradict evaluation one. Therefore the ambient space splits as $N\perp J$, with G identity on N and preserving J. Rank one is impossible, as every invertible map of a binary line is identity. In rank two, write $G_J$ for the restriction to J. For $t\in J$,
$$
(\Delta't)\cdot(\Gamma't)
=t\cdot((G+G^{-1})t)
=\operatorname{tr}(G_J)(t\cdot t).
$$
The last equality is Cayley–Hamilton with determinant one. The right side is linear in t over the binary field. It cannot be one on all three nonzero vectors. Thus r is zero and the decoder is unique. This proves the theorem.

### Resources and classification

For $n\ge2$, $\dim K\le n$. In the one-sided case $\dim K=\dim U+d$ with $D\subseteq U^\circ$, and in the two-sided case it equals two. The minimum reference rank is exactly **n**, attained by reading just X. Precompute linear sections, annihilators and coordinate changes by Gaussian elimination. The decoder takes $O(n^3)$ binary operations, $O(n^2)$ bits of working memory and at most six completions. No frame-sized lookup table is needed for inversion. An arbitrary requested assignment can of course have its own additional evaluation cost.

For $n\ge3$ the number of rank-n banks counted as subspaces is
$$2\left(1+(2^n-1)+2{n\brack2}_2\right),\qquad
{n\brack2}_2=(2^n-1)(2^n-2)/6.$$
Indeed the two-sided case is excluded. On one side choose D of dimension 0,1,2. Necessarily $U=D^\circ$. A lift modulo U is then a form on D with quadratic value one off zero. Dimension zero gives one choice, dimension one gives one, dimension two gives two (both diagonal entries one and off-diagonal entries summing to one). The second orientation is disjoint. The counts are 44 and 172 at n=3,4. [banks.py](banks.py) tests every one on all 168 and 20,160 ordered frames respectively.

**Sharper observation bill.** The optimal worst-case binary query count for **identifying X** is $n^2-1$. Read the first $n-1$ columns of X. Compute their unique nonzero annihilator f. The last column has f-value one, so omit one coordinate with nonzero coefficient and solve for it. This uses just n fixed reference directions with adaptive choice of the omitted address. Counting gives the matching lower bound
$$|\mathrm{GL}_n(2)|=2^{n^2}\prod_{i=1}^n(1-2^{-i})>2^{n^2-2},$$
by bounding the product from i=2 below by one minus the finite sum, strictly above 1/2. Binary decision trees therefore need at least $n^2-1$ bits. The rank lower bound is about the available linear span, and this depth bound concerns full identification. Neither is a depth lower bound for the bit alone.

### Application to 29 without a label input

The seven outputs are the literal tag and two bits of color for each of three slots. [Receive.obl](Receive.obl) uses three fixed F8 probes of packed values 16,40,13 (ordinary dot masks 2,5,41) for each slot. All 168 resulting signatures are distinct. The circuit is synthesized offline by binary elimination on monomials of these nine answers, then compiled to shared F9 change and F2 other. It contains **9 comparisons, 136 shared changes and 458 XOR gates**, plus a supplied constant one and a separate test harness. Its naive allocation keeps up to 604 computed bits before reclamation. The lookup target was specified at compile time in 29. Runtime inputs are three unnamed profiles. Gold columns and checks have no path to the decoder's outputs. [native.py](native.py) regenerates the receiver and verifies a wrong comparison is rejected. A readout with three separate slots and unknown order is different from the symmetric tag task. No actual charge flag or physical apparatus is instantiated by the tables.

For three slots [banks.py](banks.py) enumerates all 2,825 subspaces of the six-dimensional comparison space. Rank two suffices for the literal tag alone, with 10 of 651 banks successful and none in rank one. Exactly 44 of 1,395 rank-three banks suffice for the full repaired answers. This separates literal acquisition from source-coordinate reconstruction.

## How much of a frame survives anonymous turns?

Allow arbitrary calibrated probes, but expose just the common sweep R of [Acquisition](Acquisition.md) and no internal addresses. Put $G=XX^T$. In the split coordinates
$$R(u,v)=(Gv,G^{-1}u).$$
Indeed the two diagonal identity contributions cancel since $XF^T=I$. Thus two frames have identical accessible dynamics iff $Y=XO$ with $OO^T=I$. A distinct response can be read by a basis probe and a separating F8 comparison. Unrestricted adaptive reuse cannot do better, since identical linear maps compose identically. Self-comparison alone reads the diagonal information $s=(X\mathbf1,X^{-T}\mathbf1)$, as proved in Acquisition.

For n at most three, every binary orthogonal matrix is a permutation. Each column has odd weight, and in dimension three the only alternative is the all-ones column, which cannot be orthogonal to another odd column. For every $n\ge4$ the transvection $I+vv^T$ with v supported on four coordinates is orthogonal, involutive and not a permutation. Thus even complete anonymous access loses the unordered frame in higher dimensions. In dimension three even s alone indexes the 28 unordered frames, by the explicit bijection in 29. Five aggregate linear bits identify it optimally. Read its first three bits and then two of its last three, inferring the omitted bit by odd evaluation.

**Exact address threshold.** In addition to anonymous sweeps, permit opening individual slots, at which point their full profiles can be acquired. The minimum number of distinct openings to recover the unordered frame is $\max(0,n-3)$. Equality of the opened columns forces O to fix each corresponding coordinate and hence be orthogonal on the remaining coordinates. With three left only permutations survive. Conversely after any adaptive transcript leaving four slots unopened, use the four-coordinate transvection on those slots. It preserves all previous answers, including the sweep, and changes the unordered frame. The argument applies to a stopping policy by following the same transcript. For construction read G by n basis sweeps with n bit comparisons each. Open the indicated columns using n primal reads each. Their duals follow from $G^{-1}X=F$. Subtract their outer products from G. The residual matrix has column space the remaining at most three primal columns' span. Enumerate the at most 168 ordered bases of that space and match their outer-product sum. This takes polynomial work, at most $n^2+n\max(0,n-3)$ observed bits and $n^2$ hidden turns for acquiring G, excluding optional probe cleanup. This is a bound on this construction and an exact minimum on distinct openings.

These are claims about trusted mathematical inputs and transformations. Identifying X in this model never proves the identity of a physical token.

**Turn-only implementation of a slot read.** Even when the slot has only the actor role, $B(a,T_p a)=B(a,p)^2=B(a,p)$. One turn followed by a local comparison and one turn to clear the probe implements that slot query. Hence a source with individually addressable actor turns and local comparison realizes the bank test with two actor turns per observed bit including cleanup. The coded receiver can spend 18 turns for nine bits. The aggregate receiver spends six for the literal. In either case the supplied fixed reference profiles are independent of the unknown input. If even fixed asymmetric reference access is forbidden, only the negative theorem applies.
