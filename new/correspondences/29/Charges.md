# The cost of representing charged gates linearly

The names in the new source invite a tempting identification with Obelisk. Here is a specific obstruction.

## Exact hypotheses from the source

Read [ChargedBits/Defs.lean, lines 10–32](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/ChargedBits/Defs.lean#L10-L32). On n sites a gate is a permutation of the Boolean cube. It writes only in I and the output on I reads only I. Every permutation qualifies for I the entire set. The charge flags q have ordinary Euclidean pairings on their labels. A gate preserves a flag whenever the label is constant on the support of the gate. Permuting wires permutes the charge labels. These are properties of flag levels. [Flag/Defs](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/Flag/Defs.lean) uses antitone lattice-valued functions and a pairing via a joint law. It never says the whole group acts by ordinary matrices on the n weight coordinates.

## Finite-dimensional obstruction

Let $n\ge3$, $N=2^n$. Suppose one tries to implement this signature by an honest linear representation $\rho$ of the entire permutation group of the N bitstrings on a finite-dimensional real or complex vector space H. Require just n independent vectors $q_i$ for the individual wire charges, fixed by every one-bit flip, and permuted in the expected way by swaps of wires. Independence would follow from the specified Gram matrix in a Hilbert implementation. Invariance under a singleton flip follows because every coefficient vector is constant on a singleton. No action on amplitudes or disjointness postulate is needed.

**Theorem.** Under these assumptions
$$\dim H\ge 2^n-1+n.$$
In particular neither an n-coordinate linear action nor an N-coordinate permutation-state model of these charge vectors works. No existence or optimality at the lower bound is claimed.

**Proof.** Restrict to translations by vectors of the binary n-cube. These commuting involutions are simultaneously diagonalizable. Their trivial joint eigenspace has dimension at least n since all the $q_i$ lie there. Translations cannot all act trivially. Otherwise every fixed-point-free involution would act trivially, since they are conjugate to any nonzero translation in the full symmetric group. A swap of the first two wires consists of $2^{n-2}$ disjoint transpositions and $2^{n-1}$ fixed strings. Pair its transpositions. On each four-element part write $(ab)(cd)=(ac)(bd)\,(ad)(bc)$. Pair the remaining fixed strings and use the same matching twice there. This expresses the wire swap as two fixed-point-free involutions. It would act trivially, contradicting the exchange of independent charges.

Thus a nontrivial translation character occurs. All nonzero binary linear functionals are equivalent under invertible binary changes of coordinates, which normalize the translations inside the full gate group. Their matrices under $\rho$ carry one character space isomorphically onto another. All $N-1$ nontrivial characters therefore occur, each in dimension at least one. Add the trivial eigenspace. This proves the bound.

**Separate orientation check.** Even dropping singleton invariance, a representation on the n-dimensional span alone cannot implement all swaps. Conjugate transpositions have the same determinant, which squares to one. A wire swap is an even permutation of bitstrings, so its image has determinant +1. On the n charge basis it must have determinant −1. For real orthogonal n-dimensional actions the distance in operator norm from the desired swap is exactly two, since the relative orthogonal matrix has determinant −1 and therefore an eigenvalue −1. [Cut.lean](Cut.lean) checks the determinant-sign algebra. [gates.py](gates.py) checks the combinatorial factorization and translation orbit generators on small sizes.

## What transfers

This excludes a specific proposed reduction from gln flags to cheap linear charge vectors. It is no objection to gln's lattice construction. It also does not impose the bound on an Obelisk controller using a smaller gate family, nonlinear operations, a projective action or different invariants. Dimension of a linear space does not directly count elementary physical bits. The weight labels can be small while the surrounding action requires many more linear dimensions. The [rank calculation](Resident.md) is a second instance of the same audit discipline. State which coordinates support the operation before multiplying ranks or claiming a resource bill.
