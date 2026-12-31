# 55 · Which frame does the evidence force?

[The encounter and service contract](REPORT-54.md) · [Enumeration](mark/fibres.py) · [Output](evidence/mk-fibres.txt) · [Packet `3](mark/peer/Marked-Geometry.md) · [Twins](REPORT-56.md)

**With unrestricted marked frames at rank at least four, all scalar continuations force a unique ambient frame exactly when the retained endpoints and mark span the space.** Verified matching of whole factor words can do this with two fewer independent targets. Internal construction of the frame in the actual world can sometimes do it with logarithmically many targets. The gaps persist with unlimited adaptive reuse.

## A parity statistic for *all* internal scalar observations

Keep precisely the interface of 54. Assume a common domain of permitted calls and no side observations. Write $W=\langle a,x_1,\ldots,x_k\rangle$, $w=\dim W$, $K=W^{\perp_B}=W^{\perp_g}$. Each $v\in F$ restricts to a functional $\chi_v=g_a(v,-)|_W$ with $\chi_v(a)=1$. For each such possible functional put $m_\chi=\#\{v:\chi_v=\chi\}$ and $p_\chi=m_\chi\bmod 2$. These are just the block multiplicities and their parities, with any row dependencies respected.

**Exact scalar criterion.** Two possible frames give the same answers to every program iff their $p$ agree. A generated value is the evaluation of some Boolean function $f$ of a column's signature. In the two worlds with common previous bits, the same function applies. Therefore

$$B(f,h)=\sum_\chi p_\chi f(\chi)h(\chi)+
  \left(\sum_\chi p_\chi f(\chi)\right)\left(\sum_\chi p_\chi h(\chi)\right).$$

This follows from $B=g_a+g_a(a,-)^{\otimes2}$. Induction includes turns, adaptive test choice, joint use of arbitrarily many retained outputs and identical refusal rules. Conversely $B(a,b_s)$ reads any chosen parity by the block term. Equivalently the radical on the generated space is exactly the span of the nonempty even blocks. Pairing with $a$ first removes the second term, then pairing with each block checks every odd coefficient.

Already supplied are the moments of degrees zero, one and two, namely $r\bmod2$, diagonals and pairwise $g_a$ values. For $k\le2$ these exhaust the Boolean functions, leaving no new scalar. For three targets only the cubic can be new. It is attained at rank four using $x_i=1,2,4$ and the two frames of 54. Their triple intersection parities differ. For $k$ independent targets modulo $a$, higher monomial parities give a general sufficient panel of $2^k-1-k-\binom k2$ bits, with zero for $k=1,2$. It can be redundant on a promised family.

This extends the distinction in [OBL 18](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action) between program values and what terminal readers can see. Here all ambient vector constants and calibrated terminal readers have been removed. No affine family hypothesis is required.

## The counting theorem

Let $h=\dim(W\cap K)$, $d=r-w-h$. In an attained parity class, let $\mathcal M(p)$ consist of nonnegative integer multiplicities indexed by $\chi\in W^*$ with $\chi(a)=1$ such that

* the sum of multiplicities is $r$ and their parities are $p$,
* the positive support spans $W^*$.

Then the exact number of unordered ambient frames still possible is

$$\boxed{\displaystyle
N(p)=\sum_{m\in\mathcal M(p)}\frac{2^{hd+h(h+1)/2}|\mathrm{Sp}(d,2)|}{\prod_\chi m_\chi!}.}$$

For verified whole words, up to a common permutation, keep just the one summand for the actual $m$. Whole words here mean the factor-coordinate words of every supplied reference, with the same correspondence across words. Physical labels are immaterial. A known endpoint as operand alone does not verify that correspondence in rival worlds.

*Existence and count.* Map $W$ linearly to binary $r$-space by listing the functionals with the proposed multiplicities as coordinate rows. Spanning gives injectivity. Parity fixes the dot product on this image because the original $p$ is attained. The map takes $a$ to all ones, so also preserves the alternating form $I+J$. It extends to a symplectic isomorphism of the whole spaces, and therefore to an isometry of the marked forms. For completeness, split a symplectic basis of a nondegenerate part off $W$. In its perpendicular space pair each independent radical vector with a partner hitting just that radical vector. This is possible by nondegeneracy. Add earlier radical vectors to later partners to kill mutual pairings without changing the prescribed hits. Complete a symplectic basis on the perpendicular remainder, and make the same choices on the other side. Matching the bases extends the prescribed map.

For a fixed ordered list the extensions form a torsor for the pointwise stabilizer of $W$. After the nondegenerate part is fixed, use the decomposition radical, symplectic remainder of dimension $d$, dual partners. The remainder modulo the radical has $|\mathrm{Sp}(d,2)|$ choices. The partners can have arbitrary remainder components, giving $2^{hd}$ choices. These force the radical components of the remainder images by the cross-pairings. The radical components of the partners have one binary linear constraint per unordered distinct partner pair, fixing the sum of two transposed entries. This leaves $h(h+1)/2$ free bits. Finally the $r!/\prod m_\chi!$ orderings of the rows, divided by $r!$ orderings of the full frame, give the claimed formula. Use $|\mathrm{Sp}(0,2)|=1$ and multiply by $(2^i-1)2^{i-1}$ for successive even dimensions $i$. The count is a support size, with no probability assigned.

## Why every missing dimension matters

For full $W$, a parity class records every actual column functional since no two coincide. Conversely consider a proper $W$. Work in the actual frame.

* If $K$ contains a word $z$ of weight at least four, its transvection is $I+zz^t$ because $z$ is even. It fixes $W$ pointwise and moves the unordered frame. A weight-one column in its support goes to weight at least three. Even the whole words fail.
* Otherwise every nonzero member of $K$ has weight two. Two distinct supports must intersect so their sum is another pair. They form the triangle and a further pair meeting all three must already belong to it. Thus $K$ is a line or the plane of a triangle. These are the only outstanding cases in the packet's whole-word test. On at most three affected coordinates an orthogonal map permutes the atoms, since the odd vector 111 cannot have an odd orthogonal partner. The other axes are fixed since the image of the difference from identity lies in $K$ and the axes outside its support lie in $W$.
* For a line, two columns coincide and the other $r-2$ are distinct singleton rows. Those $r-2$ are independent, since the sole relation is the repeated pair. Parity leaves two slots. To span $W^*$ the missing duplicated functional must be outside the span of the singletons. Of the $2^{r-2}$ possibilities with value one on $a$, half lie outside. Each contributes $2/2!=1$ by the formula. Thus $N=2^{r-3}$.
* For a triangle there is one triple and $r-3$ singletons. The $r-2$ odd rows are independent. Any of the $2^{r-3}$ allowed functionals may take both spare slots. At an old row this gives $6/3!=1$ frame, at a new one $6/2!=3$. Hence $N=3\cdot 2^{r-3}-2(r-2)$.

All proper cases leave at least two frames for $r\ge4$. At rank two $M_2=1$. This proves necessity even with configuration-dependent scalar adaptivity. For an arbitrary restricted family replace the count by the number of its members in that parity class. F16 demands an attained class.

## Four different thresholds

| Question at fixed rank $r\ge4$ | Sharp condition |
|---|---|
| Can the bare reference stabilizer preserve *some* unordered basis? | $K=0$, a line or a nondegenerate plane. For a marked orthonormal basis exclude the line of $a$. Best total reference rank $r-2$. |
| Does a full aggregate plus verified equal factor words fix the actual frame? | No word of weight at least four in the word annihilator. Best $r-3$ extra independent words beyond ones. |
| Can internal programs manufacture every actual resident as an operand? | Distinct signatures in this frame. Best $\lfloor\log_2 r\rfloor+1$ effective pairs. |
| Do all internal scalar comparisons identify the ambient frame among all marked alternatives? | $W=V$. Minimum $r-1$ independent effective targets beyond the mark. |

The first two criteria are the packet's results. The first follows by forcing every transvection fixing the references to act as a transposition on the proposed basis. Two pairs then have to overlap. For the plane the two pair vectors have mutual comparison one by invariance of the frame metric. Conversely a nondegenerate plane has three nonzero vectors permuted by its symplectic group. Translate the three by one fixed complementary unit and complete in the complement. A line gives a single swap. The packet gives the full sufficiency arguments including the marked exception. The two new thresholds concern different observables of the actual system.

**Exact controls.** Independent enumeration in [fibres.py](mark/fibres.py) constructs all frames by adjoining orthogonal odd vectors. It checks every attainable multiplicity of each observed parity, including even additions on absent rows, on each listed panel. There are 32 and 4,608 frames respectively.

| Rank and effective targets in one presentation | Frames with verified words | Frames with identical scalar futures | Odd blocks |
|---|---:|---:|---:|
| 6 · 1,2,4 | 1 | 16 | 4 |
| 6 · 42,52,56 | 8 | 8 | 6 |
| 8 · 1,2,4,8,16 | 1 | 84 | 6 |
| 8 · 1,2,4,8,16,32 | 1 | 32 | 6 |
| 8 · 42,76,112,128 | 64 | 64 | 8 |
| 8 · first seven axes | 1 | 1 | 8 |

In the separated eight-dimensional example all eight residents can be constructed, and the same formulas construct different ambient residents in 63 other worlds. Every further scalar check internal to those operands agrees. Conversely in the five-axis example verified words would fix the unordered frame even though the circuit cannot split the indistinguishable triple. Giving the circuit the fact of uniqueness would still fail to put those three operands on its wires. This is the distinction between a forced answer and an operative reference.
