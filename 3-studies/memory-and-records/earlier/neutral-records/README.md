# What survives neutral fusion?

Use two distinguishable momentum modes \(p,q\). Fix all labels outside the charge assignment. The alternatives are \(A=(p_+,q_-)\) and \(B=(p_-,q_+)\). Both have total charge zero and momentum \(r=p+q\). The charge sum is constant on this set. It puts **no restriction** on a rule defined inside the set. If a device keeps a sign reference, the charge on \(p\) distinguishes the two routes. A reversible map can send them to two orthogonal internal states of a neutral product.

The conclusions below depend on the reader. We distinguish the full outgoing system, a detector invariant under one simultaneous reversal, and a specific geometric response obeying contact conditions. The quantum part assumes addressable orthogonal charge states and available superpositions in the neutral sector. These assumptions do not follow from positivity or otherness.

## The Relative Route Theorem

For \(n\ge1\) indexed pairs write the classical route string \(s\in\{0,1\}^n\). Suppose the reader is unchanged by **one simultaneous** flip of all signs. All possible invariant readings factor through
\[
(s_2\oplus s_1,\ldots,s_n\oplus s_1).
\]
Indeed, two strings with the same comparisons are identical or complementary. Each comparison pattern occurs. Thus there are exactly \(2^{n-1}\) classes. Independent reversal of each pair would instead be transitive. The first nonconstant classical reading uses two pairs and asks whether the charges on the two \(p\) legs agree. See [Records.lean](Records.lean), `relativeIff` and `factorIff`.

## The Neutral Exchange Theorem

Use the code \(|A\rangle=|01\rangle,\ |B\rangle=|10\rangle\) with a phase convention in which simultaneous reversal acts as logical \(X\). This is a **unitary** reversal. A Hermitian reading has matrix \(\left(\begin{smallmatrix}a&z\\\bar z&b\end{smallmatrix}\right)\). Conjugating by \(X\) exchanges \(a,b\) and conjugates \(z\). Invariance is exactly \(a=b\) and \(z\) real. The allowed space is \(\mathrm{span}_{\mathbb R}\{I,X\}\). For probability distributions the same test applies to each effect.

A concrete charge-conserving observable is
\[
 X_{\rm ex}=(X_pX_q+Y_pY_q)/2=|01\rangle\langle10|+|10\rangle\langle01|.
\]
It has opposite eigenvalues on \((|A\rangle\pm|B\rangle)/\sqrt2\). Their net charge, momenta and both one-leg density matrices agree. A sum \(P\otimes I+I\otimes Q\) has zero off-diagonal on this code because the untouched leg gives an orthogonal overlap. Its reversal-invariant compression is scalar. [Records.lean](Records.lean) checks these matrix implications. Invariance under a symmetry restricts a detector. It does not establish that the detector exists. For an actual example of a different surviving label, in pure QED the spin singlet and triplet S states of neutral positronium have different photon-number parity in annihilation [Pokraka and Czarnecki, section I](https://arxiv.org/pdf/1707.09466#page=1). That spin example does not identify a particular experimental process with this code.

## The Two-Leg Memory Theorem

For \(n\) route qubits let the reversal be \(C=X^{\otimes n}\). A logical Pauli word survives conjugation by \(C\) iff the total number of \(Y\)'s and \(Z\)'s is even. This follows by counting anticommutations, and Pauli expansion proves completeness. If an observable is a sum of terms each supported on at most \(k\) physical charge legs, its compression is in the span of these allowed words with
\[
 \# Z+2\# X+2\# Y\le k.
\]
An untouched pair contributes only \(I\). Touching one leg allows \(I,Z\), since a transition changes both legs. Touching two permits every logical Pauli. Tensor expansion gives the lower bound, and products of physical \(Z_p\), the exchange above and its imaginary version \(i(|10\rangle\langle01|-|01\rangle\langle10|)\) attain it. These representatives preserve charge. Hence at order one there is only the identity. At order two the complete additional list is
\[
 X_i,\qquad Z_i Z_j\quad(i<j).
\]
Single \(X_i\)'s and adjacent \(Z_iZ_{i+1}\)'s generate the entire invariant algebra under complex sums and products. Adjacent pairs generate all even \(Z\)-supports, then multiplying by \(X_i\)'s supplies the remaining labels. The two eigenspaces of \(C\) each have dimension \(2^{n-1}\), so the algebra is \(M_{2^{n-1}}\oplus M_{2^{n-1}}\). It cannot see coherence between its two sectors. An arbitrary state and its twirl \((\rho+C\rho C)/2\) have the same invariant statistics.

**Exact cut.** Require one encoder and decoder through dimension \(k_{\rm mem}\), with every flag counted and no side channel. Order one permits dimension 1. At order two, all \(2^n\) product \(X\)-eigenstates must be decoded with every \(X_i\) deterministic. The decoder can be taken to return the route code. Even if allowed the full physical space, each exchange has unique local eigenvectors at \(\pm1\), with eigenvalue zero off the code. Their joint measurement identifies the entire word. Pull this measurement back through the decoder to a POVM \(F_s\) on memory. The memory state \(\sigma_s\) for word \(s\) obeys \(1=\mathrm{tr}(F_s\sigma_s)\le\mathrm{tr}(F_s)\) because \(\sigma_s\le I\). Summing proves
\[
 k_{\rm mem}\ge 2^n .
\]
Storing the input code attains equality. This proves a dimension cost. It does not say all coherent phases must be preserved. Even the commuting \(X_i\)'s suffice for the lower bound. This is an exact result for labeled opposite-charge pairs, independent of the positive-error Majorana rate problem.

## The Half-Turn Theorem

Use the local packet assumptions of the [earlier contact analysis](../gravity-fusion/README.md). The accompanying `Fusion.lean`, `Sparse.lean` and `Neutral.lean` are unchanged copies. Here is the argument in full for this application.

In a fixed frame take \(P(v)=vv^{\mathsf T}/v^0\), \(v^0>0\). The symmetric tensor response \(H\) of a multiset of packets is reproducible across alternative arrangements. For a single addition with momentum \(v\) require three tangent contacts where the response increment \(D\) has zero normal flux, i.e. \(v^0 D^{ij}=v^i D^{0j}\). A regular metric join can supply zero normal jump of the Einstein tensor, as in [Mars and Senovilla](https://arxiv.org/abs/gr-qc/0201054). The availability of each join is an input. Symmetry gives \(D=aP(v)\), \(a=D^{00}/v^0\).

Let the two velocities be distinct. Permit the unlike reactions \(p_+q_-\) and \(p_-q_+\), with individually labeled products of momentum \(p+q\). Each product satisfies the same wall shape. Require normal flux matching with a covector giving \(n(p)=p^0,n(q)=q^0\). For each route the gains obey \(a p+b q=c(p+q)\), so \(a=b=c\). This holds for either insertion order. Require these reactions in vacuum and for a packet with only comoving spectators. Changing the insertion order of two different velocities shows their influences on each other's gains vanish, since \(P(p),P(q)\) are independent. In an all-comoving background, fusion with a transverse partner equates the gain to the partner's, from which all those spectators can be removed. Consequently each insertion carries its vacuum gain.

For equal lab energies \(p^0=q^0=E\), there is now an **if and only if**. One universal coefficient \(H(w)=H(0)+\kappa\sum_{i\in w}P_i\) exists exactly when
\[
 [H(\{p_+\})-H(0)]^{00}=[H(\{q_+\})-H(0)]^{00}.
\]
The chosen charge is the Boolean value false in [HalfTurn.lean](HalfTurn.lean). Each entry is \(E\) times its route gain, and the two like-sign packets belong to opposite reaction components. Equality joins the components. The converse follows by substitution. Even without equality the absolute difference of gains is the absolute difference of those entries divided by \(E\).

This test follows from ordinary rotational covariance **if** the preparations are rotational images in an isotropic background. Use \(p=(1,1/2,0,0)\), \(q=(1,0,1/2,0)\). The proper half-turn \((x,y,z)\mapsto(y,x,-z)\) exchanges these momenta, leaves charge fixed and preserves the 00 component. A half-turn about the spatial bisector works for equal-length directions, with a perpendicular axis for antipodes. These conditions require rotationally matched internal labels and apparatus. Equal energy alone does not imply them. The weight-1 and weight-2 model from the earlier argument fails the test. No identification of the two outgoing neutral states or symmetry reversing charges is required.

## The Two-Bank Theorem

The classical result does not alone constrain the response on superpositions. Add an operational premise. The \(p\) legs form one bank, the \(q\) legs the other. Each bank can be removed by successive regular contacts of its own velocity, leaving a preparation determined by the other bank's reduced density matrix. Also allow those remaining banks to be removed to the same background. Let \(J,L,R,B\) denote joint, \(p\)-only, \(q\)-only and background tensor responses. Then
\[
 \boxed{J=L+R-B.}
\]
Indeed \(J-R\) and \(L-B\) lie on the line of \(P(p)\) by summing the contact increments. Similarly \(J-L\) and \(R-B\) lie on the line of \(P(q)\). The common difference \(J-L-R+B\) lies on both lines and vanishes. [Marginals.lean](Marginals.lean) proves this even for arbitrary finite removal chains. The identity needs no affine dependence on states.

For the quantum application reorder the legs as \(|s\rangle_p|\bar s\rangle_q\). Tracing out either bank annihilates every \(|s,\bar s\rangle\langle t,\bar t|\) with \(s\ne t\). Thus the geometric response is identical for \(\rho\) and its full dephasing in the route basis. This rules out **every** route coherence, including the exchange signal. For several pairs, the classical joint distribution can still survive in each bank.

Now assume the mean tensor on diagonal mixtures is the probability-weighted average of the basis responses. Each definite assignment has the same total stress. Under the Half-Turn Theorem the mean is therefore
\[
 J(\rho)=B+\kappa n[P(p)+P(q)] .
\]
If the same normal flux balance applies to an outgoing single packet of momentum \(p+q\) for one pair, and its response increment has the contact shape, its coefficient is also \(\kappa\). Its internal route memory is unconstrained. The result concerns this tensor, not all geometric observables, its fluctuations or free tidal curvature.

**Sharp controls.** Take \(L=B+\kappa P(p),R=B+\kappa P(q)\) and add \(\lambda\langle X_{\rm ex}\rangle P(p)\) to \(L+R-B\). This passes removal of \(p\), agrees on both definite routes and violates removal of \(q\) for nonzero correction at distinct velocities. For equal velocities the correction can pass both shape tests. Separately, without the mixture assumption in the quantum extension, one pair admits a common extra gain \(\lambda u(1-u)\) on each bank with \(u=\Pr(A)\). Each marginal determines \(u\), the gain vanishes on definite routes and the split still holds. The diagonal extension is a substantive input.

## The Neutral Memory Theorem

Assume reversible encoding on the full route code by an isometry \(V\) into a visible system and its complement. Equality of one flux does not force equality of visible states. If the **entire visible density matrix** is fixed at \(\sigma\) of rank \(r\) for every code state, the complementary system must have dimension at least \(r2^n\), and that is sufficient. This is the finite-dimensional [Braunstein–Pati no-hiding theorem](https://arxiv.org/abs/gr-qc/0603046) in this setting.

Write \(V|s\rangle=\sum_{a=1}^r\sqrt{\lambda_a}|a\rangle|e_{as}\rangle\) in an eigenbasis of \(\sigma\). The common marginal on basis inputs gives orthonormality in \(a\). Applying constancy to real and imaginary superpositions gives zero visible partial trace of the cross operators, hence orthogonality for different \(s\) as well. The \(r2^n\) vectors are orthonormal, and using an orthonormal basis in the formula attains the bound. Constancy only for basis inputs fails this argument. Two opposite Bell phases have identical separate marginals but orthogonal joint states.

## Scope and checks

The [Lean replay](check.log) verifies classical factorization, the one-pair matrix calculation, the contact algebra and its half-turn and two-bank consequences. The quantum support counting, memory bounds, density-matrix argument and physical identifications above are paper proofs. [Exact checks](verify.log) enumerate the one-pair compressions and invariant labels through six pairs, test partial traces through three, and check the rotation and contact ranks. No experimental or global spacetime construction is asserted.

Run `shasum -a 256 -c SHA256SUMS`, `./check.sh /path/to/built/obelisk-v6` and `python3 -B verify.py`. The recorded build used Lean 4.36.0, checkout `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` and SymPy 1.14. The prior contact analysis is optional background.
