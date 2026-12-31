# Paying for evidence that the final answer discards

## Theorem L · A sharp transcript costs more than a sharp decision

Use the 52-candidate source in [Theorem S](Source.md), including the nonphysical candidate tables. Require correct frame or refusal on every clean run. Queries are deterministic adaptive scalar triples, with no free candidate-dependent choices or observations. The complete **sharp transcript** is retained, including the adjusted answers to all questions. Put a uniform prior on the 52 candidates in one matched cell of the protected-reference experiment of Entropy 33. Then the exact minimum leakage for the complete transcript is
$$1-\frac{32+10^2+10^2}{52^2}=\frac{309}{338}.$$
For an unrestricted sharp answer alone it is
$$1-\frac{32+20^2}{52^2}=\frac{142}{169}.$$
The surcharge is **25/338**. Even conditioned on just the rejected candidates the minimum transcript leakage is 1/2, although the refusal answer itself is constant. The six-query clean scheme and the nine-query one-lie scheme simultaneously attain the corresponding worst-case query minima and this transcript leakage minimum. For the latter, take the worst over deterministic, externally fixed error positions including none, with a fresh experiment for each schedule.

**Proof.** A valid frame must occupy its own transcript cell. Any false candidate must deviate from the path of the valid zero defect. At the first deviation, a question h on that path has adjusted reply one. All candidates ending in this same transcript must also answer one there. The 155 nonzero allowable questions have the following complete support census on the 20 false candidates.

| False candidates answering one | Number of questions |
|---:|---:|
| 0 | 15 |
| 8 | 60 |
| 10 | 80 |

This finite lemma is checked by evaluating the ten minors on all quotient triples and dotting each distinct row against the independently reconstructed false list in [checks.py](checks.py). The zero row has empty support. Thus each false transcript cell has size at most ten. For cell sizes n the sum of squares over rejections is bounded by $10\sum n=200$. Equality requires two tens. On the prescribed panels every row factors through S, whose two false fibres have size ten each. The prefix separates them. A fixed schedule flipping one specified position preserves these equalities, including when the stop precedes that position. A candidate-dependent error adversary could split cells further. The lower bound already follows on the clean schedule.

For completeness, launch $\Omega=\sum_h\sqrt{u_h}|h,h\rangle$ with second register untouched. A system-only isometry and clean apparatus return basis label h with vector amplitude $e_h$ of norm ≤1 on that label. Projecting to the matched line leaves apparatus vector $\sum_h u_h e_h$. A retained sharp transcript T forces orthogonality across its cells, hence squared norm at most $\sum_t (\sum_{h:T(h)=t}u_h)^2$. Taking the same unit vector within each transcript cell saturates this simultaneously by a clean basis copy. With coherent reversible access to the deterministic table one may compute the path, copy it and uncompute scratch. This is an allowed isometry in the comparison model. It is not an implementation theorem for a physical turn system. Substituting the cell sizes proves both formulas. Equivalently in a known false-only cell a balanced sign has expectation zero, so December's $PT(I-P)TP$ for that sign equals P. Half of it is the sharp binary leakage.

The result prices a **retained** transcript. A service allowed to erase all intermediate distinctions coherently or issue only the decision has a different specification. Information about a hidden recipient or a persistent error controller could incur extra costs. The one-lie promise does not give independent probabilistic errors or the two-outcome isometry of Receipt.md. No additive rule combining that soft bound with these discrete costs is assumed. Report 17's fixed reversible receiver and recoverable exterior memory also impose different retention conditions. The count 34 is an interface alphabet, not a lower bound on its internal carrier at every cut.

## Assembly versus local recovery

Take the split special case of Correspondences 02 Theorem J with $W=B=\mathbb F_2^3$, one A slot, identity map and directions $e_1,e_2,e_3,e_1+e_2+e_3$. Here the central quotient C of J vanishes and the cross-term cover still exists. Let $q(z)=a(z_1z_2z_3+z_1z_2)$ and local class bits b. Use the marked trilinear representative $a(x_1y_2z_3+x_1y_2z_2)$. On the four lines its restriction vanishes identically. On the split B subgroup the value at $x=y=z=e_1+e_2$ detects a. A normalized scalar coboundary on an order-two generator has trivial diagonal by cancellation. Thus a common product forces a=0. When a=0, commutators of a projective lift of this abelian group are bicharacters. Pairing the A generator with B gives a linear functional in sign coordinates, forcing $b_4=b_1+b_2+b_3$. Conversely push the cover out by the linear functional with those first three bits. This proves the two J tests directly.

For an independently supplied candidate d, a and b, demand **both** a reusable elementary product and the marked global multiplication. The exact decision is
$$d\in G,\qquad a=0,\qquad b_1+b_2+b_3+b_4=0.$$
All eight combinations occur by choosing d=0 or 7, a freely and b with only its fourth bit free. All have passing basis tests and locally trivial associators. This is an independence proof in an explicit product model. It rules out deducing either assembly test from scalar comparison fidelity under these hypotheses. In particular the alternating cubic defect on the unit quotient has zero repeated diagonals, whereas the J obstruction can be detected by a nonzero diagonal. The tests cannot simply be identified. Even all three passes leave the service binding problem open. No theorem here turns a signed determinant witness into an unsigned permanent computation.
