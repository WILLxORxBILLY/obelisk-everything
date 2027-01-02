# The missing deletion identities exist

[The deletion theorem](../recovery-eight/CUTS.md) needs a nonzero deletion at each successive raw node along a positive flow. It permits witnesses on different continuations. Even demanding a *single* identity with all twelve deletions active would leave examples. Here are exact checks on formal matrices.

## A physical heralded outcome with every slot active

Use the separated word already present as a candidate in the [earlier schedule census](../oriented-contact/README.md#exact-synthesis-and-a-restricted-optimum), $xyXzyZZyzxyX$, where y now has a fixed sharp first occupation h in a fixed sector. Group the actual visits chronologically as
$$ (x,h,1-x)\quad(z,h,1-z)\quad(1-z,h,z)\quad(x,h,1-x).$$
Open x and z from fresh pairs of Bells. The first and last letters within each group use their original sectors and the capital visits use both complements with frame restoration. Condition on the two openings having sector zero. The middle visits use the same prepared sharp occupations each time, with second bit h XOR the chosen middle sector. Their hidden action E is arbitrary but fixed. The chronological report integer is 0 or 1170.

Write $A=M_{0,0},B=M_{0,1},P=BEA,Q=AEB$ and $C=QP-PQ$. The four-term sum with weights $(-1)^{x+z}$ is
$$PCP-QCQ=(\det P-\det Q)C=0.$$
This follows from Cayley–Hamilton on two by two matrices and determinant multiplicativity. [Sparse.lean](Sparse.lean) verifies the sandwich and its application with E **between** the two matched factors. The two sector choices and both sharp bits give four tested instances.

The result excludes the simultaneous minus on the two repaired cat blocks. The [four free links of 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Theorem.md#3-convert-three-exclusions-into-one-positive-block) select equal signs on the equality outcome and retain their common sign. In the computational histories the map is proportional to $|x^4,z^4\rangle\mapsto |(x\oplus z)^4\rangle$ on this outcome. The forbidden minus bra gives exactly the displayed character. On the identity device the openings have the designated reports with probability one quarter and both signs are then plus. All refined equality tags can be corrected. The other opening sector and the unequal-sign outcome are not solved by this argument. For independent variables the individual single-minus polynomials need not vanish.

For each j delete the matrix at j and retain the deleted first bit as a separate flag. [witness.py](witness.py) expands the product per input column and output row, using 16 entry exponents in base 16. Every position has at least one nonzero deletion polynomial. The sums over positions with the same sector and fine bit vanish, as required by differentiating the identity. Replacing all signs by plus or switching the penultimate sharp bit breaks the identity. [E](E.obl) and [U](U.obl) evaluate the twelve visits, XOR partner and interference sign on sixteen assignments and reject an orientation error and a sign error. These are finite logic fixtures.

## Eight identities passing a joint temporal test

Here is another necessary constraint. Denote by $V_{\omega,h}$ the final unnormalized visible ket for fine history h on complete refined record $\omega$, with the hidden matrices omitted. For two different prefix histories u,v of length j **differing at j**, fix the reports through j. Then
$$\sum_{\omega\ \mathrm{extending\ these\ reports}}\ \sum_{w\in\{0,1\}^{12-j}}
\langle V_{\omega,uw},V_{\omega,vw}\rangle=0.$$
Indeed the sharp fine projections at j have orthogonal ranges. With all later fine outcomes recorded the suffix is an isometry, even with feedback. Sum over any earlier free tags which were left unspecified. A finer version fixes the common earlier free transcript as well.

[packet.txt](packet.txt) gives eight formal records on the all-zero report. Each row stores p,q,x,y,e. For $j=0,\ldots,7$ take x for $j<4$ and y otherwise, then XOR p if bit zero of j is one and q if bit one is one. This gives h. Let $g=\operatorname{parity}(e\mathbin{\&}j)$ and $s=1$ on the first four and $-1$ on the others. Assign
$$V_{\omega,h}=s(-1)^g |g^4\rangle/8$$
and zero elsewhere. The 64 squared norms sum to one. The fine states are paired. The labels on each record are affine and the sign is a character. Every forbidden coordinate except the minus bra is zero in the cat basis, and the minus coordinate has weights proportional to s. All eight word polynomials vanish identically, and records 1 and 8 have active deletions everywhere. The chronological overlap sums above vanish on **all 48** nonempty unordered prefix-pair keys. Each ordered off-diagonal pair is charged to its last difference. The common suffix cancels by that test even when evaluated on arbitrary unitary updates fixed by position and letter. The full formal array therefore has total norm one on every such tuple, as can also be seen by expanding the squared norm and cancelling the common suffix first.

This furnishes a counterexample to sufficiency of the stated algebraic and report-prefix tests. It supplies no causal tree. In particular the all-zero report cannot simply be selected by an arbitrary paired protocol. The [search](README.md) excludes all causal implementations using only these and other small identities. The eight records were found by solving for nonnegative weights with zero prefix-overlap sums among candidate arrays. The published integer checks are independent of that numerical search.
