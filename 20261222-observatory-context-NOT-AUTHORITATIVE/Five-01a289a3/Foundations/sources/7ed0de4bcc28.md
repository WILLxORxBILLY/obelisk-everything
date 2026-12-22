# Identity and simultaneous access

This continues the [redrawing study](../charge-persistence/README.md). Work with the constructed binary comparison model, a nondegenerate alternating form \(B\) over \(\mathbb F_2\) and turns \(T_qx=x+B(x,q)q\). Probability, access to a second reference, and invariance of a joint law are separate operational assumptions. Labels below are discrete and countable. Active labels exclude zero.

## The Moving Reference Theorem

Let \(U_n=T_{q_n}\cdots T_{q_1}\). For every realized list, including one selected adaptively,
\[
 B(U_n x,U_n z)=B(x,z),\qquad
 T_{q_1}\cdots T_{q_n}U_n x=x .
\]
Each turn preserves the form and is an involution. Induction gives both identities. When two candidate initial charges differ, nondegeneracy supplies a reference distinguishing them. Move this reference by exactly the turns applied to the target. One final comparison then distinguishes those candidates without replay.

This is compatible with the preceding infinite redrawing theorem. Start with a full-support law on the countable direct sum of binary planes. Follow one target and at step \(n\) draw a controller independently of its history from its current unconditional law \(w_n\). Also apply that controller to the reference. The target alone has precisely the previous recursion, so \(\sup_x w_n(x)\to0\). The readout \(B(X_n,Z_n)\) is nevertheless the original bit on every path. For any fixed nonzero reference this bit has both outcomes with positive probability. A guess of the current label without side information has vanishing success. This says nothing about guessing with access to the reference or the history. One comparison does not identify an arbitrary initial label. A moving reference is itself a resource, as is the complete controller record needed for the stated inversion.

## The Simultaneous Access Theorem

Take a target \(X\) and a finite or countable list of controllers \(Q=(Q_i)\), with arbitrary correlations. Suppose for each individual index \(i\) the **whole joint law** is invariant under
\[
 (X,Q)\longmapsto(T_{Q_i}X,Q).
\]
No independence, exchangeability or lower bound on pair probabilities is required. For almost every realization of the list, the conditional target law is a mixture of uniform laws on finite orbits of the available turns. Conversely any such conditional mixture is invariant.

**Proof.** Write \(p_x(Q)=\Pr(X=x\mid Q)\). For every event depending on the list, the integral of \(p_x\) over that event equals the integral of \(p_{T_{Q_i}x}\), by joint invariance and involutivity. Thus the two functions agree almost surely. Countability lets us impose every equality simultaneously outside one null set. The conditional weights sum to one and remain constant around each orbit. An infinite orbit has zero weight at every point, and their union carries zero mass by countability. Uniformity on each positive orbit and the converse follow directly.

If a list acts transitively on all active labels with positive probability, those labels must therefore be finite. A list containing every active turn suffices by two-turn transitivity. A law giving every finite tuple positive probability does not guarantee that such a list ever occurs.

## The Controller Count Theorem

For a realized target \(x\) and list with distinct label set \(S\), let \(O\) be the set of target labels reachable by finite words in \(S\). Let \(C\) contain the distinct controllers reachable from \(x\) by a positive-length path of positive comparisons, with every subsequent label in \(S\). When \(x\) is itself in \(S\), include it only if such a path returns to it. For \(r=|O|<\infty\),
\[
 \boxed{|C|\le {r\choose 2}.}
\]

Every controller \(q\in C\) hits some \(y\in O\). For a direct hit use \(y=x\). If its predecessor \(p\) hits \(y\in O\), then \(y+p=T_py\in O\). Since \(B(p,q)=1\), one of \(y,y+p\) hits \(q\). Induction proves the claim. Hence \(q=y+T_qy\) is the difference of two distinct orbit labels. Each unordered pair determines only one difference. Conversely if \(C\) is finite, every reached target lies in \(x+\mathrm{span}(C)\). Indeed any turn that changes a reached label must hit \(x\) or a controller already used in its sum. Thus finite orbit and finite connected controller set are equivalent.

**Sharpness.** Take \(r\) even, with \(r+1\) coordinate positions numbered \(0,\ldots,r\). Use the even-weight binary subspace with ordinary dot product modulo two. It is alternating and nondegenerate since the all-ones vector has odd weight. Let target labels be \(x_i=e_0+e_i\), \(1\le i\le r\). The controller \(q_{ij}=e_i+e_j\) exchanges targets \(i,j\) and fixes the others. All pairs are available and connected to \(x_1\), attaining the bound. The uniform target law with that fixed controller list is jointly invariant. The [rotatable tetrahedron](tetrahedron.html) realizes \(r=4\). Its edges denote controllers and the vertices denote targets. The drawing does not assign physical distances.

## The Common Origin Theorem

Draw a common positive integer \(J\) with probabilities \(2^{-j}\). Conditional on \(J=j\), draw the target and countably many controllers independently and uniformly from the active labels of the first \(j\) binary planes. Every finite tuple of active labels has positive probability. Every internal controlled turn of one coordinate by another preserves the entire law since it preserves the conditional uniform product. Yet the realized list stays in a finite block. Each label of that block eventually occurs almost surely by independent repetitions. The union across possible draws is infinite.

A spectator can test this example. For any fixed label \(a\) in the first plane let \(u_J=1/(4^J-1)\). Two controllers satisfy
\[
 \Pr(Q_1=a,Q_2=a)-\Pr(Q_1=a)^2=\mathrm{Var}(u_J)>0.
\]
A third observer can compare repeated records with independent draws to detect that excess. A single observed pair cannot establish dependence, and such dependence does not uniquely identify its cause.

## Boundaries and verification

The primitive permits both a common origin and independently prepared labels. Neither immediate statistical stationarity nor a universally accessible realized controller list follows from it. The result restricts a stationary target's connected controllers within a realization. It gives no uniform bound across realizations and no physical spacetime dimension.

[Identity.lean](Identity.lean) verifies comparison preservation, reverse replay, propagation of hits along paths, finiteness of the connected component for a finite orbit and finiteness of a positive-weight orbit under an invariant discrete law. The conditional probability reduction, sharp counting argument, converse by finite span and examples are written proofs. Five support files come from the earlier study. Run `./check.sh /path/to/obelisk-v6` against the built dependency checkout named in [check.log](check.log). Run `python3 verify.py` for exact finite examples.
