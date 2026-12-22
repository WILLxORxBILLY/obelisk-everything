# Exact Petersen augmentation under arbitrary channels

The pairing target on an even number of vertices is the normalized common +1 projector of the products of all local X and all local Z, independently on each of k layers. A vertex has k qubit outputs. One physical choice for each qubit is a four-endpoint vacuum cell with X and Z the parities of two pairs sharing one endpoint. This uses distinct cells and even operations across cells. See [the network model](pairing-networks.md) for the preparation circuit.

**Result.** With three layers on the Petersen graph, assign dimension two to every link except one. The exceptional link requires quantum dimension **eight**, even for arbitrary local CPTP circuits. This holds for any acyclic orientation. An arbitrary relocation of capacity is a different optimization, treated in [the graph theorem](capacity.md).

The converse uses the pure-branch tensor contraction of each circuit. It even allows a single nonzero branch in the target support, with unconstrained complex vertex tensors of the stated virtual dimensions. This stronger necessary condition also covers finite classical histories, preshared randomness and independent bipartite link states of bounded Schmidt number. Initial entanglement beyond the links changes the problem. The deterministic upper bound uses the permitted common classical seed for the final Pauli randomization.

## 1. Recovering forms beyond saturation

Write $W=\mathbb F_2^{2k}$ for the labels of the joint checks. At each vertex the local choices $P_v(s)$ multiply projectively and have commutator $(-1)^{J(s,t)}$, where $J$ is the standard symplectic form. Phases of the global checks can be absorbed in scalar equalities. For qubit capacities $q_e$ the edge test is

$$
 \sum_{e\ni v} B_e=J,\qquad
 B_e\in\operatorname{Alt}(W),\qquad \operatorname{rank}B_e\le 2q_e. \tag{1}
$$

For a general exceptional dimension $d_e$ the bound reads $2^{\operatorname{rank}B_e/2}\le d_e$. Sufficiency follows by factoring each form through the Pauli space on half its rank in qubits, preparing Bell pairs, using the transposed words at the other ends, and extracting k output qubits by a local Clifford. The local table J guarantees the extraction. Shared random logical Paulis depolarize the supported output within the specified code. These steps are constructive and permit a single use in the assigned direction of each edge.

**Forest extension.** Let the graph be simple. Take a set U inducing a forest. Every vertex outside U is saturated, meaning the product of its incident virtual dimensions equals $2^k$. Suppose each outside vertex has at most one neighbor in U, and the outside vertices touching U form an independent set. Then (1), with the dimension version on arbitrary links, is necessary and sufficient. This includes U empty and the two ends of one exceptional edge in a graph of girth at least five. Vertices in U may themselves be saturated.

**Branch reduction.** A positive mixture supported in the target code has every positive-weight branch in that code, almost surely for a continuous seed. Refine each local operation to Kraus indices, including pure ancillas and final garbage indices. Fix a nonzero branch. Each transmitted index is an identity contraction. Equivalently the vector is
$\psi=(\bigotimes_v T_v)\bigotimes_e\Omega_e$,
where $\Omega_e=\sum_i |i,i\rangle$ and $T_v$ takes all incident indices to the physical outputs. This is a rewriting of a branch, with no postselection needed for the protocol. Histories with smaller active dimensions can be padded. This argument also applies to tensor contractions obtained by grouping several vertices, even when the resulting interaction pattern has cycles.

Every normalized code vector has maximally mixed single-vertex marginal. Each nonidentity single-vertex Pauli anticommutes with a check, hence has zero expectation. Therefore every outside $T_v$ is square of full rank. Undo these maps on the vector, conjugating the local actions by the inverses. Their projective tables remain J. The transformed vector is a product of independent Bell vectors on outside-outside edges and a residual vector $\chi$ on U and the exposed legs at its neighbors.

**The support step.** At an outside vertex the transformed vector still has full one-site Schmidt rank because all changes of coordinates were invertible. For an outside edge $ab$, the two-site Schmidt support is exactly

$$
          \mathbb C\Omega_{ab}\otimes H_{a,\mathrm{rest}}
                         \otimes H_{b,\mathrm{rest}} .
$$

Indeed all other outside Bell legs at a and b terminate outside this two-site set. At most one endpoint has a residual leg, which has full local support. This is the place where the independent-neighbor hypothesis matters. Full individual ranks alone would allow a joint support constraint between two residual legs.

For each s, write the invertible transformed action at a as $\sum_i A_i\otimes C_i$ in a minimal operator-Schmidt expansion across the selected leg, and similarly $\sum_j D_j\otimes F_j$ at b. The joint action preserves this support, since the action on its complement is invertible. Independence of the $C_i\otimes F_j$ gives $A_i D_j^T\in\mathbb C I$ for every pair, by the Bell vector identity. At least one product is nonzero, since the action is invertible on the support. Both factors in that product are invertible. Fixing each of them in turn makes all the opposite factors proportional. Thus the two actions factor across this leg, and the leg factors are inverse transposes up to scalar. Applying the argument to every outside edge factors all the outside actions into single legs, since each site has at most one residual leg.

**Forms and the residual forest.** Equality up to scalar of nonzero decomposable tensors is factorwise proportionality. The leg actions are consequently projective representations of W. Their scalar commutators are signs by the exponent-two law and are bilinear by the commutator identity. An inverse transpose has the same sign. Each outside edge thus gets one common form and each exposed leg gets its outside form. At an outside vertex they add to J.

A projective action of commutator rank $2r$ in dimension d forces $2^r\mid d$. Choose r symplectic pairs, rescale their operators to involutions and jointly diagonalize the commuting Z operators. The X partners permute the sign spaces transitively, so their dimensions coincide. This uses neither unitarity nor a choice of basis compatible with the original Clifford frame.

Group each vertex $u\in U$ with the exposed legs terminating there. The action on this group has form
$D_u=J+\sum_{e\ \mathrm{exposed\ at}\ u}B_e$.
Each residual tree is a separate tensor factor, hence preserved up to scalar by its product action. Thus the sum of its $D_u$ is zero. For an internal tree edge e, deleting it gives two shores. The sum of the D's on either shore is the same form $B_e$. Its action preserves the nonzero Schmidt support on that shore, of dimension at most $d_e$ because only that index is contracted across the split. Restriction preserves the scalar commutator. The divisibility argument yields the required rank bound. At any u the branches away from u partition the rest of its tree, giving $\sum_{e\ \mathrm{internal\ at}\ u} B_e=D_u$. This also works for isolated vertices. All of (1) follows. ∎

## 2. A hand proof that the exceptional spoke has full rank

Number the outer cycle $0,1,2,3,4$, use inner edges $(5+i,5+(i+2\bmod 5))$ and spokes $(i,5+i)$. Take the exceptional edge 05, writing two digits for an edge. All edges are equivalent. For example map the outer vertices in order to the pairs 12,34,15,23,45 of a five-element set. Map each inner partner to the remaining disjoint pair at its outer vertex. Adjacency is disjointness, and permutations are transitive on disjoint pairs. The graph has no triangles or squares. The forest theorem applies to $U=\{0,5\}$.

Identify alternating matrices with bivectors in the six-dimensional coordinate space V. Use the symplectic pairing whose matrix is J, so the standard bivector also has matrix J. For a symplectic plane L write $[L]=a\wedge b$ for any basis with pairing one. In characteristic two this is basis independent. At a saturated cubic vertex, the three incident forms are the bivectors of three mutually orthogonal symplectic planes decomposing V. Indeed rank subadditivity forces all ranks to be two. Concatenating the three decompositions into columns gives $MJM^T=J$, hence $M^TJM=J$. Conversely every such frame works.

Name the following planes.

| Vertex | Edge and plane | Edge and plane | Edge and plane |
|---|---|---|---|
| 2 | 23 P | 12 A | 27 B |
| 3 | 23 P | 34 C | 38 D |
| 6 | 69 Q | 16 E | 68 F |
| 9 | 69 Q | 49 G | 79 H |

We have $A\perp E$, $D\perp F$, $C\perp G$, $B\perp H$ from vertices 1,8,4,7. Therefore

$$
 E\subset P+B,\quad F\subset P+C,\quad
 G\subset P+D,\quad H\subset P+A,\qquad
 [E]+[F]=[G]+[H]. \tag{2}
$$

The two exterior forms at 0 are $J+[A]+[E]$ and $J+[C]+[G]$. Its required exceptional form is

$$
 R=J+[A]+[C]+[E]+[G]. \tag{3}
$$

**Projection calculation.** In an orthogonal sum of two symplectic planes a symplectic plane projects invertibly onto exactly one summand. The two projection determinants sum to one in $\mathbb F_2$. Call that summand its type. In particular C has type A or B in $A+B$, and D has the opposite type because $[C]+[D]=[A]+[B]$. The diagonal coefficients of a bivector in the three coordinate planes $P,A,B$ are its three projection determinants. For each of E,F,G,H exactly one is one by (2) and multiplicativity of determinants.

Orthogonal planes from this list cannot have the same diagonal type. To check this assertion for the pairs E,F and G,H that we use, first consider type P for both. Their projections off P have rank at most one each, so the cross pairing there cannot cancel the invertible pairing on P. For a shared type B of E,F, the A projection of E is zero and their P projections have rank at most one. Again cancellation is impossible. For shared type A of G,H use the zero B projection of H. These exhaust the needed cases.

If C had type B, E,F would use P and B in some order, while G,H would use P and A. This contradicts the diagonal coefficients of (2). Hence C has type A. E,G now have choices P or B and F,H have choices P or A. Equation (2) forces E and G to have the same type and likewise F and H.

If $C=A$, then $D=B$ and $[E]+[G]=[F]+[H]$ lies in the intersection of $\Lambda^2(P+B)$ and $\Lambda^2(P+A)$, namely $\Lambda^2 P$. Its P coefficient is zero. Equation (3) gives $R=J$.

Otherwise C is the graph of a rank-one map $T:A\to B$ and D the graph of its symplectic adjoint $T^*:B\to A$. Both have rank-one off-diagonal maps. Project (2) to $\Lambda^2(A+B)$. If E,G had type P, F,H would have to give $[C]=[A]$. If F,H had type P we would get $[B]=[D]$. Thus E,G have type B and F,H type A.

Write E as $b+e(b)$ and G as $b+T^*b+g(b)$, with e and g mapping B to P of rank at most one. Write F as $a+Ta+f(a)$ and H as $a+h(a)$ similarly. Orthogonality gives

$$
 \langle e(b),f(a)\rangle=\langle b,Ta\rangle
                         =\langle g(b),h(a)\rangle .
$$

Since the middle pairing has rank one, e and g both have kernel $\ker T^*$. Take a basis $b_0,b_1$ of B with $b_0$ in this kernel. Expanding the wedges gives
$[E]+[G]=[B]+[D]+b_0\wedge(e(b_1)+g(b_1))$.
Consequently $R=J+b_0\wedge p$ for some $p\in P$. Since $b_0\perp p$, the endomorphism $J^{-1}(b_0\wedge p)$ squares to zero. Thus R is invertible in every case. ∎

**Attainment.** Three edge sets with odd degree at each vertex are
$\{12,34,68,79,05\}$,
$\{01,23,40,57,85,96,05\}$,
and the five spokes. They use 05 three times and every other edge once. Apply the one-layer Bell-pair construction on each set. So an installed all-one Petersen allocation requires exactly two extra whole qubits, even allowing arbitrary node channels. At total 16 under this floor the extra qubit can only enlarge one edge, and all edges are equivalent. With unrestricted real log-dimension increments on several edges this last integrality argument does not apply.

[Independent finite check](verify_spoke.py) reconstructs planes as sets of vectors and computes the forced form by its action on every vector. The proof above requires no enumeration.
