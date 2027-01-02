# 33.4 · What must mix across every fixed suffix

## What is forced

**Theorem 3.** Consider any globally redesigned sender attaining $Q=4^T$. Allow every legal hidden writer rotation. Fix any legal suffix after $j$ writes, for $j=1,2,3$ with $j\le T$. Look at the full algebra of retained operations preserving the subspace of all such prefix states with that suffix, including preservation by adjoints. Its complex vector-space dimension is at most **4, 173, 3916** respectively. The third bound improves to **3908 at four writes**. In particular a full matrix factor acting there has matrix size at most **2, 8, 32** respectively. The same bounds hold on the sent side.

These are unconditional necessary tests for perfect saturation, not achievable values for all the individual budgets. At four writes this excludes **every** Clifford terminal extraction, even after arbitrary twists inside the history, arbitrary changes of old Pauli basis and stabilizer blanks. It also excludes any exact sender with sixteen independent readable labels in the latest versus old Pauli chart. The exclusion does not assume a Pauli product encoding of the input.

## What is supplied

Use the nested subspaces of Report 32. A fixed suffix acts by one common isometry on the prefix span of dimension $n=16^j$. Coordinate histories with this suffix are an orthonormal basis. At equality $d=4^T$ the isometry fills the whole $d$ by $d$ space. The averaged density is maximally mixed and every path thus has both marginals $I/d$. In particular the question makes sense equally for the sent and retained halves. Preserving a subspace is a property of an operator, with no assumption that a free suffix address was installed.

## Minimum repair and proof

Let $\mathcal B$ be the unital adjoint-closed algebra on one half whose amplified operators commute with the projection onto the specified suffix subspace. Its representation there is faithful because every path has full Schmidt support. By finite-dimensional matrix algebra decomposition its simple blocks have sizes $m_i$, multiplicities $r_i$ on the half and $k_i$ on the subspace. Then
$$
 \sum_i m_i k_i=n,\qquad \dim\mathcal B=\sum_i m_i^2,\qquad
 k_i/n=r_i/d .
$$
The last identity follows from evaluating one minimal projection on the coordinate histories and averaging. In particular $n\mid k_i d$.

On any path the restriction to a block of size $m$ has density $(k/n)I_m$ in its $m$ by $k$ representation, including its block weight. Fix every command but the oldest write. On those sixteen basis vectors write the block components as $k$ by $m$ matrices $A_a$, rescaled by $\sqrt{n/k}$. Pair tests are actual paths up to phase, by the first-step rigidity and common suffix. They imply
$$
 A_a^*A_b+A_b^*A_a=2\delta_{ab} I_m .
$$
Thus $k\ge m$ and $k\ge8$ by the first column. For $k=8$, $m\le2$ by the [onto first column argument](../report-31/05-rays.md). Indeed the next column on $\mathbb C^8$ must be a skew unitary times conjugation, by polarization of column orthogonality. Two such extra columns would have identically zero mutual pairing, impossible.

A quick strict exclusion at $j=3$ needs no bundle theory. Equality $\dim\mathcal B=n$ would force $m_i=k_i$ for every block. Normalize the first matrix to identity. Pair fourteen of the remaining fifteen anticommuting skew unitaries. Their seven products times $i$ are commuting involutions, and one member of each pair flips precisely its own joint sign. Hence $128\mid k_i$, impossible when $n\le4096$. For any unital copy of a single $M_m$, $mk=n$ and $m$ is a power of two. This proves the three stated factor bounds by the same argument.

**A sharper count.** Apply the [projective bundle calculation](../report-32/02-lower.md) to this rectangular pencil. For clarity, its topological input is the order 128 of the complexified tautological line minus one on real projective 15-space. The odd isometry embeds $m$ such lines into $k$ trivial dimensions. Exterior powers above the complement rank give divisibility of the tail of $(1+z)^k/(1-z)^m$ by 256. Equivalently, dividing at $z=1$ requires
$$
 \binom{k}{a}2^{k-a}=0\pmod {256},\qquad 0\le a<m .
$$
All larger $k$ pass once a value passes, by multiplication by $1+z$. Optimize the sum of $m^2$ over these integer constraints. With $V(0)=0$ and unreachable entries at minus infinity use
$$
 V(b)=\max_{m,k}\big(V(b-mk)+m^2\big)
$$
over admissible $mk\le b$, with $n\mid kd$ for the original fixed $n$. The [two independent loops](sectors.py) check every budget entry. Entries below give maximizers of the arithmetic relaxation only.

| Prefix dimension | $n/\gcd(n,d)$ | Budget ceiling | Witness pairs $(m,k)$ |
|---:|---:|---:|---|
|16|1|4|$(2,8)$|
|256|1|173|$(13,18),(2,11)$|
|4096|16|3908|$(62,64),(8,16)$|
|4096|4 or 1|3916|$(62,64),(8,12),(2,8),(2,8)$|

**Four writes.** Choose a last write with stabilizer support $L$ on the front factor. The fixed suffix subspace before extraction is precisely $y\otimes\mathbb C^{4096}$. Among sixteen independent readable labels, those with front projection in $L$ have dimension at least twelve because $L$ has codimension four. Their products preserve that subspace. At saturation those operators are exactly represented on the retained side by intertwining and surjectivity. Their linear span has dimension at least 4096, contradicting even the quick strict bound. A Clifford sender with eight sent qubits has at least $32-16=16$ such labels by taking the kernel of sent coordinates, irrespective of the number of stabilizer blanks.

## Next irreducible reduction

At every larger horizon a successful equality construction must violate the corresponding large-algebra preservation test at **every** three-write prefix followed by a fixed legal suffix. A generic change of basis can make such a preserving algebra very small. Establishing that perfect masking forces a large one would need a further theorem. The conclusion here does not equate the multiplicity relaxation with existence of the simultaneous pencils.
