# 32.4 · Even redesigning every list cannot fit four writes in eight qubits

## What is forced

**Theorem 4.** Consider the class of ordered products of single-slot Pauli lists in §32.3. At four writes the sharp quantum-only message width in this class is **nine qubits**. This allows arbitrary redesign of all four lists, complex Pauli phases, and even fifteen independent binary labels per list. No fixed three-slot prefix is assumed.

Each candidate list has 16 Pauli unitaries. It maps every real unit vector to a unitary by linear combination. The actual coordinate lines and pair sums already enforce this condition. The products must be trace-orthogonal. Suppose the sent width were eight qubits, so the binary label space $V$ has dimension 16 and $16^4=|V|$. Write $B$ for its commutator form. Translate each list to contain zero. Its remaining labels $a_1,\ldots,a_{15}$ have $B(a_i,a_j)=1$ for all unequal indices because left-normalization to the identity makes the other operators skew-adjoint and anticommuting. The rank of this Gram matrix is fourteen.

The $16^4$ sums must be a bijection onto $V$. For every nonzero probe $u$, this forces at least one of the four lists to be **balanced** on $u$, with exactly eight ones among the bits $B(u,a_i)$. Indeed, the sum of the character $(-1)^{B(u,\cdot)}$ over all tuples factors into the four list sums. Failure to balance even one probe contradicts bijectivity. We prove at least **1,408** probes cannot be balanced by any of the four lists.

## What is supplied

The restriction is to this product synthesis with a Pauli alphabet in common coordinates. It is much larger than the specific search symmetry in §32.3. It does not include every unitary, every nonseparable family of matrices on the full tuple or every possible twist. The proof uses normalized uniform counting on the finite binary cube, unrelated to execution probabilities.

## Minimum repair and proof

On one list form the weight $w$ of the fifteen comparison bits and the real score
$$
     f(u)=\begin{cases}(-1)^{w/2}&w\text{ even},\\0&w\text{ odd}.\end{cases}
$$
Balance implies $f=1$. This is the original half-weight refinement on the **cancelling** part. Its behavior on the noncancelling part matters because a fifteenth independent label is legal in a complex pencil.

Here are four estimates for the mean over $V$.

1. **Single list.** Put $U=\langle a_1,\ldots,a_{14}\rangle$ and $a=\sum_{j\le15}a_j\in U^\perp$. The first fourteen span a nondegenerate plane system. On $B(u,a)=0$, the last bit is the sum of the first fourteen. With $s$ the weight of those fourteen, $f=(-1)^{s(s+1)/2}$. Thus
$$
     f(u)=\tfrac12(1+(-1)^{B(u,a)})\,(-1)^{q_U(u)}.
$$
The quadratic $q_U$ on the first fourteen bits has polar equal to $B$ projected to $U$, since the off-diagonal-ones matrix of even size squares to identity. Its normalized sign mean is $+1/128$, by the binomial sum or the hyperbolic split. Hence $0<E f\le1/128$.
2. **Every pair.** Use normalized Walsh coefficients $\widehat f(x)=E_u f(u)(-1)^{B(x,u)}$. For $a=0$ the support is $U$ and the values are $(-1)^{q_U(x)}/128$ there, by completing the square. For $a\ne0$ one gets the two disjoint translates $U,U+a$ with half that magnitude and the same signs at corresponding positions. On the resulting linear support the exponent is a quadratic refinement of the restriction of $B$ since $a$ is radical there. On the intersection of two supports their exponents thus differ by a linear form. Summing the products by Parseval gives either zero or a positive number. Hence $E f_i f_j\ge0$.
3. **Every triple.** Expand as a convex combination of quadratic signs using step 1. Each polar matrix is the ambient nondegenerate form plus a correction of rank two, the form on the orthogonal complement. The sum of three therefore has rank at least $16-6=10$. Any quadratic sign of polar rank $r$ has mean of magnitude at most $2^{-r/2}$. Square the mean, substitute the difference variable and sum the inner character, which vanishes off the radical. Thus each triple mean has magnitude at most $1/32$.
4. **Four together.** The same expansion consists of signs whose exponents vanish at zero. A zero-rank term is a linear character with nonnegative mean. Every other term has rank at least two, hence mean at least $-1/2$.

Inclusion and exclusion now yield
$$
 E\prod_{j=1}^4(1-f_j)\ \ge\ 1-\frac4{128}-\frac4{32}-\frac12=\frac{11}{32}.
$$
The integrand lies in $[0,16]$ and vanishes on every covered probe, including zero where all scores are one. At least $2^{16}(11/32)/16=1408$ nonzero probes escape. The argument does not search over choices of the four frames. Adding one qubit suffices by Theorem 3.

**Sharper consequence in this architecture.** On each escaping probe the four nonzero integer character sums have magnitudes at least two. In fact for each factor its squared sum dominates $4(1-f)$, including the case of even weight congruent to two modulo four. Therefore for product multiplicities $m_x$ the number of ordered colliding pairs of distinct histories is
$$
 \sum_x m_x(m_x-1)
 = E_u\left|\prod_{i=1}^4(16-2w_i(u))\right|^2-65536
 \ \ge\ 4^4(11/32)=88 .
$$
The zero probe contributes exactly 65,536 to the expectation. All other contributions are nonnegative. Here zero has zero product of the defects $1-f$, so the same lower bound applies after dropping zero. The ordered collision count is a multiple of sixteen: for any equality between different tuples, exchanging the two entries on each differing slot and varying all equal slots freely gives $2^k16^{4-k}$ ordered pairs for $k$ differing slots. Thus at least **96 ordered collisions** are forced.

## Next irreducible reduction

The parity test is genuinely four-slot. For larger ambient dimensions the rank of the discarded complement increases and step 3 deteriorates. Neither that failure nor absence of a Pauli solution establishes the cost of the unrestricted four-write decoder. A construction at $Q=256$ would have to break this particular architecture. The finite writer test in §32.1 remains applicable.
