# A distance bound for deep reuse via simultaneous affine cuts

Start at the six-label axes of Reports 25–27. Work over the binary field. At axis i there are kᵢ independent sites and a class sign Qᵢ. The free readings include 1. The only imported lower bound needed is [Report 26 §2](../fives26/saturated/README.md#2-any-inhabited-affine-slice) that making Qᵢ free on an inhabited slice costs at least kᵢ free equations. Each selected nonzero output parity has this obstruction on every axis it selects. The common origin is inhabited. Free equations here are conditions in a lower-bound proof, never free tests added to a running program.

## 1. A simultaneous cut

Write the n binary products as a column G. Operand pair i consists of free readings plus paid row masks aᵢ,bᵢ on G supported strictly below i. At an attained point p denote the **actual operand bits** by uᵢ,vᵢ. For gate subset m define

$$
\Omega(m)=\sum_{i\in m}a_i\wedge b_i,\qquad
H(m)=\sum_{i\in m}(e_i+(a_i\mathbin{\&} b_i)+v_i a_i+u_i b_i).
$$

Here & means entrywise product. The wedge has coefficients $a_j b_k+a_k b_j$ for j<k within a pair. H is a unit triangular linear isomorphism in m.

**Lemma.** If Ω(m)=0 then H(m)G agrees with a free reading on a slice through p defined by at most |m| free equations. The same result holds after previous cuts through p under which some paid masks U have become free. Reduce aᵢ,bᵢ and eᵢ modulo U first, using one fixed linear system of quotient coordinates. Compute & on the reduced masks. The reduced H need only be interpreted modulo U.

**Proof.** Write s=|m|. The selected 2s operand bits y equal f+Mt with f free and t the remaining paid coordinates, using any free expressions available on the current slice. Let P be the sum of the s pair products. Its polar form B is nondegenerate alternating. Then Ω=0 says the columns of M span an isotropic W since all off-diagonal entries of the restricted polar vanish. Extend W to a dimension-s isotropic space L. Indeed while its dimension d<s the orthogonal complement has dimension 2s−d>d, so one can adjoin a vector.

Impose y−y(p) in L by s equations from the annihilator of L. They are free since L contains the image of M. On that flat P is affine, with increment on w in L equal to P(w)+B(y(p),w). Extend this linear functional arbitrarily off L. Applied to y the coefficient on each paid coordinate j is fixed by evaluation on column j of M. It is the sum of the corresponding entries of $a_i\mathbin{\&}b_i+v_i a_i+u_i b_i$. But P(y) is the XOR of the selected Gᵢ. Moving the paid coefficients to the other side gives exactly the claim. No arbitrary input on the flat needs to be attainable.

In the formal model where f varies independently in the whole operand space and t is arbitrary, the test is exact for making this *one identity P* affine jointly on f,t by equations on f. All vertical directions survive so Ω must vanish, and the surviving horizontal directions must span an isotropic space of dimension at most s. At least s independent equations are necessary in this model. Real circuits can have additional dependencies. No such necessity is inferred for their attainable rows.

## 2. Consequence for any number of outputs

Suppose r independent outputs, one per axis with the obstruction above, have paid mask space X. Work at the common origin. Then
$$
 C=H^{-1}(X)\cap\ker\Omega
$$
is a binary linear code of length n and dimension $d=r-\operatorname{rank}(\Omega|_{H^{-1}(X)})$. Every nonzero word m has weight at least the **maximum** kᵢ among the axes selected by H(m). Apply the lemma separately on each such axis. Thus for positive d, setting k=min kᵢ, the usual Griesmer argument gives
$$
 n\ge\sum_{j=0}^{d-1}\lceil k/2^j\rceil.
$$
For completeness, remove the support of a minimum word of weight w. Only its span can disappear. Every word outside that span and its translate both weigh at least w, so each has at least ⌈w/2⌉ ones outside the support. Iterate the argument. This extends the output-weight reasoning of Boyar and Find [Theorem 3](https://arxiv.org/abs/1407.6169) to a computable subcode under deep reuse and the occupied-slice hypothesis. It does not apply the shallow bound directly to deep outputs.

In particular two fives with n=7 require a nonzero Ω on the pulled-back answer plane, since 5+3=8. At least two of its three nonzero words have nonzero Ω. The conclusion also applies after conditioning on j free equations through the origin with thresholds kᵢ−j. If quotienting U, take a linear section of the reduced H on the selected output space, assuming these outputs remain independent modulo U. Such a section exists. Eliminate highest pivots of U first. On nonpivot gate indices the remaining H rows are unit triangular as no reduction increases the largest index. Recompute Ω on these reduced masks. This gives further necessary conditions, not a sufficient test for legal operand grids.

## 3. A strict seven-product control

Use zero-based gate indices with eᵢ encoded by 2ⁱ. The first four mask pairs are (0,0), followed by (6,11), (3,13), (3,13). Take separate answer masks 48 and 84. Their XOR is 100. All three reach past the first five gates. There are only four syntactically free-operand gates. Both signed bounds equal 5 and the previous corner iteration keeps **all 16,384** rows on both axes, free rank 15 including unit before adding the opposite answer and paid rank six after it. These are unrestricted candidate rows, not a realizable label grid.

At the normalized common origin H(100)=100 and Ω(100)=0. In fact set one free operand of gate 2 to zero and equate corresponding operands of gates 5 and 6. Both differences are free because their earlier masks coincide. Then $G_2+G_5+G_6=0$. Thus three equations make the mixed answer free, contradicting five. This is a strict improvement over the listed signed and corner screens even after enforcing the first-answer support condition. It does not exclude all seven-gate templates.

## A strengthened bound when paid coordinates can be removed

Normalize all operands to vanish at the common origin. Call a set P of gate indices removable when at each i in P the support of at least one of its two operand masks is contained in P. Process P chronologically. One free zero equation per gate suffices to make that chosen operand zero, since all its paid dependencies have already been zeroed. Every equation keeps the origin. Assume no correctness beyond this inhabited slice.

Let π retain coordinates outside P. For i in P, π annihilates H(eᵢ) since π annihilates both eᵢ and the entrywise product of its operand masks. Also the projected wedge of that pair vanishes. For all other gates π commutes with the entrywise product. Therefore H and Ω after erasing P agree exactly with their projections on every original word m, using π on both slots of Ω. Applying the simultaneous cut on the remaining coordinates proves
$$
(\wedge^2\pi)\Omega(m)=0 \quad\Longrightarrow\quad
|m|+|P\setminus m|\ge \max\{k_i:\ i\text{ selected by }H(m)\}.
$$
This is stronger than demanding a nonzero original polar for a short word. In particular remove all gates one can remove **within** m by a forward scan. If m is short, some wedge sum must survive even that deletion. More generally minimize the extra charge |P outside m| by enumerating guesses T outside m and scanning m union T forward, taking every available removable index. This gives the greatest removable subset of m union T by induction in gate order. Projection only loses further wedge entries when deleting more. This algorithm uses at most $2^{n-|m|}$ scans with polynomial work and workspace per scan. It prices this particular certificate, not arbitrary inhabited slices.

For two fives, if a single removable gate erases the entire answer-plane polar, all three nonzero answer words must weigh exactly four **outside** that gate and none of the remaining six columns can be idle. Indeed all three weights there are at least four and sum to at most twelve. Two distinct individually removable gates cannot each erase the whole plane unless their two-bit column patterns are equal, since the three weights outside either gate are the same. Three such gates are impossible, since the only bivector killed separately by three different single-coordinate projections is zero.

**Reversal.** With 13 replaced by 12 in the final gate the original three tests leave 256 ones among 2,048 formal rows. Yet the new mixed preimage 101 has weight four and polar supported on the pair 0,1. Erasing gate zero at no extra cost beyond that weight works. Concretely add one zero test on a factor of gate zero. See [the replay](iso.log). The mutation tests the identity, without certifying a solution.
