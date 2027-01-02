# 32.2 · Two writes and the price of a linear extraction

## What is forced

**Theorem 2.** In the unrestricted model of §32.1, $19\le Q_2\le64$ and $Q_3\ge66$. With an exact Clifford terminal extraction in the real tensor coordinates of Theorem 1, including arbitrary additional local stabilizer blanks, the two-write minimum is **exactly 64**. The latter converse allows arbitrary legal non-Clifford history twists in the writer. It even rules out an arbitrary isometry on those registers which localizes six independent logical Pauli labels and their products on the retained side.

### The general lower bound

The rank of the fixed sender marginal is $r$, where $Q r\ge16^T$ since the reachable vectors span. Fix the suffix of $T-1$ writes. The surviving first-letter inputs are a complex isometric copy of the original real lines, up to phases. Indeed the first outputs are $y\otimes c$ by §32.1 and the suffix acts unitarily. Write the terminal images of the 16 first basis inputs as $Q$ by $r$ matrices, whiten the common column Gram and call the results $A_i$. Pair sums force
$$
 A_i^*A_j+A_j^*A_i=2\delta_{ij}I_r .
$$
Consequently $A(x)=\sum_i x_i A_i$ is an isometry for **every real unit** $x$. This extension uses only finite tests and polarization. It adds no continuous input assumption.

Over $\mathbb{RP}^{15}$ let $L$ be the complexification of the tautological line. This odd pencil embeds $rL$ into the trivial complex $Q$-bundle by $(x,v)\mapsto A(x)v$. We may discard columns in the proof, hence set $r_0=\lceil16^T/Q\rceil$. The complementary bundle $E$ has rank $Q-r_0$.

**Exterior-power test.** Necessarily, for every $i>Q-r_0$,
$$
 256\ \bigg|\ [z^i]\,(1+z)^Q(1-z)^{-r_0}.
$$
Here is the topological input explicitly. View $\mathbb{RP}^{15}$ as the unit circle bundle of the square of the tautological line $H$ on $\mathbb{CP}^7$. The pullback of $H$ is $L$. The complex projective bundle formula gives $K^0(\mathbb{CP}^7)=\mathbb Z[h]/h^8$, $h=H-1$, and $K^1=0$. The Thom exact sequence for its disk and circle bundle quotients this ring by $1-H^2$ (equivalently the dual Euler factor). Thus $L-1$ has exact additive order 128 by $h^2=-2h$. These are standard complex topological K-theory facts, independent of the language. Now
$$
 \sum_i [\Lambda^i E]z^i=(1+z)^Q/(1+Lz)^{r_0}.
$$
For $i$ above rank the coefficient vanishes. Reduce to $a+bL$ using $L^2=1$. At $L=1$ its rank is zero, so $a=-b$ and $128\mid b$. Formal evaluation of the reduced polynomial at $-1$ is therefore divisible by 256. This last step is a congruence, not a ring map to the integers.

| Writes | $Q$ | $r_0$ | First degree above rank | Coefficient | Mod 256 |
|---:|---:|---:|---:|---:|---:|
| 2 | 17 | 16 | 2 | 544 | 32 |
| 2 | 18 | 15 | 4 | 48,960 | 64 |
| 3 | 65 | 64 | 2 | 8,320 | 128 |

Failure also rules out all smaller messages by zero padding. The next values 19 and 66 pass this test. Indeed the numerator of the difference from $(1+z)^{Q-r_0}$ when put over $(1-z)^{r_0}$ has finite degree $Q$, and one can equivalently check the tail by dividing $(1+z)^Q$ by $(1-z)^{r_0}$ in the modular polynomial ring. The [arithmetic replay](bounds.py) checks the whole remainder, not a heuristic tail cutoff.

## What is supplied for an exact two-write answer

Take the natural four-qubit realization of the first-factor words in §32.1 and any fixed four-qubit Pauli coordinates on its multiplicity space. The additional hypothesis here concerns **only the terminal extraction**. A Clifford isometry appends local pure stabilizer ancillas, applies a Clifford unitary and sends $s$ qubits. It keeps every other system, including any purified disposal. This is a restricted but operationally specified subclass. For an arbitrary exact terminal unitary the restriction can fail. No such restriction was used in the exterior-power argument.

## Minimum repair and proof

Use binary labels modulo phase. A Clifford isometry maps a 16-dimensional binary space of logical Pauli labels into physical Paulis by conjugating input operators tensored with identity. Restriction to sent coordinates is a linear map of rank at most $2s$. If $s\le5$, choose a six-dimensional space $W$ of labels sent entirely to the retained side. Products remain there. By the fixed marginal, every nonzero such Pauli has constant expectation on all histories. Its constant must be zero since the 256 coordinate histories form an orthonormal basis and the logical Pauli is traceless.

Write $p:W\to\mathbb F_2^8$ for projection to the **latest** tensor factor. For any maximal totally singular four-space $L$ on this factor choose a line $y$ whose stabilizer has support $L$. All 270 such supports occur by the signed orbit, also checked in [orbit.py](orbit.py). On $D_L=p^{-1}(L)$, the front operators have expectation of magnitude one. Therefore the Hermitian old-factor observables for all nonzero members of $D_L$, in the **one common** basis twisted by $W_y$, have expectation zero on all real input lines. Coordinate and pair tests force their matrices to be purely imaginary skew under transpose. The identity cannot occur.

Two independent such old-factor observables must anticommute. If they commuted, their product would be a nonzero real symmetric matrix, up to real sign the third Hermitian observable, impossible. In particular $\dim D_L\le2$, since in dimension three one member commutes with the sum of two others if it anticommutes with both.

Let $f=q\circ p$ on the six-space. Any totally singular subspace for $f$ maps into some such $L$ by Witt extension. Hence the largest totally singular dimension is at most two. This forces $f$ to be nonsingular of minus type. To see the degenerate case directly, if the polar radical has dimension $h\ge2$ and carries a nonzero linear refinement, take its zero hyperplane and lift a Lagrangian in a polar complement by correcting its linear values along a fixed radical vector. The dimension is $h-1+(6-h)/2\ge3$. If the radical is totally singular, adjoining a maximal singular subspace in the complement gives at least three as well, by binary Witt decomposition (including a zero complement). The plus type has dimension three.

In the minus case fix a nonzero singular $u$. The quotient $u^\perp/\langle u\rangle$ is a minus four-space. Its five nonzero singulars sum to zero. This is **the same five-point relation as the source block**, seen by representing it as the even code on five positions with half-weight charge. Lift the five to $v_i$. Each plane $\langle u,v_i\rangle$ forces old-factor pairing one. But $\sum_i v_i$ is zero or $u$, so by bilinearity the sum of those pairings must vanish. Five ones contradict cancellation. Thus **no six such labels can be retained**, including for nonlinear and non-Clifford choices of $W_y$. A non-power-of-two sent dimension is outside this fixed-qubit split definition.

For the upper bound use the product writer and [the one-slot quaternionic map](../report-31/05-rays.md) twice. For $v=(a,b)\in\mathbb R^{16}$ it is
$$
 v\mapsto 2^{-1/2}[z,J\bar z],\qquad z=a+ib,
$$
extended complex linearly from the real basis. Here $J$ is four copies of a real skew quarter-turn. The columns are orthogonal with equal norms. The inner product of two such images is the real part of the complex input pairing, so the extension is a unitary. This is a Clifford operation. In a basis input with top bit $h$ and low three bits $j$, apply the phase $i^h$, Hadamard on $h$, then conditional $J$ on the low bit of $j$. This last step is controlled $XZ$, a product of controlled Pauli gates. The low three bits are sent. Two slots use six qubits and the receiver aligns the columns by its actual coherent path. The receiver corrections need not be Clifford.

## Next irreducible reduction

Every improvement below 64 must evade six-label localization in **every** fixed old-factor Pauli basis. In particular replacing the second preparation by a more general controlled rotation while keeping Clifford extraction cannot improve the price. The exterior test alone cannot decide whether a fully general extraction in dimensions 19 through 63 can evade this obstruction.
